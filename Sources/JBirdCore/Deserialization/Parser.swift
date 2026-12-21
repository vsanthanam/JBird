// JBird
// Parser.swift
//
// MIT License
//
// Copyright (c) 2026 Varun Santhanam
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

import Foundation

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON {

    struct Parser: ~Copyable {

        init(
            _ start: UnsafePointer<UInt8>,
            _ count: Int,
            _ options: DeserializationOptions,
            _ maxDepth: Int
        ) {
            end = start + count
            cursor = start
            self.maxDepth = maxDepth
            allowByteOrderMark = options.contains(.allowByteOrderMark)
            requireMinified = options.contains(.requireMinified)
            requireUniqueKeys = options.contains(.requireUniqueKeys)
            validateUTF8 = !options.contains(.allowInvalidUTF8)
            omitNullValues = options.contains(.omitNullValues)
            omitNullObjectValues = omitNullValues || options.contains(.omitNullKeys)

            valueCapacity = min(
                max(
                    count / .estimatedBytesPerValue,
                    .initialValueCapacity
                ),
                .largestInitialValueCapacity
            )
            values = .allocate(capacity: valueCapacity)
            keyIDCapacity = .initialKeyIDCapacity
            keyIDs = .allocate(capacity: keyIDCapacity)
            frameCapacity = .initialFrameCapacity
            frames = .allocate(capacity: frameCapacity)
            slotCapacity = .initialSlotCapacity
            slots = allocate_slots(slotCapacity)
        }

        consuming func parse() throws -> JSON {
            parseByteOrderMark()

            skipWhitespace()

            document: while true {
                guard cursor < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                if maxDepth > 0,
                   frameCount >= maxDepth {
                    throw DeserializationError.depthLimitExceeded
                }

                let byte = cursor.pointee
                switch byte {
                case .quote:
                    cursor += 1
                    try push(.string(parseString()))
                case .leftBrace:
                    cursor += 1
                    skipWhitespace()
                    if cursor < end,
                       cursor.pointee == .rightBrace {
                        cursor += 1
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
                    cursor += 1
                    skipWhitespace()
                    if cursor < end,
                       cursor.pointee == .rightBracket {
                        cursor += 1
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
                    guard end - cursor >= 4,
                          loadWord(at: cursor) == .literalTrue else {
                        throw DeserializationError.invalidLiteral
                    }
                    cursor += 4
                    push(.bool(true))
                case .lowercaseF:
                    guard end - cursor >= 5,
                          loadWord(at: cursor + 1) == .literalFalseSuffix else {
                        throw DeserializationError.invalidLiteral
                    }
                    cursor += 5
                    push(.bool(false))
                case .lowercaseN:
                    guard end - cursor >= 4,
                          loadWord(at: cursor) == .literalNull else {
                        throw DeserializationError.invalidLiteral
                    }
                    cursor += 4
                    pushNull()
                case .minus,
                     UInt8.digitZero...UInt8.digitNine:
                    try parseNumbers(repeats: frameCount > 0 && frames[frameCount - 1].keyStart < 0)
                default:
                    throw DeserializationError.invalidCharacter
                }

                while frameCount > 0 {
                    skipWhitespace()
                    guard cursor < end else {
                        throw DeserializationError.unexpectedEndOfInput
                    }
                    let separator = cursor.pointee
                    cursor += 1
                    if frames[frameCount - 1].keyStart < 0 {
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
            guard cursor == end else {
                throw DeserializationError.invalidJSON
            }
            valueCount = 0
            return values.move()
        }

        private struct Frame {
            var valueStart: Int
            var keyStart: Int
        }

        fileprivate struct KeySlot {
            var bytes: UnsafePointer<UInt8>?
            var count: Int
            var hash: UInt32
            var id: UInt32
        }

        private final class Shape {

            init(
                ids: [UInt32],
                template: [String: Int]
            ) {
                self.ids = ids
                self.template = template
            }

            let ids: [UInt32]
            let template: [String: Int]

        }

        private struct Members: Sequence, IteratorProtocol {

            init(
                keys: UnsafePointer<String>,
                ids: UnsafePointer<UInt32>,
                values: UnsafeMutablePointer<JSON>,
                count: Int
            ) {
                self.keys = keys
                self.ids = ids
                self.values = values
                self.count = count
            }

            var underestimatedCount: Int {
                count &- index
            }

            @inline(__always)
            mutating func next() -> (String, JSON)? {
                guard index < count else {
                    return nil
                }
                let member = (keys[Int(ids[index])], (values + index).move())
                index &+= 1
                return member
            }

            private let keys: UnsafePointer<String>
            private let ids: UnsafePointer<UInt32>
            private let values: UnsafeMutablePointer<JSON>
            private let count: Int
            private var index = 0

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
        private var ownedKeyBytes = ContiguousArray<UnsafeMutablePointer<UInt8>>()
        private var stamps: UnsafeMutablePointer<Int>?
        private var stampCapacity = 0
        private var stamp = 0
        private var shapes = ContiguousArray<Shape?>()
        private var shapeCount = 0

        @inline(__always)
        private mutating func parseByteOrderMark() {
            if allowByteOrderMark,
               end - cursor >= 3,
               cursor[0] == UInt8.byteOrderMark.0,
               cursor[1] == UInt8.byteOrderMark.1,
               cursor[2] == UInt8.byteOrderMark.2 {
                cursor += 3
            }
        }

        @inline(__always)
        private mutating func push(
            _ value: consuming JSON
        ) {
            if valueCount == valueCapacity {
                growValues()
            }
            (values + valueCount).initialize(to: value)
            valueCount &+= 1
        }

        @inline(__always)
        private mutating func pushNull() {
            if frameCount > 0,
               frames[frameCount - 1].keyStart < 0,
               omitNullValues {
                return
            }
            push(.null)
        }

        @inline(never)
        private mutating func growValues() {
            let capacity = valueCapacity * 2
            let grown = UnsafeMutablePointer<JSON>.allocate(capacity: capacity)
            grown.moveInitialize(
                from: values,
                count: valueCount
            )
            values.deallocate()
            values = grown
            valueCapacity = capacity
        }

        @inline(__always)
        private mutating func push(
            keyID id: UInt32
        ) {
            if keyIDCount == keyIDCapacity {
                growKeyIDs()
            }
            keyIDs[keyIDCount] = id
            keyIDCount &+= 1
        }

        @inline(never)
        private mutating func growKeyIDs() {
            let capacity = keyIDCapacity * 2
            let grown = UnsafeMutablePointer<UInt32>.allocate(capacity: capacity)
            grown.moveInitialize(
                from: keyIDs,
                count: keyIDCount
            )
            keyIDs.deallocate()
            keyIDs = grown
            keyIDCapacity = capacity
        }

        @inline(__always)
        private mutating func push(
            frame: Frame
        ) {
            if frameCount == frameCapacity {
                growFrames()
            }
            frames[frameCount] = frame
            frameCount &+= 1
        }

        @inline(never)
        private mutating func growFrames() {
            let capacity = frameCapacity * 2
            let grown = UnsafeMutablePointer<Frame>.allocate(capacity: capacity)
            grown.moveInitialize(
                from: frames,
                count: frameCount
            )
            frames.deallocate()
            frames = grown
            frameCapacity = capacity
        }

        @inline(__always)
        private mutating func reserveScratch(
            withCapacity capacity: Int
        ) -> UnsafeMutablePointer<UInt8> {
            if let scratch,
               capacity <= scratchCapacity {
                return scratch
            }
            return growScratch(withCapacity: capacity)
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
            if let scratch {
                grown.moveInitialize(
                    from: scratch,
                    count: scratchCapacity
                )
                scratch.deallocate()
            }
            scratch = grown
            scratchCapacity = newCapacity
            return grown
        }

        @inline(__always)
        private mutating func skipWhitespace() {
            if requireMinified {
                return
            }
            guard cursor < end,
                  is_whitespace(cursor.pointee) else {
                return
            }
            cursor += 1
            guard cursor < end,
                  is_whitespace(cursor.pointee) else {
                return
            }
            cursor = skip_long_whitespace(
                cursor + 1,
                end
            )
        }

        @inline(__always)
        private func loadWord(
            at position: UnsafePointer<UInt8>
        ) -> UInt32 {
            UInt32(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt32.self))
        }

        @inline(__always)
        private func scanPlain(
            from: UnsafePointer<UInt8>,
            seen: inout UInt64
        ) -> UnsafePointer<UInt8> {
            var position = from
            if end - position >= 8 {
                let word = UInt64(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt64.self))
                let stops = stops(in: word)
                if stops != 0 {
                    let offset = stops.trailingZeroBitCount >> 3
                    seen |= word & ((1 << UInt64(offset &* 8)) &- 1)
                    return position + offset
                }
                seen |= word
                position += 8
                return scan_long_plain(
                    position,
                    end,
                    &seen
                )
            }
            while position < end {
                let byte = position.pointee
                if byte == .quote || byte == .backslash || byte < .space {
                    return position
                }
                seen |= UInt64(byte)
                position += 1
            }
            return position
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
            let string = String(unsafeUninitializedCapacity: count) { buffer in
                UnsafeMutableRawPointer(buffer.baseAddress.unsafelyUnwrapped).copyMemory(
                    from: bytes,
                    byteCount: count
                )
                return count
            }
            if seen & .highBits != 0,
               validateUTF8 {
                try validate(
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
            let matches = utf8.count == count && utf8.withContiguousStorageIfAvailable { buffer in
                #if canImport(Darwin)
                    memcmp(
                        buffer.baseAddress,
                        bytes,
                        count
                    ) == 0
                #else
                    memcmp(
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
            let content = cursor
            var seen: UInt64 = 0
            let stop = scanPlain(
                from: content,
                seen: &seen
            )
            guard stop < end else {
                throw DeserializationError.unexpectedEndOfInput
            }
            if stop.pointee == .quote {
                cursor = stop + 1
                return try makeString(
                    content,
                    stop - content,
                    seen
                )
            }
            let count = try decodeEscapes(
                from: content,
                firstStop: stop,
                seen: &seen
            )
            return try makeString(
                scratch.unsafelyUnwrapped,
                count,
                seen
            )
        }

        @inline(__always)
        private mutating func parseKey() throws {
            skipWhitespace()
            guard cursor < end, cursor.pointee == .quote else {
                throw DeserializationError.missingObjectKey
            }
            let content = cursor + 1
            var seen: UInt64 = 0
            let stop = scanPlain(
                from: content,
                seen: &seen
            )
            guard stop < end else {
                throw DeserializationError.unexpectedEndOfInput
            }
            if stop.pointee == .quote {
                cursor = stop + 1
                try push(
                    keyID: intern(
                        content,
                        stop - content,
                        seen,
                        owned: false
                    )
                )
            } else {
                let count = try decodeEscapes(
                    from: content,
                    firstStop: stop,
                    seen: &seen
                )
                try push(
                    keyID: intern(
                        scratch.unsafelyUnwrapped,
                        count,
                        seen,
                        owned: true
                    )
                )
            }
            skipWhitespace()
            guard cursor < end,
                  cursor.pointee == .colon else {
                throw DeserializationError.expectedColon
            }
            cursor += 1
            skipWhitespace()
        }

        @inline(never)
        private mutating func decodeEscapes(
            from content: UnsafePointer<UInt8>,
            firstStop: UnsafePointer<UInt8>,
            seen: inout UInt64
        ) throws -> Int {
            var written = 0
            var run = content
            var position = firstStop
            while true {
                let length = position - run
                let buffer = reserveScratch(withCapacity: written + length + 4)
                (buffer + written).update(
                    from: run,
                    count: length
                )
                written += length

                guard position < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                let byte = position.pointee
                if byte == .quote {
                    cursor = position + 1
                    return written
                }
                guard byte == .backslash else {
                    throw DeserializationError.invalidString
                }
                position += 1
                guard position < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                let escape = position.pointee
                position += 1
                switch escape {
                case .quote, .backslash, .slash:
                    buffer[written] = escape
                    written += 1
                case .lowercaseB:
                    buffer[written] = .backspace
                    written += 1
                case .lowercaseF:
                    buffer[written] = .formFeed
                    written += 1
                case .lowercaseN:
                    buffer[written] = .newline
                    written += 1
                case .lowercaseR:
                    buffer[written] = .carriageReturn
                    written += 1
                case .lowercaseT:
                    buffer[written] = .tab
                    written += 1
                case .lowercaseU:
                    let first = try parseHex(at: &position)
                    var scalar = first
                    if first >= .highSurrogateStart,
                       first <= .highSurrogateEnd {
                        guard end - position >= 2,
                              position[0] == .backslash,
                              position[1] == .lowercaseU else {
                            throw DeserializationError.invalidUnicode
                        }
                        position += 2
                        let second = try parseHex(at: &position)
                        guard second >= .lowSurrogateStart,
                              second <= .lowSurrogateEnd else {
                            throw DeserializationError.invalidUnicode
                        }
                        scalar = 0x10000 + (((first & 0x3FF) << 10) | (second & 0x3FF))
                    } else if first >= .lowSurrogateStart, first <= .lowSurrogateEnd {
                        throw DeserializationError.invalidUnicode
                    }
                    written += encode_scalar(scalar, into: buffer + written)
                default:
                    throw DeserializationError.invalidEscape
                }
                run = position
                position = scan_long_plain(
                    position,
                    end,
                    &seen
                )
            }
        }

        @inline(__always)
        private func parseHex(
            at position: inout UnsafePointer<UInt8>
        ) throws -> UInt32 {
            var value: UInt32 = 0
            for _ in 0..<4 {
                guard position < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                let byte = position.pointee
                position += 1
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
            let hash = hash_key(
                bytes,
                count
            )
            let mask = slotCapacity &- 1
            var index = Int(truncatingIfNeeded: hash) & mask
            while true {
                let slot = slots[index]
                guard let existing = slot.bytes else {
                    break
                }
                if slot.hash == hash, slot.count == count,
                   memcmp(existing, bytes, count) == 0 {
                    return slot.id
                }
                index = (index &+ 1) & mask
            }
            return try insertKey(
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
            let string = try makeString(
                bytes,
                count,
                seen
            )
            var stored = bytes
            if owned {
                let copy = UnsafeMutablePointer<UInt8>.allocate(capacity: max(count, 1))
                copy.update(
                    from: bytes,
                    count: count
                )
                ownedKeyBytes.append(copy)
                stored = UnsafePointer(copy)
            }
            if (keys.count + 1) * 2 > slotCapacity {
                growSlots()
            }
            let id = UInt32(keys.count)
            keys.append(string)
            let mask = slotCapacity &- 1
            var index = Int(truncatingIfNeeded: hash) & mask
            while slots[index].bytes != nil {
                index = (index &+ 1) & mask
            }
            slots[index] = KeySlot(
                bytes: stored,
                count: count,
                hash: hash,
                id: id
            )
            return id
        }

        private mutating func growSlots() {
            let capacity = slotCapacity * 2
            let grown = allocate_slots(capacity)
            let mask = capacity &- 1
            for index in 0..<slotCapacity {
                let slot = slots[index]
                guard slot.bytes != nil else {
                    continue
                }
                var target = Int(truncatingIfNeeded: slot.hash) & mask
                while grown[target].bytes != nil {
                    target = (target &+ 1) & mask
                }
                grown[target] = slot
            }
            slots.deallocate()
            slots = grown
            slotCapacity = capacity
        }

        @inline(__always)
        private mutating func closeArray() {
            frameCount &-= 1
            let first = frames[frameCount].valueStart
            let count = valueCount - first
            let source = values + first
            var array: [JSON]
            switch count {
            case 1:
                array = [source.move()]
            case 2:
                array = [
                    source.move(),
                    (source + 1).move()
                ]
            case 3:
                array = [
                    source.move(),
                    (source + 1).move(),
                    (source + 2).move()
                ]
            case 4:
                array = [
                    source.move(),
                    (source + 1).move(),
                    (source + 2).move(),
                    (source + 3).move()
                ]
            case ...Int.appendedArrayLimit:
                array = []
                array.reserveCapacity(count)
                for index in 0..<count {
                    array.append((source + index).move())
                }
            default:
                array = [JSON](unsafeUninitializedCapacity: count) { buffer, initialized in
                    buffer.baseAddress.unsafelyUnwrapped.moveInitialize(from: source, count: count)
                    initialized = count
                }
            }
            valueCount = first
            push(.array(array))
        }

        private mutating func closeObject() throws {
            let frame = frames[frameCount - 1]
            let count = valueCount - frame.valueStart
            let source = values + frame.valueStart
            let ids = keyIDs + frame.keyStart

            if requireUniqueKeys,
               count > 1 {
                try checkUnique(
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
                    signature = (signature ^ UInt64(ids[index])) &* .signaturePrime
                }
                if let shape = shape(matching: signature, ids, count) {
                    push(.object(shape.template.mapValues { (source + $0).move() }))
                    return
                }
            }

            var kept = count
            if omitNullObjectValues {
                kept = 0
                for index in 0..<count {
                    if (source + index).pointee.isNull {
                        continue
                    }
                    if kept != index {
                        (source + kept).moveInitialize(
                            from: source + index,
                            count: 1
                        )
                        ids[kept] = ids[index]
                    }
                    kept &+= 1
                }
            }

            let object = keys.withUnsafeBufferPointer { keys in
                Object(
                    Members(
                        keys: keys.baseAddress.unsafelyUnwrapped,
                        ids: ids,
                        values: source,
                        count: kept
                    )
                ) { _, value in
                    value
                }
            }

            if canUseShape,
               object.count == count,
               shapeCount < .maxShapes {
                cacheShape(signature, ids, count)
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
                grown.initialize(
                    repeating: 0,
                    count: capacity
                )
                if let stamps {
                    grown.update(
                        from: stamps,
                        count: stampCapacity
                    )
                    stamps.deallocate()
                }
                stamps = grown
                stampCapacity = capacity
            }
            stamp += 1
            let stamps = stamps.unsafelyUnwrapped
            for index in 0..<count {
                let id = Int(ids[index])
                if stamps[id] == stamp {
                    throw DeserializationError.duplicateKey
                }
                stamps[id] = stamp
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
                    let matches = shape.ids.withUnsafeBufferPointer { buffer in
                        #if canImport(Darwin)
                            memcmp(
                                buffer.baseAddress,
                                ids,
                                count &* 4
                            ) == 0
                        #else
                            memcmp(
                                buffer.baseAddress.unsafelyUnwrapped,
                                ids,
                                count &* 4
                            ) == 0
                        #endif
                    }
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
            _ count: Int
        ) {
            var template = [String: Int]()
            for index in 0..<count {
                template[keys[Int(ids[index])]] = index
            }
            let shape = Shape(
                ids: [UInt32](
                    UnsafeBufferPointer(
                        start: ids,
                        count: count
                    )
                ),
                template: template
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
        private mutating func parseNumbers(
            repeats: Bool
        ) throws {
            let end = end
            let skipsWhitespace = !requireMinified
            var position = cursor
            var allowsRun = true

            while true {
                var isPending = true
                if end - position >= .numberWindow {
                    let limit = end - .numberWindow
                    var slot = values + valueCount
                    let slotEnd = values + valueCapacity
                    while position <= limit,
                          slot < slotEnd {
                        var current = position
                        var isNegative = false
                        if current.pointee == .minus {
                            isNegative = true
                            current += 1
                            guard current.pointee &- .digitZero <= 9 else {
                                break
                            }
                        }
                        let integer = current
                        let first = UInt64(littleEndian: UnsafeRawPointer(current).loadUnaligned(as: UInt64.self)) ^ .zeros
                        let outside = first & .highNibbles
                        var mantissa: UInt64
                        if outside != 0 {
                            let count = outside.trailingZeroBitCount &>> 3
                            let run = (first &<< 1) &<< UInt64(truncatingIfNeeded: 63 &- (count &<< 3))
                            guard count != 0,
                                  (run &+ .sixes) & .carries == 0 else {
                                break
                            }
                            mantissa = eight_digits(run)
                            current += count
                        } else {
                            guard (first &+ .sixes) & .carries == 0 else {
                                break
                            }
                            mantissa = eight_digits(first)
                            current += 8
                            guard scan_digits(
                                &current,
                                &mantissa
                            ) else {
                                break
                            }
                        }
                        var digitCount = current - integer
                        if first & 0xFF == 0 {
                            guard digitCount == 1 else {
                                break
                            }
                            digitCount = 0
                        }
                        var terminator = current.pointee
                        var exponent = 0
                        var isInteger = true
                        if terminator == .decimalPoint {
                            let fraction = current + 1
                            current = fraction
                            guard scan_digits(
                                &current,
                                &mantissa
                            ) else {
                                break
                            }
                            exponent = fraction - current
                            guard exponent != 0 else {
                                break
                            }
                            digitCount &-= exponent
                            terminator = current.pointee
                            isInteger = false
                        }
                        guard digitCount <= .exactDigitLimit else {
                            break
                        }
                        if terminator | .lowercaseBit == .lowercaseE {
                            var scale = current + 1
                            var byte = scale.pointee
                            var isReciprocal = false
                            if byte == .minus {
                                isReciprocal = true
                                scale += 1
                                byte = scale.pointee
                            } else if byte == .plus {
                                scale += 1
                                byte = scale.pointee
                            }
                            var digit = byte &- .digitZero
                            guard digit <= 9 else {
                                break
                            }
                            var explicitExponent = Int(digit)
                            scale += 1
                            digit = scale.pointee &- .digitZero
                            if digit <= 9 {
                                explicitExponent = explicitExponent &* 10 &+ Int(digit)
                                scale += 1
                                digit = scale.pointee &- .digitZero
                                if digit <= 9 {
                                    explicitExponent = explicitExponent &* 10 &+ Int(digit)
                                    scale += 1
                                    guard scale.pointee &- .digitZero > 9 else {
                                        break
                                    }
                                }
                            }
                            exponent &+= isReciprocal ? 0 &- explicitExponent : explicitExponent
                            current = scale
                            terminator = current.pointee
                            isInteger = false
                        }
                        if !isInteger {
                            slot.initialize(to: .number(Number(.decimal(significand: mantissa, exponent: Int32(truncatingIfNeeded: exponent), isNegative: isNegative))))
                        } else if !isNegative {
                            slot.initialize(to: .number(Number(mantissa <= Int64.max.magnitude ? .int(Int64(truncatingIfNeeded: mantissa)) : .uint(mantissa))))
                        } else {
                            guard mantissa != 0,
                                  mantissa <= Int64.min.magnitude else {
                                break
                            }
                            slot.initialize(to: .number(Number(.int(Int64(truncatingIfNeeded: 0 &- mantissa)))))
                        }
                        slot += 1
                        position = current
                        isPending = false
                        guard repeats,
                              terminator == .comma else {
                            break
                        }
                        var next = current + 1
                        var byte = next.pointee
                        if skipsWhitespace,
                           is_whitespace(byte) {
                            next += 1
                            byte = next.pointee
                        }
                        guard byte &- .digitZero <= 9 || byte == .minus else {
                            break
                        }
                        position = next
                        isPending = true
                        guard allowsRun else {
                            continue
                        }
                        allowsRun = false
                        guard isInteger,
                              !isNegative,
                              digitCount <= 8,
                              byte != .minus,
                              next - current == 1 else {
                            continue
                        }
                        var start = next
                        var word = next
                        run: while word <= limit {
                            let lanes = UInt64(littleEndian: UnsafeRawPointer(word).loadUnaligned(as: UInt64.self)) ^ .zeros
                            var breaks = (((lanes & .lowBits) &+ .digitCeilings) | lanes) & .highBits
                            while breaks != 0 {
                                let shift = breaks.trailingZeroBitCount & 56
                                let stop = word + (shift &>> 3)
                                let count = stop - start
                                let digits = UInt64(littleEndian: UnsafeRawPointer(start).loadUnaligned(as: UInt64.self)) ^ .zeros
                                guard UInt(bitPattern: count &- 1) < 8,
                                      (lanes &>> UInt64(truncatingIfNeeded: shift)) & 0xFF == .commaLane,
                                      digits & 0xFF != 0 || count == 1,
                                      slot < slotEnd else {
                                    break run
                                }
                                slot.initialize(to: .number(Number(.int(Int64(truncatingIfNeeded: eight_digits(digits &<< UInt64(truncatingIfNeeded: 64 &- (count &<< 3))))))))
                                slot += 1
                                start = stop + 1
                                breaks &= breaks &- 1
                            }
                            guard start >= word else {
                                break
                            }
                            word += 8
                        }
                        let pending = start.pointee
                        guard pending &- .digitZero <= 9 || pending == .minus else {
                            position = start - 1
                            isPending = false
                            break
                        }
                        position = start
                    }
                    valueCount = slot - values
                }

                if isPending {
                    cursor = position
                    try parseNumber()
                    position = cursor
                }

                guard repeats else {
                    break
                }
                var next = position
                if skipsWhitespace {
                    next = skip_whitespace(
                        next,
                        end
                    )
                }
                guard next < end,
                      next.pointee == .comma else {
                    break
                }
                next += 1
                if skipsWhitespace {
                    next = skip_whitespace(
                        next,
                        end
                    )
                }
                guard next < end,
                      next.pointee &- .digitZero <= 9 || next.pointee == .minus else {
                    break
                }
                position = next
            }
            cursor = position
        }

        @inline(never)
        private mutating func parseNumber() throws {
            let start = cursor
            var position = cursor
            var isNegative = false
            if position.pointee == .minus {
                isNegative = true
                position += 1
            }
            guard position < end,
                  position.pointee &- .digitZero <= 9 else {
                throw DeserializationError.invalidNumber
            }

            var mantissa: UInt64 = 0
            var digitCount = 0
            var exponent = 0
            var isExact = true
            var isInteger = true

            if position.pointee == .digitZero {
                position += 1
                if position < end,
                   position.pointee &- .digitZero <= 9 {
                    throw DeserializationError.invalidNumber
                }
            } else {
                let digits = position
                while position < end {
                    let digit = position.pointee &- .digitZero
                    guard digit <= 9 else {
                        break
                    }
                    mantissa = mantissa &* 10 &+ UInt64(digit)
                    position += 1
                }
                digitCount = position - digits
            }

            if position < end,
               position.pointee == .decimalPoint {
                isInteger = false
                position += 1
                guard position < end,
                      position.pointee &- .digitZero <= 9 else {
                    throw DeserializationError.invalidNumber
                }
                let digits = position
                while position < end {
                    let digit = position.pointee &- .digitZero
                    guard digit <= 9 else {
                        break
                    }
                    mantissa = mantissa &* 10 &+ UInt64(digit)
                    position += 1
                }
                exponent = digits - position
                digitCount += position - digits
            }

            if position < end,
               position.pointee | .lowercaseBit == .lowercaseE {
                isInteger = false
                position += 1
                var exponentIsNegative = false
                if position < end,
                   position.pointee == .plus || position.pointee == .minus {
                    exponentIsNegative = position.pointee == .minus
                    position += 1
                }
                guard position < end,
                      position.pointee &- .digitZero <= 9 else {
                    throw DeserializationError.invalidNumber
                }
                var explicitExponent = 0
                while position < end {
                    let digit = position.pointee &- .digitZero
                    guard digit <= 9 else {
                        break
                    }
                    if explicitExponent < .exponentLimit {
                        explicitExponent = explicitExponent * 10 + Int(digit)
                    } else {
                        isExact = false
                    }
                    position += 1
                }
                exponent += exponentIsNegative ? -explicitExponent : explicitExponent
            }

            cursor = position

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
            try push(.number(wide_number(start, position)))
        }

        deinit {
            values.deinitialize(count: valueCount)
            values.deallocate()
            keyIDs.deallocate()
            frames.deallocate()
            slots.deallocate()
            scratch?.deallocate()
            stamps?.deallocate()
            for bytes in ownedKeyBytes {
                bytes.deallocate()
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
    fileprivate static let largestInitialValueCapacity = 16384
    fileprivate static let estimatedBytesPerValue = 4
    fileprivate static let numberWindow = 64
    fileprivate static let digitWindow = 24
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
    fileprivate static let lowBits: UInt64 = 0x7F7F_7F7F_7F7F_7F7F
    fileprivate static let spaces: UInt64 = 0x2020_2020_2020_2020
    fileprivate static let zeros: UInt64 = 0x3030_3030_3030_3030
    fileprivate static let highNibbles: UInt64 = 0xF0F0_F0F0_F0F0_F0F0
    fileprivate static let sixes: UInt64 = 0x0606_0606_0606_0606
    fileprivate static let carries: UInt64 = 0x1010_1010_1010_1010
    fileprivate static let digitCeilings: UInt64 = 0x7676_7676_7676_7676
    fileprivate static let commaLane: UInt64 = 0x1C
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
private func eight_digits(
    _ digits: UInt64
) -> UInt64 {
    let pairs = (digits &* 10) &+ (digits &>> 8)
    return (((pairs & 0x0000_00FF_0000_00FF) &* 0x000F_4240_0000_0064) &+ (((pairs &>> 16) & 0x0000_00FF_0000_00FF) &* 0x0000_2710_0000_0001)) &>> 32
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func scan_digits(
    _ position: inout UnsafePointer<UInt8>,
    _ mantissa: inout UInt64
) -> Bool {
    let limit = position + .digitWindow
    while position < limit {
        let lanes = UInt64(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt64.self)) ^ .zeros
        let outside = lanes & .highNibbles
        if outside == 0 {
            guard (lanes &+ .sixes) & .carries == 0 else {
                return false
            }
            mantissa = mantissa &* 100_000_000 &+ eight_digits(lanes)
            position += 8
            continue
        }
        let count = outside.trailingZeroBitCount &>> 3
        let run = (lanes &<< 1) &<< UInt64(truncatingIfNeeded: 63 &- (count &<< 3))
        guard (run &+ .sixes) & .carries == 0 else {
            return false
        }
        mantissa = mantissa &* ParserTables.integerPowersOfTen[count] &+ eight_digits(run)
        position += count
        return true
    }
    return false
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
private func skip_whitespace(
    _ position: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>
) -> UnsafePointer<UInt8> {
    guard position < end,
          is_whitespace(position.pointee) else {
        return position
    }
    let next = position + 1
    guard next < end,
          is_whitespace(next.pointee) else {
        return next
    }
    return skip_long_whitespace(
        next + 1,
        end
    )
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(never)
private func skip_long_whitespace(
    _ from: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>
) -> UnsafePointer<UInt8> {
    var position = from
    if end - position >= 8 {
        let difference = UInt64(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt64.self)) ^ .spaces
        let stops = (((difference & .lowBits) &+ .lowBits) | difference) & .highBits
        if stops != 0 {
            position += stops.trailingZeroBitCount >> 3
            if !is_whitespace(position.pointee) {
                return position
            }
        } else {
            position = skip_spaces(
                position + 8,
                end
            )
            if position < end,
               !is_whitespace(position.pointee) {
                return position
            }
        }
    }
    return skip_mixed_whitespace(
        position,
        end
    )
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(never)
private func skip_spaces(
    _ from: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>
) -> UnsafePointer<UInt8> {
    var position = from
    let space = SIMD16<UInt8>(repeating: .space)
    while end - position >= 64 {
        let source = UnsafeRawPointer(position)
        let first = source.loadUnaligned(as: SIMD16<UInt8>.self) ^ space
        let second = source.loadUnaligned(
            fromByteOffset: 16,
            as: SIMD16<UInt8>.self
        ) ^ space
        let third = source.loadUnaligned(
            fromByteOffset: 32,
            as: SIMD16<UInt8>.self
        ) ^ space
        let fourth = source.loadUnaligned(
            fromByteOffset: 48,
            as: SIMD16<UInt8>.self
        ) ^ space
        let lanes = unsafeBitCast(
            first | second | third | fourth,
            to: SIMD2<UInt64>.self
        )
        if lanes[0] | lanes[1] != 0 {
            break
        }
        position += 64
    }
    while end - position >= 16 {
        let lanes = unsafeBitCast(
            UnsafeRawPointer(position).loadUnaligned(as: SIMD16<UInt8>.self) ^ space,
            to: SIMD2<UInt64>.self
        )
        let low = UInt64(littleEndian: lanes[0])
        if low != 0 {
            return position + (low.trailingZeroBitCount >> 3)
        }
        let high = UInt64(littleEndian: lanes[1])
        if high != 0 {
            return position + 8 + (high.trailingZeroBitCount >> 3)
        }
        position += 16
    }
    return position
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(never)
private func skip_mixed_whitespace(
    _ from: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>
) -> UnsafePointer<UInt8> {
    var position = from
    let zero = SIMD16<UInt8>(repeating: 0)
    let full = SIMD16<UInt8>(repeating: 0xFF)
    let space = SIMD16<UInt8>(repeating: .space)
    let newline = SIMD16<UInt8>(repeating: .newline)
    let carriageReturn = SIMD16<UInt8>(repeating: .carriageReturn)
    let tab = SIMD16<UInt8>(repeating: .tab)
    while end - position >= 16 {
        let chunk = UnsafeRawPointer(position).loadUnaligned(as: SIMD16<UInt8>.self)
        let whitespace = (chunk .== space) .| (chunk .== newline) .| (chunk .== carriageReturn) .| (chunk .== tab)
        let lanes = unsafeBitCast(
            full.replacing(
                with: zero,
                where: whitespace
            ),
            to: SIMD2<UInt64>.self
        )
        let low = UInt64(littleEndian: lanes[0])
        if low != 0 {
            return position + (low.trailingZeroBitCount >> 3)
        }
        let high = UInt64(littleEndian: lanes[1])
        if high != 0 {
            return position + 8 + (high.trailingZeroBitCount >> 3)
        }
        position += 16
    }
    while position < end,
          is_whitespace(position.pointee) {
        position += 1
    }
    return position
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(never)
private func scan_long_plain(
    _ from: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>,
    _ seen: inout UInt64
) -> UnsafePointer<UInt8> {
    var position = from
    var seenChunks = SIMD16<UInt8>(repeating: 0)
    let quote = SIMD16<UInt8>(repeating: .quote)
    let backslash = SIMD16<UInt8>(repeating: .backslash)
    let space = SIMD16<UInt8>(repeating: .space)
    while end - position >= 16 {
        let chunk = UnsafeRawPointer(position).loadUnaligned(as: SIMD16<UInt8>.self)
        let stops = (chunk .== quote) .| (chunk .== backslash) .| (chunk .< space)
        if any(stops) {
            break
        }
        seenChunks |= chunk
        position += 16
    }
    let seenLanes = unsafeBitCast(
        seenChunks,
        to: SIMD2<UInt64>.self
    )
    seen |= seenLanes[0] | seenLanes[1]
    while end - position >= 8 {
        let word = UInt64(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt64.self))
        let stops = stops(in: word)
        if stops != 0 {
            let offset = stops.trailingZeroBitCount >> 3
            seen |= word & ((1 << UInt64(offset &* 8)) &- 1)
            return position + offset
        }
        seen |= word
        position += 8
    }
    while position < end {
        let byte = position.pointee
        if byte == .quote || byte == .backslash || byte < .space {
            return position
        }
        seen |= UInt64(byte)
        position += 1
    }
    return position
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func encode_scalar(
    _ scalar: UInt32,
    into buffer: UnsafeMutablePointer<UInt8>
) -> Int {
    if scalar <= 0x7F {
        buffer[0] = UInt8(truncatingIfNeeded: scalar)
        return 1
    }
    if scalar <= 0x7FF {
        buffer[0] = UInt8(truncatingIfNeeded: 0xC0 | (scalar >> 6))
        buffer[1] = UInt8(truncatingIfNeeded: 0x80 | (scalar & 0x3F))
        return 2
    }
    if scalar <= 0xFFFF {
        buffer[0] = UInt8(truncatingIfNeeded: 0xE0 | (scalar >> 12))
        buffer[1] = UInt8(truncatingIfNeeded: 0x80 | ((scalar >> 6) & 0x3F))
        buffer[2] = UInt8(truncatingIfNeeded: 0x80 | (scalar & 0x3F))
        return 3
    }
    buffer[0] = UInt8(truncatingIfNeeded: 0xF0 | (scalar >> 18))
    buffer[1] = UInt8(truncatingIfNeeded: 0x80 | ((scalar >> 12) & 0x3F))
    buffer[2] = UInt8(truncatingIfNeeded: 0x80 | ((scalar >> 6) & 0x3F))
    buffer[3] = UInt8(truncatingIfNeeded: 0x80 | (scalar & 0x3F))
    return 4
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func hash_key(
    _ bytes: UnsafePointer<UInt8>,
    _ count: Int
) -> UInt32 {
    var hash = UInt64(truncatingIfNeeded: count) &* .hashSeed
    var position = UnsafeRawPointer(bytes)
    var remaining = count
    while remaining >= 8 {
        hash = (hash ^ position.loadUnaligned(as: UInt64.self)) &* .hashMultiplier
        hash ^= hash >> 29
        position += 8
        remaining -= 8
    }
    if remaining >= 4 {
        let head = UInt64(position.loadUnaligned(as: UInt32.self))
        let tail = UInt64(
            position.loadUnaligned(
                fromByteOffset: remaining - 4,
                as: UInt32.self
            )
        )
        hash = (hash ^ (head | (tail << 32))) &* .hashMultiplier
    } else if remaining > 0 {
        let head = UInt64(position.load(as: UInt8.self))
        let middle = UInt64(
            position.load(
                fromByteOffset: remaining >> 1,
                as: UInt8.self
            )
        )
        let tail = UInt64(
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
    let size = capacity * MemoryLayout<JSON.Parser.KeySlot>.stride
    let memory = UnsafeMutableRawPointer.allocate(byteCount: size, alignment: MemoryLayout<JSON.Parser.KeySlot>.alignment)
    memset(memory, 0, size)
    return memory.assumingMemoryBound(to: JSON.Parser.KeySlot.self)
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(never)
private func wide_number(
    _ start: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>
) throws -> JSON.Number {
    guard let number = JSON.Number(
        token: UnsafeBufferPointer(
            start: start,
            count: end - start
        )
    ) else {
        throw JSON.DeserializationError.invalidNumber
    }
    return number
}
