// JBird
// Parser.swift
//
// MIT License
//
// Copyright (c) 2026 Varun Santhanam
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the  Software), to deal
//
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED  AS IS, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

import Foundation

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON {

    @safe
    struct Parser: ~Copyable {

        init(
            _ start: UnsafePointer<UInt8>,
            _ count: Int,
            _ options: DeserializationOptions,
            _ maxDepth: Int
        ) {
            unsafe end = start + count
            unsafe cursor = start
            self.maxDepth = maxDepth
            allowByteOrderMark = options.contains(.allowByteOrderMark)
            requireMinified = options.contains(.requireMinified)
            requireUniqueKeys = options.contains(.requireUniqueKeys)
            validateUTF8 = !options.contains(.allowInvalidUTF8)
            omitNullValues = options.contains(.omitNullValues)
            omitNullObjectValues = omitNullValues || options.contains(.omitNullKeys)

            valueCapacity = .initialValueCapacity
            unsafe values = .allocate(capacity: valueCapacity)
            keyIDCapacity = .initialKeyIDCapacity
            unsafe keyIDs = .allocate(capacity: keyIDCapacity)
            frameCapacity = .initialFrameCapacity
            unsafe frames = .allocate(capacity: frameCapacity)
            slotCapacity = .initialSlotCapacity
            unsafe slots = allocate_slots(slotCapacity)
        }

        consuming func parse() throws -> JSON {
            parseByteOrderMark()

            skipWhitespace()

            document: while true {
                guard unsafe cursor < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                if maxDepth > 0,
                   frameCount >= maxDepth {
                    throw DeserializationError.depthLimitExceeded
                }

                let byte = unsafe cursor.pointee
                switch byte {
                case .quote:
                    unsafe cursor += 1
                    try push(.string(parseString()))
                case .leftBrace:
                    unsafe cursor += 1
                    skipWhitespace()
                    if unsafe cursor < end,
                       unsafe cursor.pointee == .rightBrace {
                        unsafe cursor += 1
                        push(.object([:]))
                    } else {
                        push(
                            frame: .init(
                                valueStart: valueCount,
                                keyStart: keyIDCount
                            )
                        )
                        try parseKey()
                        continue document
                    }
                case .leftBracket:
                    unsafe cursor += 1
                    skipWhitespace()
                    if unsafe cursor < end,
                       unsafe cursor.pointee == .rightBracket {
                        unsafe cursor += 1
                        push(.array([]))
                    } else {
                        push(
                            frame: .init(
                                valueStart: valueCount,
                                keyStart: -1
                            )
                        )
                        continue document
                    }
                case .lowercaseT:
                    guard unsafe end - cursor >= 4,
                          unsafe loadWord(at: cursor) == .literalTrue else {
                        throw DeserializationError.invalidLiteral
                    }
                    unsafe cursor += 4
                    push(.bool(true))
                case .lowercaseF:
                    guard unsafe end - cursor >= 5,
                          unsafe loadWord(at: cursor + 1) == .literalFalseSuffix else {
                        throw DeserializationError.invalidLiteral
                    }
                    unsafe cursor += 5
                    push(.bool(false))
                case .lowercaseN:
                    guard unsafe end - cursor >= 4,
                          unsafe loadWord(at: cursor) == .literalNull else {
                        throw DeserializationError.invalidLiteral
                    }
                    unsafe cursor += 4
                    pushNull()
                case .minus,
                     UInt8.digitZero...UInt8.digitNine:
                    try parseNumber()
                default:
                    throw DeserializationError.invalidCharacter
                }

                while frameCount > 0 {
                    skipWhitespace()
                    guard unsafe cursor < end else {
                        throw DeserializationError.unexpectedEndOfInput
                    }
                    let separator = unsafe cursor.pointee
                    unsafe cursor += 1
                    if unsafe frames[frameCount - 1].keyStart < 0 {
                        if separator == .comma {
                            skipWhitespace()
                            continue document
                        }
                        guard separator == .rightBracket else {
                            throw DeserializationError.expectedCommaOrBracket
                        }
                        closeArray()
                    } else {
                        if separator == .comma {
                            try parseKey()
                            continue document
                        }
                        guard separator == .rightBrace else {
                            throw DeserializationError.expectedCommaOrBrace
                        }
                        try closeObject()
                    }
                }
                break
            }

            skipWhitespace()
            guard unsafe cursor == end else {
                throw DeserializationError.invalidJSON
            }
            valueCount = 0
            return unsafe values.move()
        }

        private struct Frame {
            var valueStart: Int
            var keyStart: Int
        }

        @unsafe
        fileprivate struct KeySlot {
            var bytes: UnsafePointer<UInt8>?
            var count: Int
            var hash: UInt32
            var id: UInt32
        }

        private final class Shape {

            init(
                ids: [UInt32],
                template: Object,
                indices: [Object.Index]
            ) {
                self.ids = ids
                self.template = template
                self.indices = indices
            }

            let ids: [UInt32]
            let template: Object
            let indices: [Object.Index]

        }

        private let end: UnsafePointer<UInt8>
        private var cursor: UnsafePointer<UInt8>
        private let maxDepth: Int
        private let allowByteOrderMark: Bool
        private let requireMinified: Bool
        private let requireUniqueKeys: Bool
        private let validateUTF8: Bool
        private let omitNullValues: Bool
        private let omitNullObjectValues: Bool

        private var values: UnsafeMutablePointer<JSON>
        private var valueCount = 0
        private var valueCapacity: Int
        private var keyIDs: UnsafeMutablePointer<UInt32>
        private var keyIDCount = 0
        private var keyIDCapacity: Int
        private var frames: UnsafeMutablePointer<Frame>
        private var frameCount = 0
        private var frameCapacity: Int
        private var scratch: UnsafeMutablePointer<UInt8>?
        private var scratchCapacity = 0

        private var keys = ContiguousArray<String>()
        private var slots: UnsafeMutablePointer<KeySlot>
        private var slotCapacity: Int
        private var ownedKeyBytes = unsafe ContiguousArray<UnsafeMutablePointer<UInt8>>()
        private var stamps: UnsafeMutablePointer<Int>?
        private var stampCapacity = 0
        private var stamp = 0
        private var shapes = ContiguousArray<Shape?>()
        private var shapeCount = 0

        @inline(__always)
        private mutating func parseByteOrderMark() {
            if allowByteOrderMark,
               unsafe end - cursor >= 3,
               unsafe cursor[0] == UInt8.byteOrderMark.0,
               unsafe cursor[1] == UInt8.byteOrderMark.1,
               unsafe cursor[2] == UInt8.byteOrderMark.2 {
                unsafe cursor += 3
            }
        }

        @inline(__always)
        private mutating func push(
            _ value: consuming JSON
        ) {
            if valueCount == valueCapacity {
                growValues()
            }
            unsafe (values + valueCount).initialize(to: value)
            valueCount &+= 1
        }

        @inline(__always)
        private mutating func pushNull() {
            if frameCount > 0,
               unsafe frames[frameCount - 1].keyStart < 0,
               omitNullValues {
                return
            }
            push(.null)
        }

        @inline(never)
        private mutating func growValues() {
            let capacity = valueCapacity * 2
            let grown = UnsafeMutablePointer<JSON>.allocate(capacity: capacity)
            unsafe grown.moveInitialize(
                from: values,
                count: valueCount
            )
            unsafe values.deallocate()
            unsafe values = grown
            valueCapacity = capacity
        }

        @inline(__always)
        private mutating func push(
            keyID id: UInt32
        ) {
            if keyIDCount == keyIDCapacity {
                growKeyIDs()
            }
            unsafe keyIDs[keyIDCount] = id
            keyIDCount &+= 1
        }

        @inline(never)
        private mutating func growKeyIDs() {
            let capacity = keyIDCapacity * 2
            let grown = UnsafeMutablePointer<UInt32>.allocate(capacity: capacity)
            unsafe grown.moveInitialize(
                from: keyIDs,
                count: keyIDCount
            )
            unsafe keyIDs.deallocate()
            unsafe keyIDs = grown
            keyIDCapacity = capacity
        }

        @inline(__always)
        private mutating func push(
            frame: Frame
        ) {
            if frameCount == frameCapacity {
                growFrames()
            }
            unsafe frames[frameCount] = frame
            frameCount &+= 1
        }

        @inline(never)
        private mutating func growFrames() {
            let capacity = frameCapacity * 2
            let grown = UnsafeMutablePointer<Frame>.allocate(capacity: capacity)
            unsafe grown.moveInitialize(
                from: frames,
                count: frameCount
            )
            unsafe frames.deallocate()
            unsafe frames = grown
            frameCapacity = capacity
        }

        @inline(__always)
        private mutating func reserveScratch(
            withCapacity capacity: Int
        ) -> UnsafeMutablePointer<UInt8> {
            if let scratch = unsafe scratch,
               capacity <= scratchCapacity {
                return unsafe scratch
            }
            return unsafe growScratch(withCapacity: capacity)
        }

        @inline(never)
        private mutating func growScratch(
            withCapacity capacity: Int
        ) -> UnsafeMutablePointer<UInt8> {
            let newCapacity = max(
                capacity,
                scratchCapacity * 2,
                .minimumScratchCapacity
            )
            let grown = UnsafeMutablePointer<UInt8>.allocate(capacity: newCapacity)
            if let scratch = unsafe scratch {
                unsafe grown.moveInitialize(
                    from: scratch,
                    count: scratchCapacity
                )
                unsafe scratch.deallocate()
            }
            unsafe scratch = grown
            scratchCapacity = newCapacity
            return unsafe grown
        }

        @inline(__always)
        private mutating func skipWhitespace() {
            if requireMinified {
                return
            }
            guard unsafe cursor < end,
                  unsafe is_whitespace(cursor.pointee) else {
                return
            }
            unsafe cursor += 1
            guard unsafe cursor < end,
                  unsafe is_whitespace(cursor.pointee) else {
                return
            }
            unsafe cursor = skipLongWhitespace(cursor + 1)
        }

        @inline(never)
        private func skipLongWhitespace(
            _ from: UnsafePointer<UInt8>
        ) -> UnsafePointer<UInt8> {
            var position = unsafe from
            let zero = SIMD16<UInt8>(repeating: 0)
            let full = SIMD16<UInt8>(repeating: 0xFF)
            let space = SIMD16<UInt8>(repeating: .space)
            let newline = SIMD16<UInt8>(repeating: .newline)
            let carriageReturn = SIMD16<UInt8>(repeating: .carriageReturn)
            let tab = SIMD16<UInt8>(repeating: .tab)
            while unsafe end - position >= 16 {
                let chunk = unsafe UnsafeRawPointer(position).loadUnaligned(as: SIMD16<UInt8>.self)
                let whitespace = (chunk .== space) .| (chunk .== newline) .| (chunk .== carriageReturn) .| (chunk .== tab)
                let lanes = unsafe unsafeBitCast(
                    full.replacing(
                        with: zero,
                        where: whitespace
                    ),
                    to: SIMD2<UInt64>.self
                )
                let low = UInt64(littleEndian: lanes[0])
                if low != 0 {
                    return unsafe position + (low.trailingZeroBitCount >> 3)
                }
                let high = UInt64(littleEndian: lanes[1])
                if high != 0 {
                    return unsafe position + 8 + (high.trailingZeroBitCount >> 3)
                }
                unsafe position += 16
            }
            while unsafe position < end,
                  unsafe is_whitespace(position.pointee) {
                unsafe position += 1
            }
            return unsafe position
        }

        @inline(__always)
        private func loadWord(
            at position: UnsafePointer<UInt8>
        ) -> UInt32 {
            UInt32(littleEndian: unsafe UnsafeRawPointer(position).loadUnaligned(as: UInt32.self))
        }

        @inline(__always)
        private func scanPlain(
            from: UnsafePointer<UInt8>,
            seen: inout UInt64
        ) -> UnsafePointer<UInt8> {
            var position = unsafe from
            if unsafe end - position >= 8 {
                let word = UInt64(littleEndian: unsafe UnsafeRawPointer(position).loadUnaligned(as: UInt64.self))
                let stops = stops(in: word)
                if stops != 0 {
                    let offset = stops.trailingZeroBitCount >> 3
                    seen |= word & ((1 << UInt64(offset &* 8)) &- 1)
                    return unsafe position + offset
                }
                seen |= word
                unsafe position += 8
                return unsafe scanLongPlain(
                    position,
                    &seen
                )
            }
            while unsafe position < end {
                let byte = unsafe position.pointee
                if byte == .quote || byte == .backslash || byte < .space {
                    return unsafe position
                }
                seen |= UInt64(byte)
                unsafe position += 1
            }
            return unsafe position
        }

        @inline(never)
        private func scanLongPlain(
            _ from: UnsafePointer<UInt8>,
            _ seen: inout UInt64
        ) -> UnsafePointer<UInt8> {
            var position = unsafe from
            var seenChunks = SIMD16<UInt8>(repeating: 0)
            let quote = SIMD16<UInt8>(repeating: .quote)
            let backslash = SIMD16<UInt8>(repeating: .backslash)
            let space = SIMD16<UInt8>(repeating: .space)
            while unsafe end - position >= 16 {
                let chunk = unsafe UnsafeRawPointer(position).loadUnaligned(as: SIMD16<UInt8>.self)
                let stops = (chunk .== quote) .| (chunk .== backslash) .| (chunk .< space)
                if any(stops) {
                    break
                }
                seenChunks |= chunk
                unsafe position += 16
            }
            let seenLanes = unsafe unsafeBitCast(
                seenChunks,
                to: SIMD2<UInt64>.self
            )
            seen |= seenLanes[0] | seenLanes[1]
            while unsafe end - position >= 8 {
                let word = UInt64(littleEndian: unsafe UnsafeRawPointer(position).loadUnaligned(as: UInt64.self))
                let stops = stops(in: word)
                if stops != 0 {
                    let offset = stops.trailingZeroBitCount >> 3
                    seen |= word & ((1 << UInt64(offset &* 8)) &- 1)
                    return unsafe position + offset
                }
                seen |= word
                unsafe position += 8
            }
            while unsafe position < end {
                let byte = unsafe position.pointee
                if byte == .quote || byte == .backslash || byte < .space {
                    return unsafe position
                }
                seen |= UInt64(byte)
                unsafe position += 1
            }
            return unsafe position
        }

        @inline(__always)
        private func makeString(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            _ seen: UInt64
        ) throws -> String {
            guard count > 0 else {
                return ""
            }
            #if compiler(>=6.4)
                let string = String(unsafeUninitializedCapacity: count) { buffer in
                    unsafe UnsafeMutableRawPointer(buffer.baseAddress.unsafelyUnwrapped).copyMemory(
                        from: bytes,
                        byteCount: count
                    )
                    return count
                }
            #else
                let string = unsafe String(unsafeUninitializedCapacity: count) { buffer in
                    unsafe UnsafeMutableRawPointer(buffer.baseAddress.unsafelyUnwrapped).copyMemory(
                        from: bytes,
                        byteCount: count
                    )
                    return count
                }
            #endif
            if seen & .highBits != 0,
               validateUTF8 {
                try unsafe validate(
                    string,
                    bytes,
                    count
                )
            }
            return string
        }

        @inline(never)
        private func validate(
            _ string: String,
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int
        ) throws {
            let utf8 = string.utf8
            let matches = unsafe utf8.count == count && utf8.withContiguousStorageIfAvailable { buffer in
                #if canImport(Darwin)
                    unsafe memcmp(
                        buffer.baseAddress,
                        bytes,
                        count
                    ) == 0
                #else
                    unsafe memcmp(
                        buffer.baseAddress.unsafelyUnwrapped,
                        bytes,
                        count
                    ) == 0
                #endif
            } ?? utf8.elementsEqual(UnsafeBufferPointer(start: bytes, count: count))
            guard matches else {
                throw DeserializationError.invalidUnicode
            }
        }

        @inline(__always)
        private mutating func parseString() throws -> String {
            let content = unsafe cursor
            var seen: UInt64 = 0
            let stop = unsafe scanPlain(
                from: content,
                seen: &seen
            )
            guard unsafe stop < end else {
                throw DeserializationError.unexpectedEndOfInput
            }
            if unsafe stop.pointee == .quote {
                unsafe cursor = stop + 1
                return try unsafe makeString(
                    content,
                    stop - content,
                    seen
                )
            }
            let count = try unsafe decodeEscapes(
                from: content,
                firstStop: stop,
                seen: &seen
            )
            return try unsafe makeString(
                scratch.unsafelyUnwrapped,
                count,
                seen
            )
        }

        @inline(__always)
        private mutating func parseKey() throws {
            skipWhitespace()
            guard unsafe cursor < end,
                  unsafe cursor.pointee == .quote else {
                throw DeserializationError.missingObjectKey
            }
            let content = unsafe cursor + 1
            var seen: UInt64 = 0
            let stop = unsafe scanPlain(
                from: content,
                seen: &seen
            )
            guard unsafe stop < end else {
                throw DeserializationError.unexpectedEndOfInput
            }
            if unsafe stop.pointee == .quote {
                unsafe cursor = stop + 1
                try unsafe push(
                    keyID: intern(
                        content,
                        stop - content,
                        seen,
                        owned: false
                    )
                )
            } else {
                let count = try unsafe decodeEscapes(
                    from: content,
                    firstStop: stop,
                    seen: &seen
                )
                try unsafe push(
                    keyID: intern(
                        scratch.unsafelyUnwrapped,
                        count,
                        seen,
                        owned: true
                    )
                )
            }
            skipWhitespace()
            guard unsafe cursor < end,
                  unsafe cursor.pointee == .colon else {
                throw DeserializationError.expectedColon
            }
            unsafe cursor += 1
            skipWhitespace()
        }

        @inline(never)
        private mutating func decodeEscapes(
            from content: UnsafePointer<UInt8>,
            firstStop: UnsafePointer<UInt8>,
            seen: inout UInt64
        ) throws -> Int {
            var written = 0
            var run = unsafe content
            var position = unsafe firstStop
            while true {
                let length = unsafe position - run
                let buffer = unsafe reserveScratch(withCapacity: written + length + 4)
                unsafe (buffer + written).update(
                    from: run,
                    count: length
                )
                written += length

                guard unsafe position < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                let byte = unsafe position.pointee
                if byte == .quote {
                    unsafe cursor = position + 1
                    return written
                }
                guard byte == .backslash else {
                    throw DeserializationError.invalidString
                }
                unsafe position += 1
                guard unsafe position < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                let escape = unsafe position.pointee
                unsafe position += 1
                switch escape {
                case .quote, .backslash, .slash:
                    unsafe buffer[written] = escape
                    written += 1
                case .lowercaseB:
                    unsafe buffer[written] = .backspace
                    written += 1
                case .lowercaseF:
                    unsafe buffer[written] = .formFeed
                    written += 1
                case .lowercaseN:
                    unsafe buffer[written] = .newline
                    written += 1
                case .lowercaseR:
                    unsafe buffer[written] = .carriageReturn
                    written += 1
                case .lowercaseT:
                    unsafe buffer[written] = .tab
                    written += 1
                case .lowercaseU:
                    let first = try unsafe parseHex(at: &position)
                    var scalar = first
                    if first >= .highSurrogateStart,
                       first <= .highSurrogateEnd {
                        guard unsafe end - position >= 2,
                              unsafe position[0] == .backslash,
                              unsafe position[1] == .lowercaseU else {
                            throw DeserializationError.invalidUnicode
                        }
                        unsafe position += 2
                        let second = try unsafe parseHex(at: &position)
                        guard second >= .lowSurrogateStart,
                              second <= .lowSurrogateEnd else {
                            throw DeserializationError.invalidUnicode
                        }
                        scalar = 0x10000 + (((first & 0x3FF) << 10) | (second & 0x3FF))
                    } else if first >= .lowSurrogateStart, first <= .lowSurrogateEnd {
                        throw DeserializationError.invalidUnicode
                    }
                    unsafe written += encode_scalar(scalar, into: buffer + written)
                default:
                    throw DeserializationError.invalidEscape
                }
                unsafe run = position
                unsafe position = scanLongPlain(position, &seen)
            }
        }

        @inline(__always)
        private func parseHex(
            at position: inout UnsafePointer<UInt8>
        ) throws -> UInt32 {
            var value: UInt32 = 0
            for _ in 0..<4 {
                guard unsafe position < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                let byte = unsafe position.pointee
                unsafe position += 1
                let digit: UInt32
                switch byte {
                case UInt8.digitZero...UInt8.digitNine:
                    digit = UInt32(byte &- .digitZero)
                case UInt8.lowercaseA...UInt8.lowercaseF:
                    digit = UInt32(byte &- .lowercaseA) + 10
                case UInt8.uppercaseA...UInt8.uppercaseF:
                    digit = UInt32(byte &- .uppercaseA) + 10
                default:
                    throw DeserializationError.invalidUnicode
                }
                value = (value << 4) | digit
            }
            return value
        }

        @inline(__always)
        private mutating func intern(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            _ seen: UInt64,
            owned: Bool
        ) throws -> UInt32 {
            let hash = unsafe hash_key(
                bytes,
                count
            )
            let mask = slotCapacity &- 1
            var index = Int(truncatingIfNeeded: hash) & mask
            while true {
                let slot = unsafe slots[index]
                guard let existing = unsafe slot.bytes else {
                    break
                }
                if unsafe slot.hash == hash,
                   unsafe slot.count == count,
                   unsafe memcmp(existing, bytes, count) == 0 {
                    return unsafe slot.id
                }
                index = (index &+ 1) & mask
            }
            return try unsafe insertKey(
                bytes,
                count,
                seen,
                hash,
                owned: owned
            )
        }

        @inline(never)
        private mutating func insertKey(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            _ seen: UInt64,
            _ hash: UInt32,
            owned: Bool
        ) throws -> UInt32 {
            let string = try unsafe makeString(
                bytes,
                count,
                seen
            )
            var stored = unsafe bytes
            if owned {
                let copy = UnsafeMutablePointer<UInt8>.allocate(capacity: max(count, 1))
                unsafe copy.update(
                    from: bytes,
                    count: count
                )
                unsafe ownedKeyBytes.append(copy)
                unsafe stored = UnsafePointer(copy)
            }
            if (keys.count + 1) * 2 > slotCapacity {
                growSlots()
            }
            let id = UInt32(keys.count)
            keys.append(string)
            let mask = slotCapacity &- 1
            var index = Int(truncatingIfNeeded: hash) & mask
            while unsafe slots[index].bytes != nil {
                index = (index &+ 1) & mask
            }
            unsafe slots[index] = KeySlot(
                bytes: stored,
                count: count,
                hash: hash,
                id: id
            )
            return id
        }

        private mutating func growSlots() {
            let capacity = slotCapacity * 2
            let grown = unsafe allocate_slots(capacity)
            let mask = capacity &- 1
            for index in 0..<slotCapacity {
                let slot = unsafe slots[index]
                guard unsafe slot.bytes != nil else {
                    continue
                }
                var target = unsafe Int(truncatingIfNeeded: slot.hash) & mask
                while unsafe grown[target].bytes != nil {
                    target = (target &+ 1) & mask
                }
                unsafe grown[target] = slot
            }
            unsafe slots.deallocate()
            unsafe slots = grown
            slotCapacity = capacity
        }

        @inline(__always)
        private mutating func closeArray() {
            frameCount &-= 1
            let first = unsafe frames[frameCount].valueStart
            let count = valueCount - first
            let source = unsafe values + first
            var array: [JSON]
            if count <= .appendedArrayLimit {
                array = []
                array.reserveCapacity(count)
                for index in 0..<count {
                    unsafe array.append((source + index).move())
                }
            } else {
                array = unsafe [JSON](unsafeUninitializedCapacity: count) { buffer, initialized in
                    unsafe buffer.baseAddress.unsafelyUnwrapped.moveInitialize(from: source, count: count)
                    initialized = count
                }
            }
            valueCount = first
            push(.array(array))
        }

        private mutating func closeObject() throws {
            let frame = unsafe frames[frameCount - 1]
            let count = valueCount - frame.valueStart
            let source = unsafe values + frame.valueStart
            let ids = unsafe keyIDs + frame.keyStart

            if requireUniqueKeys,
               count > 1 {
                try unsafe checkUnique(
                    ids,
                    count
                )
            }

            frameCount &-= 1
            valueCount = frame.valueStart
            keyIDCount = frame.keyStart

            let canUseShape = count >= 2 && !omitNullObjectValues
            var signature: UInt64 = 0
            if canUseShape {
                signature = UInt64(truncatingIfNeeded: count) &* .hashSeed
                for index in 0..<count {
                    unsafe signature = (signature ^ UInt64(ids[index])) &* .signaturePrime
                }
                if let shape = unsafe shape(matching: signature, ids, count) {
                    var object = shape.template
                    #if compiler(>=6.4)
                        shape.indices.withUnsafeBufferPointer { indices in
                            unsafe fill_values(
                                &object.values,
                                indices,
                                source,
                                count
                            )
                        }
                    #else
                        unsafe shape.indices.withUnsafeBufferPointer { indices in
                            unsafe fill_values(
                                &object.values,
                                indices,
                                source,
                                count
                            )
                        }
                    #endif
                    push(.object(object))
                    return
                }
            }

            var object = Object(minimumCapacity: count)
            if omitNullObjectValues {
                for index in 0..<count {
                    let value = unsafe (source + index).move()
                    if value.isNull {
                        continue
                    }
                    unsafe object[keys[Int(ids[index])]] = value
                }
            } else {
                for index in 0..<count {
                    unsafe object[keys[Int(ids[index])]] = (source + index).move()
                }
            }

            if canUseShape,
               object.count == count,
               shapeCount < .maxShapes {
                unsafe cacheShape(
                    signature,
                    ids,
                    count,
                    object
                )
            }
            push(.object(object))
        }

        private mutating func checkUnique(
            _ ids: UnsafeMutablePointer<UInt32>,
            _ count: Int
        ) throws {
            if stampCapacity < keys.count {
                let capacity = max(
                    keys.count,
                    stampCapacity * 2
                )
                let grown = UnsafeMutablePointer<Int>.allocate(capacity: capacity)
                unsafe grown.initialize(
                    repeating: 0,
                    count: capacity
                )
                if let stamps = unsafe stamps {
                    unsafe grown.update(
                        from: stamps,
                        count: stampCapacity
                    )
                    unsafe stamps.deallocate()
                }
                unsafe stamps = grown
                stampCapacity = capacity
            }
            stamp += 1
            let stamps = unsafe stamps.unsafelyUnwrapped
            for index in 0..<count {
                let id = unsafe Int(ids[index])
                if unsafe stamps[id] == stamp {
                    throw DeserializationError.duplicateKey
                }
                unsafe stamps[id] = stamp
            }
        }

        @inline(__always)
        private func shape(
            matching signature: UInt64,
            _ ids: UnsafeMutablePointer<UInt32>,
            _ count: Int
        ) -> Shape? {
            guard shapeCount > 0 else {
                return nil
            }
            let mask = .shapeSlots &- 1
            var index = Int(truncatingIfNeeded: signature >> 40) & mask
            while let shape = shapes[index] {
                if shape.ids.count == count {
                    #if compiler(>=6.4)
                        let matches = shape.ids.withUnsafeBufferPointer { buffer in
                            #if canImport(Darwin)
                                unsafe memcmp(
                                    buffer.baseAddress,
                                    ids,
                                    count &* 4
                                ) == 0
                            #else
                                unsafe memcmp(
                                    buffer.baseAddress.unsafelyUnwrapped,
                                    ids,
                                    count &* 4
                                ) == 0
                            #endif
                        }
                    #else
                        let matches = unsafe shape.ids.withUnsafeBufferPointer { buffer in
                            #if canImport(Darwin)
                                unsafe memcmp(
                                    buffer.baseAddress,
                                    ids,
                                    count &* 4
                                ) == 0
                            #else
                                unsafe memcmp(
                                    buffer.baseAddress.unsafelyUnwrapped,
                                    ids,
                                    count &* 4
                                ) == 0
                            #endif
                        }
                    #endif
                    if matches {
                        return shape
                    }
                }
                index = (index &+ 1) & mask
            }
            return nil
        }

        @inline(never)
        private mutating func cacheShape(
            _ signature: UInt64,
            _ ids: UnsafeMutablePointer<UInt32>,
            _ count: Int,
            _ object: Object
        ) {
            var template = object
            for index in template.indices {
                template.values[index] = .null
            }
            var indices = [Object.Index]()
            indices.reserveCapacity(count)
            for index in 0..<count {
                unsafe indices.append(template.index(forKey: keys[Int(ids[index])]).unsafelyUnwrapped)
            }
            let shape = unsafe Shape(
                ids: [UInt32](
                    UnsafeBufferPointer(
                        start: ids,
                        count: count
                    )
                ),
                template: template,
                indices: indices
            )
            if shapes.isEmpty {
                shapes = ContiguousArray(
                    repeating: nil,
                    count: .shapeSlots
                )
            }
            let mask = .shapeSlots &- 1
            var index = Int(truncatingIfNeeded: signature >> 40) & mask
            while shapes[index] != nil {
                index = (index &+ 1) & mask
            }
            shapes[index] = shape
            shapeCount += 1
        }

        @inline(__always)
        private mutating func parseNumber() throws {
            let start = unsafe cursor
            var position = unsafe cursor
            var isNegative = false
            if unsafe position.pointee == .minus {
                isNegative = true
                unsafe position += 1
            }
            guard unsafe position < end,
                  unsafe position.pointee &- .digitZero <= 9 else {
                throw DeserializationError.invalidNumber
            }

            var mantissa: UInt64 = 0
            var digitCount = 0
            var exponent = 0
            var isExact = true
            var isInteger = true

            if unsafe position.pointee == .digitZero {
                unsafe position += 1
                if unsafe position < end,
                   unsafe position.pointee &- .digitZero <= 9 {
                    throw DeserializationError.invalidNumber
                }
            } else {
                let digits = unsafe position
                while unsafe position < end {
                    let digit = unsafe position.pointee &- .digitZero
                    guard digit <= 9 else {
                        break
                    }
                    mantissa = mantissa &* 10 &+ UInt64(digit)
                    unsafe position += 1
                }
                digitCount = unsafe position - digits
            }

            if unsafe position < end,
               unsafe position.pointee == .decimalPoint {
                isInteger = false
                unsafe position += 1
                guard unsafe position < end,
                      unsafe position.pointee &- .digitZero <= 9 else {
                    throw DeserializationError.invalidNumber
                }
                let digits = unsafe position
                while unsafe position < end {
                    let digit = unsafe position.pointee &- .digitZero
                    guard digit <= 9 else {
                        break
                    }
                    mantissa = mantissa &* 10 &+ UInt64(digit)
                    unsafe position += 1
                }
                exponent = unsafe digits - position
                digitCount += unsafe position - digits
            }

            if unsafe position < end,
               unsafe position.pointee | .lowercaseBit == .lowercaseE {
                isInteger = false
                unsafe position += 1
                var exponentIsNegative = false
                if unsafe position < end,
                   unsafe position.pointee == .plus || position.pointee == .minus {
                    exponentIsNegative = unsafe position.pointee == .minus
                    unsafe position += 1
                }
                guard unsafe position < end,
                      unsafe position.pointee &- .digitZero <= 9 else {
                    throw DeserializationError.invalidNumber
                }
                var explicitExponent = 0
                while unsafe position < end {
                    let digit = unsafe position.pointee &- .digitZero
                    guard digit <= 9 else {
                        break
                    }
                    if explicitExponent < .exponentLimit {
                        explicitExponent = explicitExponent * 10 + Int(digit)
                    } else {
                        isExact = false
                    }
                    unsafe position += 1
                }
                exponent += exponentIsNegative ? -explicitExponent : explicitExponent
            }

            unsafe cursor = position

            if isExact,
               digitCount <= .exactDigitLimit {
                if !isInteger {
                    if let exponent = Int32(exactly: exponent) {
                        return push(.number(Number(.decimal(significand: mantissa, exponent: exponent, isNegative: isNegative))))
                    }
                } else if !isNegative {
                    return push(.number(Number(mantissa <= Int64.max.magnitude ? .int(Int64(truncatingIfNeeded: mantissa)) : .uint(mantissa))))
                } else if mantissa != 0,
                          mantissa <= Int64.min.magnitude {
                    return push(.number(Number(.int(Int64(truncatingIfNeeded: 0 &- mantissa)))))
                }
            }
            try unsafe push(
                .number(
                    wide_number(
                        start,
                        position
                    )
                )
            )
        }

        deinit {
            unsafe values.deinitialize(count: valueCount)
            unsafe values.deallocate()
            unsafe keyIDs.deallocate()
            unsafe frames.deallocate()
            unsafe slots.deallocate()
            unsafe scratch?.deallocate()
            unsafe stamps?.deallocate()
            for unsafe bytes in unsafe ownedKeyBytes {
                unsafe bytes.deallocate()
            }
        }

    }

}

extension Int {

    fileprivate static let exponentLimit = 100_000_000
    fileprivate static let exactDigitLimit = 19
    fileprivate static let maxShapes = 256
    fileprivate static let shapeSlots = 512
    fileprivate static let appendedArrayLimit = 32
    fileprivate static let initialValueCapacity = 64
    fileprivate static let initialKeyIDCapacity = 64
    fileprivate static let initialFrameCapacity = 32
    fileprivate static let initialSlotCapacity = 64
    fileprivate static let minimumScratchCapacity = 25

}

extension UInt8 {

    fileprivate static let quote: UInt8 = 0x22
    fileprivate static let backslash: UInt8 = 0x5C
    fileprivate static let leftBrace: UInt8 = 0x7B
    fileprivate static let rightBrace: UInt8 = 0x7D
    fileprivate static let leftBracket: UInt8 = 0x5B
    fileprivate static let rightBracket: UInt8 = 0x5D
    fileprivate static let comma: UInt8 = 0x2C
    fileprivate static let colon: UInt8 = 0x3A
    fileprivate static let slash: UInt8 = 0x2F
    fileprivate static let digitNine: UInt8 = 0x39
    fileprivate static let uppercaseA: UInt8 = 0x41
    fileprivate static let uppercaseF: UInt8 = 0x46
    fileprivate static let lowercaseA: UInt8 = 0x61
    fileprivate static let lowercaseB: UInt8 = 0x62
    fileprivate static let lowercaseF: UInt8 = 0x66
    fileprivate static let lowercaseN: UInt8 = 0x6E
    fileprivate static let lowercaseR: UInt8 = 0x72
    fileprivate static let lowercaseT: UInt8 = 0x74
    fileprivate static let lowercaseU: UInt8 = 0x75
    fileprivate static let space: UInt8 = 0x20
    fileprivate static let tab: UInt8 = 0x09
    fileprivate static let newline: UInt8 = 0x0A
    fileprivate static let carriageReturn: UInt8 = 0x0D
    fileprivate static let backspace: UInt8 = 0x08
    fileprivate static let formFeed: UInt8 = 0x0C
    fileprivate static let byteOrderMark: (UInt8, UInt8, UInt8) = (0xEF, 0xBB, 0xBF)

}

extension UInt32 {

    fileprivate static let literalTrue: UInt32 = 0x6575_7274
    fileprivate static let literalFalseSuffix: UInt32 = 0x6573_6C61
    fileprivate static let literalNull: UInt32 = 0x6C6C_756E
    fileprivate static let highSurrogateStart: UInt32 = 0xD800
    fileprivate static let highSurrogateEnd: UInt32 = 0xDBFF
    fileprivate static let lowSurrogateStart: UInt32 = 0xDC00
    fileprivate static let lowSurrogateEnd: UInt32 = 0xDFFF

}

extension UInt64 {

    fileprivate static let ones: UInt64 = 0x0101_0101_0101_0101
    fileprivate static let highBits: UInt64 = 0x8080_8080_8080_8080
    fileprivate static let whitespaceMask: UInt64 = 0x1_0000_2600
    fileprivate static let hashSeed: UInt64 = 0x9E37_79B9_7F4A_7C15
    fileprivate static let hashMultiplier: UInt64 = 0xFF51_AFD7_ED55_8CCD
    fileprivate static let hashFinalizer: UInt64 = 0xC4CE_B9FE_1A85_EC53
    fileprivate static let signaturePrime: UInt64 = 0x100_0000_01B3

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func stops(
    in word: UInt64
) -> UInt64 {
    let control = (word &- .ones &* UInt64(UInt8.space)) & ~word
    let quoted = word ^ (.ones &* UInt64(UInt8.quote))
    let escaped = word ^ (.ones &* UInt64(UInt8.backslash))
    return (control | ((quoted &- .ones) & ~quoted) | ((escaped &- .ones) & ~escaped)) & .highBits
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func is_whitespace(
    _ byte: UInt8
) -> Bool {
    byte <= .space && (UInt64.whitespaceMask >> UInt64(byte)) & 1 != 0
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func encode_scalar(
    _ scalar: UInt32,
    into buffer: UnsafeMutablePointer<UInt8>
) -> Int {
    if scalar <= 0x7F {
        unsafe buffer[0] = UInt8(truncatingIfNeeded: scalar)
        return 1
    }
    if scalar <= 0x7FF {
        unsafe buffer[0] = UInt8(truncatingIfNeeded: 0xC0 | (scalar >> 6))
        unsafe buffer[1] = UInt8(truncatingIfNeeded: 0x80 | (scalar & 0x3F))
        return 2
    }
    if scalar <= 0xFFFF {
        unsafe buffer[0] = UInt8(truncatingIfNeeded: 0xE0 | (scalar >> 12))
        unsafe buffer[1] = UInt8(truncatingIfNeeded: 0x80 | ((scalar >> 6) & 0x3F))
        unsafe buffer[2] = UInt8(truncatingIfNeeded: 0x80 | (scalar & 0x3F))
        return 3
    }
    unsafe buffer[0] = UInt8(truncatingIfNeeded: 0xF0 | (scalar >> 18))
    unsafe buffer[1] = UInt8(truncatingIfNeeded: 0x80 | ((scalar >> 12) & 0x3F))
    unsafe buffer[2] = UInt8(truncatingIfNeeded: 0x80 | ((scalar >> 6) & 0x3F))
    unsafe buffer[3] = UInt8(truncatingIfNeeded: 0x80 | (scalar & 0x3F))
    return 4
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func hash_key(
    _ bytes: UnsafePointer<UInt8>,
    _ count: Int
) -> UInt32 {
    var hash = UInt64(truncatingIfNeeded: count) &* .hashSeed
    var position = unsafe UnsafeRawPointer(bytes)
    var remaining = count
    while remaining >= 8 {
        unsafe hash = (hash ^ position.loadUnaligned(as: UInt64.self)) &* .hashMultiplier
        hash ^= hash >> 29
        unsafe position += 8
        remaining -= 8
    }
    if remaining >= 4 {
        let head = unsafe UInt64(position.loadUnaligned(as: UInt32.self))
        let tail = unsafe UInt64(
            position.loadUnaligned(
                fromByteOffset: remaining - 4,
                as: UInt32.self
            )
        )
        hash = (hash ^ (head | (tail << 32))) &* .hashMultiplier
    } else if remaining > 0 {
        let head = unsafe UInt64(position.load(as: UInt8.self))
        let middle = unsafe UInt64(
            position.load(
                fromByteOffset: remaining >> 1,
                as: UInt8.self
            )
        )
        let tail = unsafe UInt64(
            position.load(
                fromByteOffset: remaining - 1,
                as: UInt8.self
            )
        )
        hash = (hash ^ (head | (middle << 8) | (tail << 16))) &* .hashMultiplier
    }
    hash ^= hash >> 32
    hash = hash &* .hashFinalizer
    hash ^= hash >> 32
    return UInt32(truncatingIfNeeded: hash)
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
private func allocate_slots(
    _ capacity: Int
) -> UnsafeMutablePointer<JSON.Parser.KeySlot> {
    let size = unsafe capacity * MemoryLayout<JSON.Parser.KeySlot>.stride
    let memory = unsafe UnsafeMutableRawPointer.allocate(
        byteCount: size,
        alignment: MemoryLayout<JSON.Parser.KeySlot>.alignment
    )
    unsafe memset(
        memory,
        0,
        size
    )
    return unsafe memory.assumingMemoryBound(to: JSON.Parser.KeySlot.self)
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func fill_values(
    _ values: inout JSON.Object.Values,
    _ indices: UnsafeBufferPointer<JSON.Object.Index>,
    _ source: UnsafeMutablePointer<JSON>,
    _ count: Int
) {
    for index in 0..<count {
        unsafe values[indices[index]] = (source + index).move()
    }
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(never)
private func wide_number(
    _ start: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>
) throws -> JSON.Number {
    guard let number = unsafe JSON.Number(
        token: UnsafeBufferPointer(
            start: start,
            count: end - start
        )
    ) else {
        throw JSON.DeserializationError.invalidNumber
    }
    return number
}
