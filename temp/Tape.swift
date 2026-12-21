// JBird
// Tape.swift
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
@usableFromInline
package enum Tape {

    @inlinable
    package static var null: UInt64 {
        0
    }

    @inlinable
    package static var falseValue: UInt64 {
        1
    }

    @inlinable
    package static var trueValue: UInt64 {
        2
    }

    @inlinable
    package static var int: UInt64 {
        3
    }

    @inlinable
    package static var uint: UInt64 {
        4
    }

    @inlinable
    package static var decimal: UInt64 {
        5
    }

    @inlinable
    package static var wide: UInt64 {
        6
    }

    @inlinable
    package static var string: UInt64 {
        7
    }

    @inlinable
    package static var array: UInt64 {
        8
    }

    @inlinable
    package static var object: UInt64 {
        9
    }

    @inlinable
    package static var kindMask: UInt64 {
        0xF
    }

    @inlinable
    package static var escaped: UInt64 {
        0x10
    }

    @inlinable
    package static var negative: UInt64 {
        0x10
    }

    @inlinable
    package static var multibyte: UInt64 {
        0x20
    }

    @inlinable
    package static var unverified: UInt64 {
        0x40
    }

    @inlinable
    package static func kind(
        _ head: UInt64
    ) -> UInt64 {
        head & kindMask
    }

    @inlinable
    package static func length(
        _ head: UInt64
    ) -> Int {
        Int(truncatingIfNeeded: head &>> 8)
    }

    @inlinable
    package static func exponent(
        _ head: UInt64
    ) -> Int32 {
        Int32(truncatingIfNeeded: head &>> 32)
    }

    @inlinable
    package static func isNumber(
        _ head: UInt64
    ) -> Bool {
        let kind = head & kindMask
        return kind >= int && kind <= wide
    }

    package static func read(
        _ start: UnsafePointer<UInt8>,
        _ count: Int,
        maxDepth: Int,
        options: JSON.DeserializationOptions
    ) throws(JSON.DeserializationError) -> (nodes: UnsafeMutablePointer<UInt64>, count: Int) {
        let reader = TapeReader(
            start,
            count,
            maxDepth,
            options
        )
        return try reader.read()
    }

    @inlinable
    package static func string(
        _ head: UInt64,
        _ payload: UInt64,
        _ source: UnsafePointer<UInt8>
    ) -> String {
        let count = length(head)
        guard count > 0 else {
            return ""
        }
        let bytes = source + Int(truncatingIfNeeded: payload)
        if head & (escaped | multibyte) == 0 {
            return String(
                decoding: UnsafeBufferPointer(
                    start: bytes,
                    count: count
                ),
                as: UTF8.self
            )
        }
        return text(
            bytes,
            count,
            head
        )
    }

    @usableFromInline
    package static func text(
        _ bytes: UnsafePointer<UInt8>,
        _ count: Int,
        _ head: UInt64
    ) -> String {
        if head & escaped == 0 {
            if head & unverified != 0 {
                return repaired(
                    bytes,
                    count
                )
            }
            return validated(
                bytes,
                count,
                isASCII: false
            )
        }
        return withUnsafeTemporaryAllocation(
            of: UInt8.self,
            capacity: count
        ) { buffer in
            let base = buffer.baseAddress.unsafelyUnwrapped
            var isASCII = head & multibyte == 0
            let written = unescape(
                bytes,
                count,
                into: base,
                isASCII: &isASCII
            )
            if head & unverified != 0 {
                return repaired(
                    UnsafePointer(base),
                    written
                )
            }
            return validated(
                UnsafePointer(base),
                written,
                isASCII: isASCII
            )
        }
    }

    private static func repaired(
        _ bytes: UnsafePointer<UInt8>,
        _ count: Int
    ) -> String {
        String(
            decoding: UnsafeBufferPointer(
                start: bytes,
                count: count
            ),
            as: UTF8.self
        )
    }

    @inline(__always)
    private static func validated(
        _ bytes: UnsafePointer<UInt8>,
        _ count: Int,
        isASCII: Bool
    ) -> String {
        let buffer = UnsafeBufferPointer(
            start: bytes,
            count: count
        )
        #if compiler(>=6.4)
            if #available(anyAppleOS 26.0, *) {
                return String(
                    copying: UTF8Span(
                        unchecked: buffer.span,
                        isKnownASCII: isASCII
                    )
                )
            }
        #else
            if #available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *) {
                return String(
                    copying: UTF8Span(
                        unchecked: buffer.span,
                        isKnownASCII: isASCII
                    )
                )
            }
        #endif
        return String(
            decoding: buffer,
            as: UTF8.self
        )
    }

    static func unescape(
        _ bytes: UnsafePointer<UInt8>,
        _ count: Int,
        into buffer: UnsafeMutablePointer<UInt8>,
        isASCII: inout Bool
    ) -> Int {
        let end = bytes + count
        var position = bytes
        var written = 0
        while position < end {
            let byte = position.pointee
            position += 1
            guard byte == .backslash else {
                buffer[written] = byte
                written &+= 1
                continue
            }
            let escape = position.pointee
            position += 1
            switch escape {
            case .lowercaseB:
                buffer[written] = .backspace
                written &+= 1
            case .lowercaseF:
                buffer[written] = .formFeed
                written &+= 1
            case .lowercaseN:
                buffer[written] = .newline
                written &+= 1
            case .lowercaseR:
                buffer[written] = .carriageReturn
                written &+= 1
            case .lowercaseT:
                buffer[written] = .tab
                written &+= 1
            case .lowercaseU:
                var scalar = hex(at: position)
                position += 4
                if scalar >= .highSurrogateStart,
                   scalar <= .highSurrogateEnd {
                    let low = hex(at: position + 2)
                    position += 6
                    scalar = 0x10000 + (((scalar & 0x3FF) << 10) | (low & 0x3FF))
                }
                if scalar > .lastASCII {
                    isASCII = false
                }
                written &+= encode(
                    scalar,
                    into: buffer + written
                )
            default:
                buffer[written] = escape
                written &+= 1
            }
        }
        return written
    }

    package static func number(
        _ head: UInt64,
        _ payload: UInt64,
        _ source: UnsafePointer<UInt8>
    ) -> JSON.Number {
        switch kind(head) {
        case int:
            JSON.Number(.int(Int64(bitPattern: payload)))
        case uint:
            JSON.Number(.uint(payload))
        case decimal:
            JSON.Number(
                .decimal(
                    significand: payload,
                    exponent: exponent(head),
                    isNegative: head & negative != 0
                )
            )
        default:
            JSON.Number(
                token: UnsafeBufferPointer(
                    start: source + Int(truncatingIfNeeded: payload),
                    count: length(head)
                )
            ).unsafelyUnwrapped
        }
    }

    package static func double(
        significand: UInt64,
        exponent: Int32
    ) -> Double {
        decimal_to_double(
            significand,
            Int(exponent)
        )
    }

    package static func json(
        at index: Int,
        _ nodes: UnsafePointer<UInt64>,
        _ source: UnsafePointer<UInt8>
    ) -> JSON {
        let head = nodes[index &<< 1]
        let payload = nodes[(index &<< 1) &+ 1]
        switch kind(head) {
        case null:
            return .null
        case falseValue:
            return .bool(false)
        case trueValue:
            return .bool(true)
        case string:
            return .string(string(head, payload, source))
        case array:
            let count = length(head)
            var array = JSON.Array()
            array.reserveCapacity(count)
            var child = index &+ 1
            for _ in 0..<count {
                array.append(json(at: child, nodes, source))
                child = next(after: child, nodes)
            }
            return .array(array)
        case object:
            let count = length(head)
            var object = JSON.Object(minimumCapacity: count)
            var child = index &+ 1
            for _ in 0..<count {
                let key = string(
                    nodes[child &<< 1],
                    nodes[(child &<< 1) &+ 1],
                    source
                )
                object[key] = json(at: child &+ 1, nodes, source)
                child = next(after: child &+ 1, nodes)
            }
            return .object(object)
        default:
            return .number(number(head, payload, source))
        }
    }

    @inlinable
    package static func next(
        after index: Int,
        _ nodes: UnsafePointer<UInt64>
    ) -> Int {
        let head = nodes[index &<< 1]
        if head & kindMask >= array {
            return Int(truncatingIfNeeded: nodes[(index &<< 1) &+ 1])
        }
        return index &+ 1
    }

    private static func hex(
        at position: UnsafePointer<UInt8>
    ) -> UInt32 {
        var value: UInt32 = 0
        for index in 0..<4 {
            let byte = position[index]
            let digit = switch byte {
            case UInt8.digitZero...UInt8.digitNine:
                UInt32(byte &- .digitZero)
            case UInt8.lowercaseA...UInt8.lowercaseF:
                UInt32(byte &- .lowercaseA) + 10
            default:
                UInt32(byte &- .uppercaseA) + 10
            }
            value = (value << 4) | digit
        }
        return value
    }

    private static func encode(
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

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
private struct TapeReader: ~Copyable {

    init(
        _ start: UnsafePointer<UInt8>,
        _ count: Int,
        _ maxDepth: Int,
        _ options: JSON.DeserializationOptions
    ) {
        self.start = start
        origin = start
        end = start + count
        trimmed = end
        limit = end
        self.maxDepth = maxDepth
        allowByteOrderMark = options.contains(.allowByteOrderMark)
        requireMinified = options.contains(.requireMinified)
        requireUniqueKeys = options.contains(.requireUniqueKeys)
        validateUTF8 = !options.contains(.allowInvalidUTF8)
        nodeCapacity = max(
            count / .estimatedBytesPerNode,
            .minimumNodeCapacity
        )
        nodes = .allocate(capacity: nodeCapacity &<< 1)
    }

    consuming func read() throws(JSON.DeserializationError) -> (nodes: UnsafeMutablePointer<UInt64>, count: Int) {
        do {
            try parse()
        } catch {
            if requireUniqueKeys,
               hasDuplicateKey() {
                throw .duplicateKey
            }
            throw error
        }
        let result = (nodes: nodes, count: nodeCount)
        owned = false
        return result
    }

    private let start: UnsafePointer<UInt8>
    private var origin: UnsafePointer<UInt8>
    private var end: UnsafePointer<UInt8>
    private var trimmed: UnsafePointer<UInt8>
    private let limit: UnsafePointer<UInt8>
    private let maxDepth: Int
    private let allowByteOrderMark: Bool
    private let requireMinified: Bool
    private let requireUniqueKeys: Bool
    private let validateUTF8: Bool
    private var nodes: UnsafeMutablePointer<UInt64>
    private var nodeCount = 0
    private var nodeCapacity: Int
    private var owned = true

    private mutating func parse() throws(JSON.DeserializationError) {
        var cursor = start
        if allowByteOrderMark,
           end - cursor >= 3,
           cursor[0] == 0xEF,
           cursor[1] == 0xBB,
           cursor[2] == 0xBF {
            cursor += 3
        }
        if !requireMinified {
            while cursor < end,
                  is_whitespace(cursor.pointee) {
                cursor += 1
            }
            while cursor < end,
                  is_whitespace((end - 1).pointee) {
                end -= 1
            }
            trimmed = end
        }
        guard cursor < end else {
            throw .unexpectedEndOfInput
        }
        let last = (end - 1).pointee
        if last == .rightBrace || last == .rightBracket {
            try parseDocument(from: cursor)
        } else {
            try parseFragment(from: cursor)
        }
    }

    private mutating func parseFragment(
        from first: UnsafePointer<UInt8>
    ) throws(JSON.DeserializationError) {
        var cursor = first
        let end = end
        switch cursor.pointee {
        case .quote:
            cursor += 1
            try readLongString(
                &cursor,
                end
            )
        case .lowercaseT:
            guard end - cursor >= 4,
                  loadWord(at: cursor) == .literalTrue else {
                throw .invalidLiteral
            }
            cursor += 4
            push(Tape.trueValue, 0)
        case .lowercaseF:
            guard end - cursor >= 5,
                  loadWord(at: cursor + 1) == .literalFalseSuffix else {
                throw .invalidLiteral
            }
            cursor += 5
            push(Tape.falseValue, 0)
        case .lowercaseN:
            guard end - cursor >= 4,
                  loadWord(at: cursor) == .literalNull else {
                throw .invalidLiteral
            }
            cursor += 4
            push(Tape.null, 0)
        case .minus,
             UInt8.digitZero...UInt8.digitNine:
            let count = end - cursor
            let copy = UnsafeMutablePointer<UInt8>.allocate(capacity: count &+ 1)
            defer {
                copy.deallocate()
            }
            copy.update(
                from: cursor,
                count: count
            )
            copy[count] = .rightBracket
            var position = UnsafePointer(copy)
            var elements = 0
            try readNumbers(
                &position,
                position + count,
                position - (cursor - start),
                &elements,
                false
            )
            cursor += position - UnsafePointer(copy)
        case .leftBrace,
             .leftBracket:
            try parseUnterminated(from: cursor)
        default:
            throw .invalidCharacter
        }
        guard cursor == end else {
            throw .invalidJSON
        }
    }

    @inline(never)
    private mutating func parseUnterminated(
        from first: UnsafePointer<UInt8>
    ) throws(JSON.DeserializationError) {
        let count = end - first
        let copy = UnsafeMutablePointer<UInt8>.allocate(capacity: count &+ 1)
        defer {
            copy.deallocate()
        }
        copy.update(
            from: first,
            count: count
        )
        copy[count] = 0
        origin = UnsafePointer(copy) - (first - start)
        end = UnsafePointer(copy) + count
        try parseDocument(from: UnsafePointer(copy))
        throw .invalidJSON
    }

    private mutating func parseDocument(
        from first: UnsafePointer<UInt8>
    ) throws(JSON.DeserializationError) {
        var cursor = first
        let end = end
        let origin = origin
        var container = -1
        var count = 0
        var isObject = false
        var depth = 0

        document: while true {
            let byte = cursor.pointee
            if byte == .quote {
                cursor += 1
                try readString(
                    &cursor,
                    end
                )
            } else if byte &- .digitZero <= 9 || byte == .minus {
                try readNumbers(
                    &cursor,
                    end,
                    origin,
                    &count,
                    !isObject
                )
            } else if byte == .leftBrace || byte == .leftBracket {
                cursor += 1
                skipWhitespace(
                    &cursor,
                    end
                )
                let opensObject = byte == .leftBrace
                let kind = opensObject ? Tape.object : Tape.array
                if cursor.pointee == byte &+ 2 {
                    cursor += 1
                    push(
                        kind,
                        UInt64(truncatingIfNeeded: nodeCount &+ 1)
                    )
                    guard cursor < end || container < 0 else {
                        throw .unexpectedEndOfInput
                    }
                } else {
                    depth &+= 1
                    if maxDepth > 0,
                       depth >= maxDepth {
                        try exceedDepth(
                            at: cursor,
                            end,
                            opensObject
                        )
                    }
                    if container >= 0 {
                        nodes[container &<< 1] = (isObject ? Tape.object : Tape.array) | (UInt64(truncatingIfNeeded: count) &<< 8)
                    }
                    let index = nodeCount
                    push(
                        kind,
                        UInt64(bitPattern: Int64(container))
                    )
                    container = index
                    count = 0
                    isObject = opensObject
                    if opensObject {
                        try readKey(
                            &cursor,
                            end
                        )
                    }
                    continue document
                }
            } else if byte == .lowercaseT {
                guard end - cursor >= 4,
                      loadWord(at: cursor) == .literalTrue else {
                    throw .invalidLiteral
                }
                cursor += 4
                push(Tape.trueValue, 0)
            } else if byte == .lowercaseF {
                guard end - cursor >= 5,
                      loadWord(at: cursor + 1) == .literalFalseSuffix else {
                    throw .invalidLiteral
                }
                cursor += 5
                push(Tape.falseValue, 0)
            } else if byte == .lowercaseN {
                guard end - cursor >= 4,
                      loadWord(at: cursor) == .literalNull else {
                    throw .invalidLiteral
                }
                cursor += 4
                push(Tape.null, 0)
            } else {
                throw cursor < end ? .invalidCharacter : .unexpectedEndOfInput
            }

            while container >= 0 {
                count &+= 1
                skipWhitespace(
                    &cursor,
                    end
                )
                let separator = cursor.pointee
                cursor += 1
                if separator == .comma {
                    if isObject {
                        try readKey(
                            &cursor,
                            end
                        )
                    } else {
                        skipWhitespace(
                            &cursor,
                            end
                        )
                    }
                    continue document
                }
                guard separator == (isObject ? UInt8.rightBrace : UInt8.rightBracket) else {
                    guard cursor <= end else {
                        throw .unexpectedEndOfInput
                    }
                    throw isObject ? .expectedCommaOrBrace : .expectedCommaOrBracket
                }
                let slot = nodes + (container &<< 1)
                let parent = Int(Int64(bitPattern: slot[1]))
                slot[0] = (isObject ? Tape.object : Tape.array) | (UInt64(truncatingIfNeeded: count) &<< 8)
                slot[1] = UInt64(truncatingIfNeeded: nodeCount)
                container = parent
                depth &-= 1
                guard parent >= 0 else {
                    break
                }
                guard cursor < end else {
                    throw .unexpectedEndOfInput
                }
                let head = nodes[parent &<< 1]
                isObject = head & Tape.kindMask == Tape.object
                count = Tape.length(head)
            }
            break
        }

        guard cursor == end else {
            throw .invalidJSON
        }
    }

    @inline(never)
    private mutating func exceedDepth(
        at position: UnsafePointer<UInt8>,
        _ end: UnsafePointer<UInt8>,
        _ opensObject: Bool
    ) throws(JSON.DeserializationError) -> Never {
        var cursor = position
        if opensObject {
            try readKey(
                &cursor,
                end
            )
        }
        throw cursor < end ? .depthLimitExceeded : .unexpectedEndOfInput
    }

    @inline(never)
    private func truncated(
        _ error: JSON.DeserializationError
    ) -> JSON.DeserializationError {
        var position = trimmed
        while position < limit {
            if error != .invalidString || position.pointee != .space {
                return error
            }
            position += 1
        }
        return .unexpectedEndOfInput
    }

    @inline(never)
    private func hasDuplicateKey() -> Bool {
        for index in 0..<nodeCount {
            let head = nodes[index &<< 1]
            let payload = nodes[(index &<< 1) &+ 1]
            let count = Tape.length(head)
            guard Tape.kind(head) == Tape.object,
                  payload != .max,
                  payload > UInt64(truncatingIfNeeded: index),
                  count > 1 else {
                continue
            }
            var keys = Set<[UInt8]>()
            var child = index &+ 1
            for _ in 0..<count {
                guard keys.insert(key(at: child)).inserted else {
                    return true
                }
                child = Tape.next(
                    after: child &+ 1,
                    nodes
                )
            }
        }
        return false
    }

    private func key(
        at index: Int
    ) -> [UInt8] {
        let head = nodes[index &<< 1]
        let count = Tape.length(head)
        let bytes = start + Int(truncatingIfNeeded: nodes[(index &<< 1) &+ 1])
        guard head & Tape.escaped != 0 else {
            return [UInt8](
                UnsafeBufferPointer(
                    start: bytes,
                    count: count
                )
            )
        }
        return [UInt8](unsafeUninitializedCapacity: count) { buffer, initialized in
            var isASCII = true
            initialized = Tape.unescape(
                bytes,
                count,
                into: buffer.baseAddress.unsafelyUnwrapped,
                isASCII: &isASCII
            )
        }
    }

    @inline(__always)
    private mutating func push(
        _ head: UInt64,
        _ payload: UInt64
    ) {
        if nodeCount == nodeCapacity {
            grow()
        }
        let slot = nodes + (nodeCount &<< 1)
        slot[0] = head
        slot[1] = payload
        nodeCount &+= 1
    }

    @inline(never)
    private mutating func grow() {
        let capacity = nodeCapacity &* 2
        let grown = UnsafeMutablePointer<UInt64>.allocate(capacity: capacity &<< 1)
        grown.moveInitialize(
            from: nodes,
            count: nodeCount &<< 1
        )
        nodes.deallocate()
        nodes = grown
        nodeCapacity = capacity
    }

    @inline(__always)
    private func skipWhitespace(
        _ cursor: inout UnsafePointer<UInt8>,
        _ end: UnsafePointer<UInt8>
    ) {
        while true {
            let byte = cursor.pointee
            if byte > .space || requireMinified {
                return
            }
            if byte == .space {
                cursor += 1
                if cursor.pointee > .space {
                    return
                }
                while end - cursor >= 8 {
                    let difference = loadLong(at: cursor) ^ .spaces
                    if difference != 0 {
                        cursor += difference.trailingZeroBitCount &>> 3
                        break
                    }
                    cursor += 8
                }
                continue
            }
            guard is_whitespace(byte) else {
                return
            }
            cursor += 1
        }
    }

    @inline(__always)
    private func loadWord(
        at position: UnsafePointer<UInt8>
    ) -> UInt32 {
        UInt32(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt32.self))
    }

    @inline(__always)
    private func loadLong(
        at position: UnsafePointer<UInt8>
    ) -> UInt64 {
        UInt64(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt64.self))
    }

    @inline(__always)
    private mutating func readString(
        _ cursor: inout UnsafePointer<UInt8>,
        _ end: UnsafePointer<UInt8>
    ) throws(JSON.DeserializationError) {
        let content = cursor
        if end - content >= 16 {
            let chunk = UnsafeRawPointer(content).loadUnaligned(as: SIMD16<UInt8>.self)
            let stops = unsafeBitCast(
                (chunk .== SIMD16<UInt8>(repeating: .quote)) .| (chunk .== SIMD16<UInt8>(repeating: .backslash)) .| (chunk .< SIMD16<UInt8>(repeating: .space)),
                to: SIMD2<UInt64>.self
            )
            let bytes = unsafeBitCast(
                chunk,
                to: SIMD2<UInt64>.self
            )
            let low = UInt64(littleEndian: stops[0])
            let high = UInt64(littleEndian: stops[1])
            var count = 16
            var seen: UInt64 = 0
            if low != 0 {
                let bit = low.trailingZeroBitCount
                count = bit &>> 3
                seen = UInt64(littleEndian: bytes[0]) & ((1 &<< UInt64(truncatingIfNeeded: bit)) &- 1)
            } else if high != 0 {
                let bit = high.trailingZeroBitCount
                count = 8 &+ (bit &>> 3)
                seen = UInt64(littleEndian: bytes[0]) | (UInt64(littleEndian: bytes[1]) & ((1 &<< UInt64(truncatingIfNeeded: bit)) &- 1))
            }
            if count < 16,
               content[count] == .quote,
               seen & .highBits == 0 {
                cursor = content + (count &+ 1)
                return push(
                    Tape.string | (UInt64(truncatingIfNeeded: count) &<< 8),
                    UInt64(truncatingIfNeeded: content - origin)
                )
            }
        }
        try readLongString(
            &cursor,
            end
        )
    }

    @inline(never)
    private mutating func readLongString(
        _ cursor: inout UnsafePointer<UInt8>,
        _ end: UnsafePointer<UInt8>
    ) throws(JSON.DeserializationError) {
        let content = cursor
        var seen: UInt64 = 0
        var stop = scanPlain(
            content,
            end,
            &seen
        )
        guard stop < end else {
            throw truncated(.invalidString)
        }
        var head = Tape.string
        if stop.pointee != .quote {
            stop = try skipEscapes(
                from: stop,
                end,
                seen: &seen
            )
            head |= Tape.escaped
        }
        cursor = stop + 1
        let count = stop - content
        if seen & .highBits != 0 {
            if validateUTF8 {
                guard is_valid_utf8(content, count) else {
                    throw .invalidUnicode
                }
                head |= Tape.multibyte
            } else {
                head |= Tape.multibyte | Tape.unverified
            }
        }
        push(
            head | (UInt64(truncatingIfNeeded: count) &<< 8),
            UInt64(truncatingIfNeeded: content - origin)
        )
    }

    @inline(__always)
    private mutating func readKey(
        _ cursor: inout UnsafePointer<UInt8>,
        _ end: UnsafePointer<UInt8>
    ) throws(JSON.DeserializationError) {
        skipWhitespace(
            &cursor,
            end
        )
        guard cursor.pointee == .quote else {
            throw .missingObjectKey
        }
        cursor += 1
        try readString(
            &cursor,
            end
        )
        skipWhitespace(
            &cursor,
            end
        )
        guard cursor.pointee == .colon else {
            throw .expectedColon
        }
        cursor += 1
        skipWhitespace(
            &cursor,
            end
        )
    }

    @inline(__always)
    private func scanPlain(
        _ from: UnsafePointer<UInt8>,
        _ end: UnsafePointer<UInt8>,
        _ seen: inout UInt64
    ) -> UnsafePointer<UInt8> {
        var position = from
        var accumulated = SIMD16<UInt8>(repeating: 0)
        let quote = SIMD16<UInt8>(repeating: .quote)
        let backslash = SIMD16<UInt8>(repeating: .backslash)
        let space = SIMD16<UInt8>(repeating: .space)
        while end - position >= 16 {
            let chunk = UnsafeRawPointer(position).loadUnaligned(as: SIMD16<UInt8>.self)
            let stops = unsafeBitCast(
                (chunk .== quote) .| (chunk .== backslash) .| (chunk .< space),
                to: SIMD2<UInt64>.self
            )
            let low = UInt64(littleEndian: stops[0])
            let high = UInt64(littleEndian: stops[1])
            if low | high != 0 {
                let bytes = unsafeBitCast(
                    chunk,
                    to: SIMD2<UInt64>.self
                )
                if low != 0 {
                    let bit = low.trailingZeroBitCount
                    seen |= UInt64(littleEndian: bytes[0]) & ((1 &<< UInt64(truncatingIfNeeded: bit)) &- 1)
                    position += bit &>> 3
                } else {
                    let bit = high.trailingZeroBitCount
                    seen |= UInt64(littleEndian: bytes[0]) | (UInt64(littleEndian: bytes[1]) & ((1 &<< UInt64(truncatingIfNeeded: bit)) &- 1))
                    position += 8 &+ (bit &>> 3)
                }
                let lanes = unsafeBitCast(
                    accumulated,
                    to: SIMD2<UInt64>.self
                )
                seen |= lanes[0] | lanes[1]
                return position
            }
            accumulated |= chunk
            position += 16
        }
        let lanes = unsafeBitCast(
            accumulated,
            to: SIMD2<UInt64>.self
        )
        seen |= lanes[0] | lanes[1]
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

    @inline(never)
    private func skipEscapes(
        from firstStop: UnsafePointer<UInt8>,
        _ end: UnsafePointer<UInt8>,
        seen: inout UInt64
    ) throws(JSON.DeserializationError) -> UnsafePointer<UInt8> {
        var position = firstStop
        while true {
            guard position < end else {
                throw truncated(.invalidString)
            }
            let byte = position.pointee
            if byte == .quote {
                return position
            }
            guard byte == .backslash else {
                throw .invalidString
            }
            position += 1
            guard position < end else {
                throw truncated(.invalidEscape)
            }
            let escape = position.pointee
            position += 1
            switch escape {
            case .quote,
                 .backslash,
                 .slash,
                 .lowercaseB,
                 .lowercaseF,
                 .lowercaseN,
                 .lowercaseR,
                 .lowercaseT:
                break
            case .lowercaseU:
                let first = try readHex(
                    at: &position,
                    end
                )
                if first >= .highSurrogateStart,
                   first <= .highSurrogateEnd {
                    guard end - position >= 2,
                          position[0] == .backslash,
                          position[1] == .lowercaseU else {
                        throw .invalidUnicode
                    }
                    position += 2
                    let second = try readHex(
                        at: &position,
                        end
                    )
                    guard second >= .lowSurrogateStart,
                          second <= .lowSurrogateEnd else {
                        throw .invalidUnicode
                    }
                } else if first >= .lowSurrogateStart,
                          first <= .lowSurrogateEnd {
                    throw .invalidUnicode
                }
            default:
                throw .invalidEscape
            }
            position = scanPlain(
                position,
                end,
                &seen
            )
        }
    }

    @inline(__always)
    private func readHex(
        at position: inout UnsafePointer<UInt8>,
        _ end: UnsafePointer<UInt8>
    ) throws(JSON.DeserializationError) -> UInt32 {
        var value: UInt32 = 0
        for _ in 0..<4 {
            guard position < end else {
                throw truncated(.invalidUnicode)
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
                throw .invalidUnicode
            }
            value = (value << 4) | digit
        }
        return value
    }

    @inline(never)
    private mutating func readNumbers(
        _ cursor: inout UnsafePointer<UInt8>,
        _ end: UnsafePointer<UInt8>,
        _ origin: UnsafePointer<UInt8>,
        _ count: inout Int,
        _ repeats: Bool
    ) throws(JSON.DeserializationError) {
        var position = cursor
        var slot = nodes + (nodeCount &<< 1)
        var limit = nodes + (nodeCapacity &<< 1)
        var elements = count

        while true {
            let token = position
            let isNegative = position.pointee == .minus
            if isNegative {
                position += 1
            }
            var digit = position.pointee &- .digitZero
            guard digit <= 9 else {
                throw .invalidNumber
            }

            var mantissa = UInt64(digit)
            var digitCount = 0
            var exponent = 0
            var isExact = true
            var isInteger = true

            let digits = position
            position += 1
            digit = position.pointee &- .digitZero
            if mantissa == 0 {
                guard digit > 9 else {
                    throw .invalidNumber
                }
            } else {
                var remaining = Int.unrolledDigits
                while digit <= 9,
                      remaining > 0 {
                    mantissa = mantissa &* 10 &+ UInt64(digit)
                    position += 1
                    digit = position.pointee &- .digitZero
                    remaining &-= 1
                }
                if digit <= 9 {
                    readDigits(
                        &position,
                        end,
                        &mantissa
                    )
                }
                digitCount = position - digits
            }

            if position.pointee == .decimalPoint {
                isInteger = false
                position += 1
                let fraction = position
                readDigits(
                    &position,
                    end,
                    &mantissa
                )
                guard position > fraction else {
                    throw .invalidNumber
                }
                exponent = fraction - position
                digitCount += position - fraction
            }

            if position.pointee | .lowercaseBit == .lowercaseE {
                isInteger = false
                position += 1
                var exponentIsNegative = false
                if position.pointee == .plus || position.pointee == .minus {
                    exponentIsNegative = position.pointee == .minus
                    position += 1
                }
                var digit = position.pointee &- .digitZero
                guard digit <= 9 else {
                    throw .invalidNumber
                }
                var explicitExponent = 0
                repeat {
                    if explicitExponent < .exponentLimit {
                        explicitExponent = explicitExponent * 10 + Int(digit)
                    } else {
                        isExact = false
                    }
                    position += 1
                    digit = position.pointee &- .digitZero
                } while digit <= 9
                exponent += exponentIsNegative ? -explicitExponent : explicitExponent
            }

            var head = Tape.wide
            var payload = mantissa
            if isExact,
               digitCount <= .exactDigitLimit {
                if !isInteger {
                    if let exponent = Int32(exactly: exponent) {
                        head = Tape.decimal | (isNegative ? Tape.negative : 0) | (UInt64(UInt32(bitPattern: exponent)) &<< 32)
                    }
                } else if !isNegative {
                    head = mantissa <= Int64.max.magnitude ? Tape.int : Tape.uint
                } else if mantissa != 0,
                          mantissa <= Int64.min.magnitude {
                    head = Tape.int
                    payload = 0 &- mantissa
                }
            }
            if head == Tape.wide {
                guard isNumber(
                    token,
                    position
                ) else {
                    throw .invalidNumber
                }
                head = Tape.wide | (UInt64(truncatingIfNeeded: position - token) &<< 8)
                payload = UInt64(truncatingIfNeeded: token - origin)
            }

            if slot == limit {
                nodeCount = (slot - nodes) &>> 1
                grow()
                slot = nodes + (nodeCount &<< 1)
                limit = nodes + (nodeCapacity &<< 1)
            }
            slot[0] = head
            slot[1] = payload
            slot += 2

            guard repeats else {
                break
            }
            var next = position
            skipWhitespace(
                &next,
                end
            )
            guard next.pointee == .comma else {
                break
            }
            next += 1
            skipWhitespace(
                &next,
                end
            )
            let byte = next.pointee
            guard byte &- .digitZero <= 9 || byte == .minus else {
                break
            }
            position = next
            elements &+= 1
        }

        count = elements
        nodeCount = (slot - nodes) &>> 1
        cursor = position
    }

    @inline(__always)
    private func readDigits(
        _ position: inout UnsafePointer<UInt8>,
        _ end: UnsafePointer<UInt8>,
        _ mantissa: inout UInt64
    ) {
        while end - position >= 8 {
            let word = loadLong(at: position)
            let stops = ((word &+ 0x4646_4646_4646_4646) | (word &- .zeros)) & .highBits
            if stops != 0 {
                if stops & 0x8080_8080 == 0 {
                    var value = UInt32(truncatingIfNeeded: word) &- 0x3030_3030
                    value = (value &* 10) &+ (value &>> 8)
                    mantissa = mantissa &* 10000 &+ UInt64(((value & 0xFF) &* 100) &+ ((value &>> 16) & 0xFF))
                    position += 4
                }
                break
            }
            mantissa = mantissa &* 100_000_000 &+ eightDigits(word)
            position += 8
        }
        var digit = position.pointee &- .digitZero
        while digit <= 9 {
            mantissa = mantissa &* 10 &+ UInt64(digit)
            position += 1
            digit = position.pointee &- .digitZero
        }
    }

    @inline(__always)
    private func eightDigits(
        _ word: UInt64
    ) -> UInt64 {
        var value = word &- .zeros
        value = (value &* 10) &+ (value &>> 8)
        return (((value & 0x0000_00FF_0000_00FF) &* 0x000F_4240_0000_0064) &+ (((value &>> 16) & 0x0000_00FF_0000_00FF) &* 0x0000_2710_0000_0001)) &>> 32
    }

    @inline(never)
    private func isNumber(
        _ token: UnsafePointer<UInt8>,
        _ tokenEnd: UnsafePointer<UInt8>
    ) -> Bool {
        JSON.Number.lexeme(
            of: UnsafeBufferPointer(
                start: token,
                count: tokenEnd - token
            )
        ) != nil
    }

    deinit {
        if owned {
            nodes.deallocate()
        }
    }

}

extension Int {

    fileprivate static let exponentLimit = 100_000_000
    fileprivate static let exactDigitLimit = 19
    fileprivate static let unrolledDigits = 3
    fileprivate static let estimatedBytesPerNode = 4
    fileprivate static let minimumNodeCapacity = 16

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

}

extension UInt32 {

    fileprivate static let literalTrue: UInt32 = 0x6575_7274
    fileprivate static let literalFalseSuffix: UInt32 = 0x6573_6C61
    fileprivate static let literalNull: UInt32 = 0x6C6C_756E
    fileprivate static let highSurrogateStart: UInt32 = 0xD800
    fileprivate static let highSurrogateEnd: UInt32 = 0xDBFF
    fileprivate static let lowSurrogateStart: UInt32 = 0xDC00
    fileprivate static let lowSurrogateEnd: UInt32 = 0xDFFF
    fileprivate static let lastASCII: UInt32 = 0x7F

}

extension UInt64 {

    fileprivate static let spaces: UInt64 = 0x2020_2020_2020_2020
    fileprivate static let zeros: UInt64 = 0x3030_3030_3030_3030
    fileprivate static let highBits: UInt64 = 0x8080_8080_8080_8080
    fileprivate static let whitespaceMask: UInt64 = 0x1_0000_2600

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func is_whitespace(
    _ byte: UInt8
) -> Bool {
    byte <= .space && (UInt64.whitespaceMask >> UInt64(byte)) & 1 != 0
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(never)
private func is_valid_utf8(
    _ bytes: UnsafePointer<UInt8>,
    _ count: Int
) -> Bool {
    let end = bytes + count
    var position = bytes
    while position < end {
        if end - position >= 8 {
            let word = UnsafeRawPointer(position).loadUnaligned(as: UInt64.self)
            if word & .highBits == 0 {
                position += 8
                continue
            }
        }
        let first = position.pointee
        if first < 0x80 {
            position += 1
            continue
        }
        let remaining = end - position
        if first >= 0xC2,
           first <= 0xDF {
            guard remaining >= 2,
                  position[1] & 0xC0 == 0x80 else {
                return false
            }
            position += 2
        } else if first & 0xF0 == 0xE0 {
            var isPlain = false
            while end - position >= 4 {
                let word = UInt32(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt32.self))
                guard word & 0x00C0_C0F0 == 0x0080_80E0 else {
                    break
                }
                let bits = word & 0x0000_200F
                guard bits != 0,
                      bits != 0x0000_200D else {
                    return false
                }
                position += 3
                isPlain = true
            }
            if isPlain {
                continue
            }
            guard remaining >= 3,
                  position[2] & 0xC0 == 0x80 else {
                return false
            }
            let second = position[1]
            let lower: UInt8 = first == 0xE0 ? 0xA0 : 0x80
            let upper: UInt8 = first == 0xED ? 0x9F : 0xBF
            guard second >= lower,
                  second <= upper else {
                return false
            }
            position += 3
        } else if first >= 0xF0,
                  first <= 0xF4 {
            guard remaining >= 4,
                  position[2] & 0xC0 == 0x80,
                  position[3] & 0xC0 == 0x80 else {
                return false
            }
            let second = position[1]
            let lower: UInt8 = first == 0xF0 ? 0x90 : 0x80
            let upper: UInt8 = first == 0xF4 ? 0x8F : 0xBF
            guard second >= lower,
                  second <= upper else {
                return false
            }
            position += 4
        } else {
            return false
        }
    }
    return true
}
