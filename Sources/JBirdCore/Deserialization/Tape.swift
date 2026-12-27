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
extension JSON {

    @usableFromInline
    package struct Tape: ~Copyable {

        package static func read(
            _ start: UnsafePointer<UInt8>,
            _ count: Int,
            _ options: DeserializationOptions,
            _ maxDepth: Int
        ) throws -> Tape {
            var reader = Reader(
                start,
                count,
                options,
                maxDepth
            )
            do {
                try reader.read()
            } catch {
                let earlier = reader.earlierFailure()
                reader.release()
                throw earlier ?? error
            }
            return Tape(
                nodes: reader.nodes,
                count: reader.count,
                hasUnverifiedText: reader.hasUnverifiedText,
                scratch: reader.scratch,
                numbers: reader.numbers
            )
        }

        @usableFromInline
        package struct Node {

            @usableFromInline
            init(
                head: UInt64,
                payload: UInt64
            ) {
                self.head = head
                self.payload = payload
            }

            @usableFromInline
            var head: UInt64

            @usableFromInline
            var payload: UInt64

        }

        package let nodes: UnsafeMutablePointer<Node>

        package let count: Int

        package let hasUnverifiedText: Bool

        package borrowing func verifyText() throws {
            guard hasUnverifiedText else {
                return
            }
            for index in 0..<count {
                let node = nodes[index]
                if node.isUnverifiedText,
                   !is_utf8(node.bytes, node.length) {
                    throw DeserializationError.invalidUnicode
                }
            }
        }

        package borrowing func moveText(
            from start: UnsafePointer<UInt8>,
            _ count: Int,
            to copy: UnsafePointer<UInt8>
        ) {
            let first = UInt64(UInt(bitPattern: start))
            let moved = UInt64(UInt(bitPattern: copy))
            for index in 0..<self.count where nodes[index].kind == Node.string {
                let offset = nodes[index].payload &- first
                if offset < UInt64(count) {
                    nodes[index].payload = moved &+ offset
                }
            }
        }

        @inline(__always)
        package borrowing func string(
            _ node: Node
        ) -> String {
            make_text(node)
        }

        @inline(__always)
        package borrowing func checkedString(
            at index: Int
        ) -> String {
            let node = nodes[index]
            let string = make_text(node)
            if node.isUnverifiedText {
                check(
                    string,
                    at: index
                )
            }
            return string
        }

        @inline(never)
        private borrowing func check(
            _ string: String,
            at index: Int
        ) {
            let node = nodes[index]
            if has_bytes(
                string,
                node.bytes,
                node.length
            ) {
                nodes[index].head |= Node.checked
            }
        }

        package borrowing func json(
            at index: Int
        ) throws -> JSON {
            let builder = TreeBuilder(
                nodes,
                numbers,
                [.fragmentsAllowed, .allowByteOrderMark]
            )
            return try builder.build(from: index)
        }

        borrowing func json(
            _ options: DeserializationOptions
        ) throws -> JSON {
            let builder = TreeBuilder(
                nodes,
                numbers,
                options
            )
            return try builder.build(from: 0)
        }

        @inline(__always)
        package borrowing func number(
            _ node: Node
        ) -> Number {
            switch node.kind {
            case Node.int:
                Number(.int(Int64(bitPattern: node.payload)))
            case Node.uint:
                Number(.uint(node.payload))
            case Node.decimal:
                Number(.decimal(significand: node.payload, exponent: node.exponent, isNegative: node.isNegative))
            default:
                numbers[Int(truncatingIfNeeded: node.payload)]
            }
        }

        private init(
            nodes: UnsafeMutablePointer<Node>,
            count: Int,
            hasUnverifiedText: Bool,
            scratch: UnsafeMutablePointer<UInt8>?,
            numbers: ContiguousArray<Number>
        ) {
            self.nodes = nodes
            self.count = count
            self.hasUnverifiedText = hasUnverifiedText
            self.scratch = scratch
            self.numbers = numbers
        }

        private let scratch: UnsafeMutablePointer<UInt8>?

        private let numbers: ContiguousArray<Number>

        deinit {
            nodes.deallocate()
            scratch?.deallocate()
        }

    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON.Tape.Node {

    @inlinable
    package static var null: UInt64 {
        0
    }

    @inlinable
    package static var `false`: UInt64 {
        1
    }

    @inlinable
    package static var `true`: UInt64 {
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
    package static var flag: UInt64 {
        0x10
    }

    @inlinable
    package static var checked: UInt64 {
        0x20
    }

    @inlinable
    package var kind: UInt64 {
        head & 0xF
    }

    @inlinable
    package var isNumber: Bool {
        let kind = kind
        return kind >= Self.int && kind <= Self.wide
    }

    @inlinable
    package var isContainer: Bool {
        kind >= Self.array
    }

    @inlinable
    package var length: Int {
        Int(truncatingIfNeeded: head >> 8)
    }

    @inlinable
    package var end: Int {
        Int(truncatingIfNeeded: payload)
    }

    @inlinable
    package var bytes: UnsafePointer<UInt8> {
        UnsafePointer<UInt8>(bitPattern: UInt(truncatingIfNeeded: payload)).unsafelyUnwrapped
    }

    @inlinable
    package var isWideText: Bool {
        head & 0x1F == Self.string | Self.flag
    }

    @inlinable
    package var isUnverifiedText: Bool {
        head & 0x3F == Self.string | Self.flag
    }

    @inlinable
    package var integer: Int64 {
        Int64(bitPattern: payload)
    }

    @inlinable
    package var magnitude: UInt64 {
        payload
    }

    @inlinable
    package var exponent: Int32 {
        Int32(truncatingIfNeeded: head >> 32)
    }

    @inlinable
    package var isNegative: Bool {
        head & Self.flag != 0
    }

    package var double: Double? {
        switch kind {
        case Self.int:
            return Double(Int64(bitPattern: payload))
        case Self.uint:
            return Double(payload)
        case Self.decimal:
            let magnitude = decimal_to_double(
                payload,
                Int(exponent)
            )
            guard magnitude.isFinite,
                  magnitude != 0 || payload == 0 else {
                return nil
            }
            return isNegative ? -magnitude : magnitude
        default:
            return nil
        }
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON.Tape {

    fileprivate struct Reader {

        init(
            _ start: UnsafePointer<UInt8>,
            _ count: Int,
            _ options: JSON.DeserializationOptions,
            _ maxDepth: Int
        ) {
            self.start = start
            end = start + count
            self.maxDepth = maxDepth
            allowByteOrderMark = options.contains(.allowByteOrderMark)
            requireMinified = options.contains(.requireMinified)
            requireUniqueKeys = options.contains(.requireUniqueKeys)
            validateUTF8 = !options.contains(.allowInvalidUTF8)
            capacity = count / .bytesPerNode + .minimumNodes
            nodes = .allocate(capacity: capacity)
        }

        private(set) var nodes: UnsafeMutablePointer<Node>
        private(set) var count = 0
        private(set) var scratch: UnsafeMutablePointer<UInt8>?
        private(set) var numbers = ContiguousArray<JSON.Number>()

        var hasUnverifiedText: Bool {
            validateUTF8 && seen & .highBits != 0
        }

        mutating func read() throws {
            let end = end
            let maxDepth = maxDepth
            let minified = requireMinified
            var cursor = start
            var nodes = nodes
            var count = 0
            var capacity = capacity
            var seen: UInt64 = 0
            defer {
                self.nodes = nodes
                self.count = count
                self.seen = seen
            }

            if allowByteOrderMark,
               end - cursor >= 3,
               cursor[0] == UInt8.byteOrderMark.0,
               cursor[1] == UInt8.byteOrderMark.1,
               cursor[2] == UInt8.byteOrderMark.2 {
                cursor += 3
            }
            cursor = skip_whitespace(
                cursor,
                end,
                minified
            )

            var container = -1
            var length = 0
            var isObject = false
            var depth = 0

            document: while true {
                if capacity &- count < 2 {
                    nodes = grow_nodes(
                        nodes,
                        count,
                        capacity
                    )
                    capacity *= 2
                }

                if isObject {
                    cursor = skip_whitespace(
                        cursor,
                        end,
                        minified
                    )
                    guard cursor < end,
                          cursor.pointee == .quote else {
                        throw JSON.DeserializationError.missingObjectKey
                    }
                    let key = try readString(
                        cursor + 1,
                        end
                    )
                    nodes[count] = key.node
                    count &+= 1
                    seen |= key.bits
                    cursor = skip_whitespace(
                        key.next,
                        end,
                        minified
                    )
                    guard cursor < end,
                          cursor.pointee == .colon else {
                        throw JSON.DeserializationError.expectedColon
                    }
                    cursor = skip_whitespace(
                        cursor + 1,
                        end,
                        minified
                    )
                }

                guard cursor < end else {
                    throw JSON.DeserializationError.unexpectedEndOfInput
                }
                if maxDepth > 0,
                   depth >= maxDepth {
                    throw JSON.DeserializationError.depthLimitExceeded
                }

                let byte = cursor.pointee
                switch byte {
                case .quote:
                    let string = try readString(
                        cursor + 1,
                        end
                    )
                    nodes[count] = string.node
                    count &+= 1
                    seen |= string.bits
                    cursor = string.next
                case .leftBrace,
                     .leftBracket:
                    let kind = byte == .leftBrace ? Node.object : Node.array
                    cursor = skip_whitespace(
                        cursor + 1,
                        end,
                        minified
                    )
                    if cursor < end,
                       cursor.pointee == byte &+ 2 {
                        cursor += 1
                        nodes[count] = Node(
                            head: kind,
                            payload: UInt64(truncatingIfNeeded: count &+ 1)
                        )
                        count &+= 1
                    } else {
                        if container >= 0 {
                            nodes[container].head = (nodes[container].head & 0x1F) | (UInt64(truncatingIfNeeded: length) << 8)
                        }
                        nodes[count] = Node(
                            head: kind | Node.flag,
                            payload: UInt64(bitPattern: Int64(container))
                        )
                        container = count
                        count &+= 1
                        length = 0
                        depth &+= 1
                        isObject = byte == .leftBrace
                        continue document
                    }
                case .lowercaseT:
                    guard end - cursor >= 4,
                          load_word(cursor) == .literalTrue else {
                        throw JSON.DeserializationError.invalidLiteral
                    }
                    cursor += 4
                    nodes[count] = Node(
                        head: Node.true,
                        payload: 0
                    )
                    count &+= 1
                case .lowercaseF:
                    guard end - cursor >= 5,
                          load_word(cursor + 1) == .literalFalseSuffix else {
                        throw JSON.DeserializationError.invalidLiteral
                    }
                    cursor += 5
                    nodes[count] = Node(
                        head: Node.false,
                        payload: 0
                    )
                    count &+= 1
                case .lowercaseN:
                    guard end - cursor >= 4,
                          load_word(cursor) == .literalNull else {
                        throw JSON.DeserializationError.invalidLiteral
                    }
                    cursor += 4
                    nodes[count] = Node(
                        head: Node.null,
                        payload: 0
                    )
                    count &+= 1
                case .minus,
                     UInt8.digitZero...UInt8.digitNine:
                    while true {
                        let number = scan_number(
                            cursor,
                            end
                        )
                        var payload = number.payload
                        if number.head & 0xF >= Node.wide {
                            guard number.head == Node.wide else {
                                throw JSON.DeserializationError.invalidNumber
                            }
                            payload = try readWideNumber(
                                cursor,
                                number.next
                            )
                        }
                        nodes[count] = Node(
                            head: number.head,
                            payload: payload
                        )
                        count &+= 1
                        cursor = number.next

                        guard !isObject,
                              depth > 0,
                              end - cursor >= 3,
                              cursor.pointee == .comma else {
                            break
                        }
                        var following = cursor + 1
                        if following.pointee == .space,
                           !minified {
                            following += 1
                        }
                        guard following.pointee &- .digitZero <= 9 || following.pointee == .minus else {
                            break
                        }
                        cursor = following
                        length &+= 1
                        if capacity &- count < 2 {
                            nodes = grow_nodes(
                                nodes,
                                count,
                                capacity
                            )
                            capacity *= 2
                        }
                    }
                default:
                    throw JSON.DeserializationError.invalidCharacter
                }

                length &+= 1
                while depth > 0 {
                    cursor = skip_whitespace(
                        cursor,
                        end,
                        minified
                    )
                    guard cursor < end else {
                        throw JSON.DeserializationError.unexpectedEndOfInput
                    }
                    let separator = cursor.pointee
                    cursor += 1
                    if isObject {
                        if separator == .comma {
                            continue document
                        }
                        guard separator == .rightBrace else {
                            throw JSON.DeserializationError.expectedCommaOrBrace
                        }
                    } else {
                        if separator == .comma {
                            cursor = skip_whitespace(
                                cursor,
                                end,
                                minified
                            )
                            continue document
                        }
                        guard separator == .rightBracket else {
                            throw JSON.DeserializationError.expectedCommaOrBracket
                        }
                    }
                    let closed = nodes + container
                    container = Int(Int64(bitPattern: closed.pointee.payload))
                    closed.pointee = Node(
                        head: (isObject ? Node.object : Node.array) | (UInt64(truncatingIfNeeded: length) << 8),
                        payload: UInt64(truncatingIfNeeded: count)
                    )
                    depth &-= 1
                    if container >= 0 {
                        let head = nodes[container].head
                        length = Int(truncatingIfNeeded: head >> 8) &+ 1
                        isObject = head & 0xF == Node.object
                    }
                }
                break
            }

            cursor = skip_whitespace(
                cursor,
                end,
                minified
            )
            guard cursor == end else {
                throw JSON.DeserializationError.invalidJSON
            }
        }

        func earlierFailure() -> JSON.DeserializationError? {
            var invalid = Int.max
            if hasUnverifiedText {
                for index in 0..<count {
                    let node = nodes[index]
                    if node.isUnverifiedText,
                       !is_utf8(node.bytes, node.length) {
                        invalid = index
                        break
                    }
                }
            }
            var repeated = Int.max
            if requireUniqueKeys {
                for index in 0..<count {
                    let node = nodes[index]
                    guard node.head & 0x1F == Node.object,
                          node.length > 1,
                          node.end < repeated else {
                        continue
                    }
                    var keys = Set<[UInt8]>()
                    var member = index + 1
                    for _ in 0..<node.length {
                        let key = nodes[member]
                        let value = nodes[member + 1]
                        if !keys.insert(Array(UnsafeBufferPointer(start: key.bytes, count: key.length))).inserted {
                            repeated = node.end
                            break
                        }
                        member = value.isContainer ? value.end : member + 2
                    }
                }
            }
            if repeated <= invalid,
               repeated != Int.max {
                return .duplicateKey
            }
            return invalid != Int.max ? .invalidUnicode : nil
        }

        func release() {
            nodes.deallocate()
            scratch?.deallocate()
        }

        private let start: UnsafePointer<UInt8>
        private let end: UnsafePointer<UInt8>
        private let maxDepth: Int
        private let allowByteOrderMark: Bool
        private let requireMinified: Bool
        private let requireUniqueKeys: Bool
        private let validateUTF8: Bool
        private let capacity: Int
        private var scratchCount = 0

        private var seen: UInt64 = 0

        @inline(__always)
        private mutating func readString(
            _ content: UnsafePointer<UInt8>,
            _ end: UnsafePointer<UInt8>
        ) throws -> (node: Node, next: UnsafePointer<UInt8>, bits: UInt64) {
            var bits: UInt64 = 0
            var stop = content
            if end - stop >= 8 {
                let word = UInt64(littleEndian: UnsafeRawPointer(stop).loadUnaligned(as: UInt64.self))
                let stops = stops(in: word)
                if stops != 0 {
                    let offset = stops.trailingZeroBitCount >> 3
                    bits = word & ((1 << UInt64(offset &* 8)) &- 1)
                    stop += offset
                } else {
                    (stop, bits) = scan_long_plain(
                        stop + 8,
                        end,
                        word
                    )
                }
            } else {
                while stop < end {
                    let byte = stop.pointee
                    if byte == .quote || byte == .backslash || byte < .space {
                        break
                    }
                    bits |= UInt64(byte)
                    stop += 1
                }
            }
            guard stop < end else {
                throw JSON.DeserializationError.unexpectedEndOfInput
            }
            var bytes = content
            var length = stop - content
            var next = stop + 1
            var isEscapedWide = false
            if stop.pointee != .quote {
                (bytes, length, next, bits, isEscapedWide) = try readEscapedString(
                    from: content,
                    firstStop: stop,
                    bits: bits
                )
            }
            let flags: UInt64 = if bits & .highBits != 0 {
                Node.flag
            } else if isEscapedWide {
                Node.flag | Node.checked
            } else {
                0
            }
            return (
                Node(
                    head: Node.string | flags | (UInt64(truncatingIfNeeded: length) << 8),
                    payload: UInt64(UInt(bitPattern: bytes))
                ),
                next,
                bits
            )
        }

        @inline(never)
        private mutating func readEscapedString(
            from content: UnsafePointer<UInt8>,
            firstStop: UnsafePointer<UInt8>,
            bits: UInt64
        ) throws -> (bytes: UnsafePointer<UInt8>, length: Int, next: UnsafePointer<UInt8>, bits: UInt64, isEscapedWide: Bool) {
            var bits = bits
            var isEscapedWide = false
            if scratch == nil {
                scratch = .allocate(capacity: end - content + 8)
            }
            let buffer = scratch.unsafelyUnwrapped + scratchCount
            var written = 0
            var run = content
            var position = firstStop
            while true {
                let length = position - run
                if length > 16 || end - run < 16 {
                    (buffer + written).update(
                        from: run,
                        count: length
                    )
                } else if length > 0 {
                    // A short run is copied with more than it has, which is written over by what comes next. There is room for it: no more
                    // has been written than has been read, and the memory is as long as what is left to read, and eight bytes more.
                    UnsafeMutableRawPointer(buffer + written).storeBytes(
                        of: UnsafeRawPointer(run).loadUnaligned(as: SIMD16<UInt8>.self),
                        as: SIMD16<UInt8>.self
                    )
                }
                written += length

                guard position < end else {
                    throw JSON.DeserializationError.unexpectedEndOfInput
                }
                let byte = position.pointee
                if byte == .quote {
                    scratchCount += written
                    return (UnsafePointer(buffer), written, position + 1, bits, isEscapedWide)
                }
                guard byte == .backslash else {
                    throw JSON.DeserializationError.invalidString
                }
                position += 1
                guard position < end else {
                    throw JSON.DeserializationError.unexpectedEndOfInput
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
                    let first = try parse_hex(
                        &position,
                        end
                    )
                    var scalar = first
                    if first >= .highSurrogateStart,
                       first <= .highSurrogateEnd {
                        guard end - position >= 2,
                              position[0] == .backslash,
                              position[1] == .lowercaseU else {
                            throw JSON.DeserializationError.invalidUnicode
                        }
                        position += 2
                        let second = try parse_hex(
                            &position,
                            end
                        )
                        guard second >= .lowSurrogateStart,
                              second <= .lowSurrogateEnd else {
                            throw JSON.DeserializationError.invalidUnicode
                        }
                        scalar = 0x10000 + (((first & 0x3FF) << 10) | (second & 0x3FF))
                    } else if first >= .lowSurrogateStart,
                              first <= .lowSurrogateEnd {
                        throw JSON.DeserializationError.invalidUnicode
                    }
                    written += encode_scalar(
                        scalar,
                        into: buffer + written
                    )
                    if scalar >= 0x80 {
                        isEscapedWide = true
                    }
                default:
                    throw JSON.DeserializationError.invalidEscape
                }
                run = position
                if end - position >= 8 {
                    let word = UInt64(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt64.self))
                    let stops = stops(in: word)
                    if stops != 0 {
                        let offset = stops.trailingZeroBitCount >> 3
                        bits |= word & ((1 << UInt64(offset &* 8)) &- 1)
                        position += offset
                        continue
                    }
                    bits |= word
                    position += 8
                }
                (position, bits) = scan_long_plain(
                    position,
                    end,
                    bits
                )
            }
        }

        @inline(never)
        private mutating func readWideNumber(
            _ start: UnsafePointer<UInt8>,
            _ end: UnsafePointer<UInt8>
        ) throws -> UInt64 {
            guard let number = JSON.Number(
                token: UnsafeBufferPointer(
                    start: start,
                    count: end - start
                )
            ) else {
                throw JSON.DeserializationError.invalidNumber
            }
            numbers.append(number)
            return UInt64(numbers.count - 1)
        }

    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(never)
private func grow_nodes(
    _ nodes: UnsafeMutablePointer<JSON.Tape.Node>,
    _ count: Int,
    _ capacity: Int
) -> UnsafeMutablePointer<JSON.Tape.Node> {
    let grown = UnsafeMutablePointer<JSON.Tape.Node>.allocate(capacity: capacity * 2)
    grown.moveInitialize(
        from: nodes,
        count: count
    )
    nodes.deallocate()
    return grown
}

@inline(__always)
private func skip_whitespace(
    _ cursor: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>,
    _ minified: Bool
) -> UnsafePointer<UInt8> {
    if minified {
        return cursor
    }
    guard cursor < end,
          is_whitespace(cursor.pointee) else {
        return cursor
    }
    guard cursor + 1 < end,
          is_whitespace(cursor[1]) else {
        return cursor + 1
    }
    return skip_long_whitespace(
        cursor + 2,
        end
    )
}

@inline(never)
private func skip_long_whitespace(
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

@inline(__always)
private func load_word(
    _ position: UnsafePointer<UInt8>
) -> UInt32 {
    UInt32(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt32.self))
}

/// Find the end of the part of a string that can be used as it is written.
/// - Parameters:
///   - from: Where to start looking.
///   - end: The end of the input.
///   - bits: Every byte of the string that has been passed already, combined.
/// - Returns: The position of the first quote, backslash or control character, or the end of the input, and `bits` with every byte up to
///   there combined into it.
@inline(never)
private func scan_long_plain(
    _ from: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>,
    _ bits: UInt64
) -> (UnsafePointer<UInt8>, UInt64) {
    var position = from
    var bits = bits
    var chunks = SIMD16<UInt8>(repeating: 0)
    let quote = SIMD16<UInt8>(repeating: .quote)
    let backslash = SIMD16<UInt8>(repeating: .backslash)
    let space = SIMD16<UInt8>(repeating: .space)
    while end - position >= 16 {
        let chunk = UnsafeRawPointer(position).loadUnaligned(as: SIMD16<UInt8>.self)
        let stops = (chunk .== quote) .| (chunk .== backslash) .| (chunk .< space)
        if any(stops) {
            break
        }
        chunks |= chunk
        position += 16
    }
    let lanes = unsafeBitCast(
        chunks,
        to: SIMD2<UInt64>.self
    )
    bits |= lanes[0] | lanes[1]
    while end - position >= 8 {
        let word = UInt64(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt64.self))
        let stops = stops(in: word)
        if stops != 0 {
            let offset = stops.trailingZeroBitCount >> 3
            bits |= word & ((1 << UInt64(offset &* 8)) &- 1)
            return (position + offset, bits)
        }
        bits |= word
        position += 8
    }
    while position < end {
        let byte = position.pointee
        if byte == .quote || byte == .backslash || byte < .space {
            return (position, bits)
        }
        bits |= UInt64(byte)
        position += 1
    }
    return (position, bits)
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func parse_hex(
    _ position: inout UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>
) throws -> UInt32 {
    if end - position >= 4 {
        let word = load_word(position)
        var value: UInt32 = 0
        var isHex = true
        for index in 0..<4 {
            let byte = UInt8(truncatingIfNeeded: word >> UInt32(index &* 8))
            isHex = isHex && (byte &- .digitZero <= 9 || (byte | .lowercaseBit) &- .lowercaseA <= 5)
            value = (value << 4) | UInt32((byte & 0xF) &+ (byte >> 6) &* 9)
        }
        if isHex {
            position += 4
            return value
        }
    }
    var value: UInt32 = 0
    for _ in 0..<4 {
        guard position < end else {
            throw JSON.DeserializationError.unexpectedEndOfInput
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
            throw JSON.DeserializationError.invalidUnicode
        }
        value = (value << 4) | digit
    }
    return value
}

/// Read a run of digits, eight at a time while there are that many bytes left.
/// - Parameters:
///   - from: The first byte of the run.
///   - end: The end of the input.
///   - value: The number that the digits are added to the end of, which wraps if it is too large.
/// - Returns: The position of the first byte that is not a digit, or the end of the input, and the number.
#if compiler(>=6.4)
    @inline(always)
#else
    @inline(__always)
#endif
private func scan_digits(
    _ from: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>,
    _ value: UInt64
) -> (UnsafePointer<UInt8>, UInt64) {
    var position = from
    var value = value
    while end - position >= 8 {
        let word = UInt64(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt64.self))
        let others = ((word &+ .digitCeiling) | (word &- .digitFloor)) & .highBits
        if others == 0 {
            value = value &* 100_000_000 &+ eight_digits(word & .digitValues)
            position += 8
            continue
        }
        let digits = others.trailingZeroBitCount >> 3
        if digits > 0 {
            let aligned = (word & .digitValues) << UInt64((8 &- digits) &* 8)
            value = value &* power_of_ten(digits) &+ eight_digits(aligned)
        }
        return (position + digits, value)
    }
    while position < end {
        let digit = position.pointee &- .digitZero
        guard digit <= 9 else {
            break
        }
        value = value &* 10 &+ UInt64(digit)
        position += 1
    }
    return (position, value)
}

/// Read a number.
/// - Parameters:
///   - start: The first byte of the number, which is a digit or a minus sign.
///   - end: The end of the input.
/// - Returns: The head and the payload of the node of the number, and the position after it. If the number does not fit in a node, the head is
///   for a wide number, and there is no payload. If it is not a number, the head is not one that a node can have.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
#if compiler(>=6.4)
    @inline(always)
#else
    @inline(__always)
#endif
private func scan_number(
    _ start: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>
) -> (head: UInt64, payload: UInt64, next: UnsafePointer<UInt8>) {
    var position = start
    var isNegative = false
    if position.pointee == .minus {
        isNegative = true
        position += 1
    }
    guard position < end,
          position.pointee &- .digitZero <= 9 else {
        return (.max, 0, position)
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
            return (.max, 0, position)
        }
    } else {
        let digits = position
        if end - position >= 4 {
            mantissa = UInt64(position.pointee &- .digitZero)
            position += 1
            var remaining = 3
            var digit = position.pointee &- .digitZero
            while digit <= 9,
                  remaining > 0 {
                mantissa = mantissa &* 10 &+ UInt64(digit)
                position += 1
                remaining &-= 1
                digit = remaining > 0 ? position.pointee &- .digitZero : 10
            }
            if remaining == 0 {
                (position, mantissa) = scan_digits(
                    position,
                    end,
                    mantissa
                )
            }
        } else {
            (position, mantissa) = scan_digits(
                position,
                end,
                0
            )
        }
        digitCount = position - digits
    }

    if position < end,
       position.pointee == .decimalPoint {
        isInteger = false
        position += 1
        guard position < end,
              position.pointee &- .digitZero <= 9 else {
            return (.max, 0, position)
        }
        let digits = position
        (position, mantissa) = scan_digits(
            position,
            end,
            mantissa
        )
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
            return (.max, 0, position)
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

    if isExact,
       digitCount <= .exactDigitLimit {
        if !isInteger {
            if let exponent = Int32(exactly: exponent) {
                return (
                    JSON.Tape.Node.decimal | (isNegative ? JSON.Tape.Node.flag : 0) | (UInt64(UInt32(bitPattern: exponent)) << 32),
                    mantissa,
                    position
                )
            }
        } else if !isNegative {
            return (
                mantissa <= Int64.max.magnitude ? JSON.Tape.Node.int : JSON.Tape.Node.uint,
                mantissa,
                position
            )
        } else if mantissa != 0,
                  mantissa <= Int64.min.magnitude {
            return (
                JSON.Tape.Node.int,
                0 &- mantissa,
                position
            )
        }
    }
    return (JSON.Tape.Node.wide, 0, position)
}

extension Int {

    fileprivate static let exponentLimit = 100_000_000
    fileprivate static let exactDigitLimit = 19
    fileprivate static let bytesPerNode = 8
    fileprivate static let minimumNodes = 32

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

    fileprivate static let digitCeiling: UInt64 = 0x4646_4646_4646_4646

    fileprivate static let digitFloor: UInt64 = 0x3030_3030_3030_3030
    fileprivate static let digitValues: UInt64 = 0x0F0F_0F0F_0F0F_0F0F

}

@inline(__always)
private func stops(
    in word: UInt64
) -> UInt64 {
    let control = (word &- .ones &* UInt64(UInt8.space)) & ~word
    let quoted = word ^ (.ones &* UInt64(UInt8.quote))
    let escaped = word ^ (.ones &* UInt64(UInt8.backslash))
    return (control | ((quoted &- .ones) & ~quoted) | ((escaped &- .ones) & ~escaped)) & .highBits
}

@inline(__always)
private func is_whitespace(
    _ byte: UInt8
) -> Bool {
    byte <= .space && (UInt64.whitespaceMask >> UInt64(byte)) & 1 != 0
}

/// The number that eight digits are, given the value of each digit in a byte, with the first digit in the lowest byte.
@inline(__always)
private func eight_digits(
    _ values: UInt64
) -> UInt64 {
    let pairs = (values &* 10) &+ (values >> 8)
    let fours = ((pairs & 0x0000_00FF_0000_00FF) &* 100) &+ ((pairs >> 16) & 0x0000_00FF_0000_00FF)
    return ((fours & 0xFFFF) &* 10000) &+ (fours >> 32)
}

@inline(__always)
private func power_of_ten(
    _ exponent: Int
) -> UInt64 {
    switch exponent {
    case 1:
        10
    case 2:
        100
    case 3:
        1000
    case 4:
        10000
    case 5:
        100_000
    case 6:
        1_000_000
    default:
        10_000_000
    }
}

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

/// Whether bytes are UTF-8.
func is_utf8(
    _ bytes: UnsafePointer<UInt8>,
    _ count: Int
) -> Bool {
    var position = bytes
    let end = bytes + count
    while position < end {
        let first = position.pointee
        if first < 0x80 {
            if end - position >= 8,
               UnsafeRawPointer(position).loadUnaligned(as: UInt64.self) & .highBits == 0 {
                position += 8
            } else {
                position += 1
            }
            continue
        }
        if end - position >= 4 {
            let word = UInt32(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt32.self))
            if word & 0x00C0_C0F0 == 0x0080_80E0 {
                let scalar = ((word & 0x0F) << 12) | ((word >> 2) & 0x0FC0) | ((word >> 16) & 0x3F)
                guard scalar >= 0x800,
                      scalar &- .highSurrogateStart > 0x7FF else {
                    return false
                }
                position += 3
                continue
            }
            if word & 0xC0E0 == 0x80C0 {
                guard word & 0x1E != 0 else {
                    return false
                }
                position += 2
                continue
            }
            if word & 0xC0C0_C0F8 == 0x8080_80F0 {
                let scalar = ((word & 0x07) << 18) | ((word << 4) & 0x3F000) | ((word >> 10) & 0x0FC0) | ((word >> 24) & 0x3F)
                guard scalar &- 0x10000 <= 0xFFFFF else {
                    return false
                }
                position += 4
                continue
            }
            return false
        }
        let length: Int
        var lower: UInt8 = 0x80
        var upper: UInt8 = 0xBF
        switch first {
        case 0xC2...0xDF:
            length = 2
        case 0xE0:
            length = 3
            lower = 0xA0
        case 0xED:
            length = 3
            upper = 0x9F
        case 0xE1...0xEF:
            length = 3
        case 0xF0:
            length = 4
            lower = 0x90
        case 0xF4:
            length = 4
            upper = 0x8F
        case 0xF1...0xF3:
            length = 4
        default:
            return false
        }
        guard end - position >= length,
              position[1] >= lower,
              position[1] <= upper else {
            return false
        }
        for index in 2..<length where position[index] & 0xC0 != 0x80 {
            return false
        }
        position += length
    }
    return true
}
