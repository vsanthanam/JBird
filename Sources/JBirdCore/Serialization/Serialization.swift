// JBird
// Serialization.swift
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

    // MARK: - API

    /// Create a byte buffer from a typed `JSON` value
    /// - Parameters:
    ///   - json: The JSON value to serialize
    ///   - options: The serialization options
    /// - Returns: The byte buffer containing a UTF-8 encoded string representing the provided JSON value
    public static func data(
        from json: JSON,
        options: SerializationOptions = .default
    ) throws -> Data {
        try Serialization.start(
            from: json,
            options: options
        )
    }

    /// Create a Swift string from a typed `JSON` value
    /// - Parameters:
    ///   - json: The JSON value to serialize
    ///   - options: The serialization options
    /// - Returns: A Swift string representing the provided JSON value
    public static func string(
        from json: JSON,
        options: SerializationOptions = .default
    ) throws -> String {
        let data = try data(
            from: json,
            options: options
        )
        return String(
            decoding: data,
            as: UTF8.self
        )
    }

    #if hasFeature(NonisolatedNonsendingByDefault)
        /// Create a byte buffer from a typed JSON value
        /// - Parameters:
        ///   - value: The JSON value to serialize
        ///   - options: The serialization options
        /// - Returns: The byte buffer containing a UTF-8 encoded string representing the provided JSON value
        @available(*, deprecated, message: "Managed asynchronous serialization is no longer supported.")
        @concurrent
        public static func serialize(
            _ value: JSON,
            options: SerializationOptions = .default
        ) async throws -> Data {
            try Task.checkCancellation()
            let data = try Serialization.start(
                from: value,
                options: options
            )
            try Task.checkCancellation()
            return data
        }
    #else
        /// Create a byte buffer from a typed JSON value
        /// - Parameters:
        ///   - value: The JSON value to serialize
        ///   - options: The serialization options
        /// - Returns: The byte buffer containing a UTF-8 encoded string representing the provided JSON value
        @available(*, deprecated, message: "Managed asynchronous serialization is no longer supported.")
        public static func serialize(
            _ value: JSON,
            options: SerializationOptions = .default
        ) async throws -> Data {
            try Task.checkCancellation()
            let data = try Serialization.start(
                from: value,
                options: options
            )
            try Task.checkCancellation()
            return data
        }
    #endif

    #if hasFeature(NonisolatedNonsendingByDefault)
        /// Create a Swift string from a typed JSON value
        /// - Parameters:
        ///   - value: The JSON value to serialize
        ///   - options: The serialization options
        /// - Returns: A Swift string representing the provided JSON value
        @available(*, deprecated, message: "Managed asynchronous serialization is no longer supported.")
        public static func stringify(
            _ value: JSON,
            options: SerializationOptions = .default
        ) async throws -> String {
            let data = try await serialize(
                value,
                options: options
            )
            return String(
                decoding: data,
                as: UTF8.self
            )
        }
    #else
        /// Create a Swift string from a typed JSON value
        /// - Parameters:
        ///   - value: The JSON value to serialize
        ///   - options: The serialization options
        /// - Returns: A Swift string representing the provided JSON value
        @available(*, deprecated, message: "Managed asynchronous serialization is no longer supported.")
        public nonisolated(nonsending) static func stringify(
            _ value: JSON,
            options: SerializationOptions = .default
        ) async throws -> String {
            let data = try await serialize(
                value,
                options: options
            )
            return String(
                decoding: data,
                as: UTF8.self
            )
        }
    #endif

    package static func serialize(
        _ json: JSON,
        into bytes: inout [UInt8],
        depth: Int,
        limit: Int,
        options: SerializationOptions
    ) throws {
        try Serialization.serializeValue(
            json: json,
            into: &bytes,
            depth: depth,
            limit: limit,
            options: options
        )
    }

    // MARK: - Private

    private enum Serialization {

        static func start(
            from json: JSON,
            options: SerializationOptions
        ) throws -> Data {
            if !options.contains(.fragmentsAllowed) {
                switch json {
                case .bool, .null, .number, .string:
                    throw SerializationError.illegalFragment
                case .array, .object:
                    break
                }
            }
            if options.contains(.omitNullValues),
               json.isNull {
                throw SerializationError.illegalFragment
            }
            var bytes = [UInt8]()
            if options.contains(.includeByteOrderMark) {
                serializeByteOrderMark(into: &bytes)
            }
            let limit = switch json {
            case .array, .object:
                options.contains(.ignoreRecursionDepthLimit) ? 0 : recursionDepthLimit
            case .bool, .null, .number, .string:
                0
            }
            try serializeValue(
                json: json,
                into: &bytes,
                depth: 0,
                limit: limit == 0 ? .max : limit,
                options: options
            )
            return Data(bytes)
        }

        static func serializeValue(
            json: JSON,
            into bytes: inout [UInt8],
            depth: Int,
            limit: Int,
            options: SerializationOptions
        ) throws {

            func serializeArray(
                _ array: Array,
                into bytes: inout [UInt8],
                depth: Int,
                limit: Int,
                options: SerializationOptions
            ) throws {
                serializeOpenBracket(into: &bytes)

                let realArray: Array = if options.contains(.omitNullValues) {
                    array.compactMap { value in
                        value.isNull ? JSON?.none : value
                    }
                } else {
                    array
                }

                if realArray.isEmpty {
                    serializeCloseBracket(into: &bytes)
                    return
                }

                let childDepth = depth &+ 1
                guard childDepth < limit else {
                    throw SerializationError.depthLimitExceeded
                }

                let isPrettyPrinted = options.contains(.prettyPrinted)
                if isPrettyPrinted {
                    serializeNewLine(into: &bytes)
                }

                let indices = realArray.indices
                let last = indices.last.unsafelyUnwrapped
                for index in indices {
                    let value = realArray[index]
                    if index == last {
                        if isPrettyPrinted {
                            serializeIndentation(
                                level: childDepth,
                                into: &bytes
                            )
                            try serializeValue(
                                json: value,
                                into: &bytes,
                                depth: childDepth,
                                limit: limit,
                                options: options
                            )
                            serializeNewLine(into: &bytes)
                        } else {
                            try serializeValue(
                                json: value,
                                into: &bytes,
                                depth: childDepth,
                                limit: limit,
                                options: options
                            )
                        }
                    } else if isPrettyPrinted {
                        serializeIndentation(
                            level: childDepth,
                            into: &bytes
                        )
                        try serializeValue(
                            json: value,
                            into: &bytes,
                            depth: childDepth,
                            limit: limit,
                            options: options
                        )
                        serializeComma(into: &bytes)
                        serializeNewLine(into: &bytes)
                    } else {
                        try serializeValue(
                            json: value,
                            into: &bytes,
                            depth: childDepth,
                            limit: limit,
                            options: options
                        )
                        serializeComma(into: &bytes)
                    }
                }

                if isPrettyPrinted {
                    serializeIndentation(
                        level: depth,
                        into: &bytes
                    )
                }

                serializeCloseBracket(into: &bytes)
            }

            func serializeObject(
                _ object: Object,
                into bytes: inout [UInt8],
                depth: Int,
                limit: Int,
                options: SerializationOptions
            ) throws {
                serializeOpenBrace(into: &bytes)

                if object.isEmpty {
                    serializeCloseBrace(into: &bytes)
                    return
                }

                let usableObject: Object = if options.contains(.omitNullKeys) || options.contains(.omitNullValues) {
                    object.compactMapValues { value in value.isNull ? JSON?.none : value }
                } else {
                    object
                }
                if usableObject.isEmpty {
                    serializeCloseBrace(into: &bytes)
                    return
                }

                let childDepth = depth &+ 1
                guard childDepth < limit else {
                    throw SerializationError.depthLimitExceeded
                }

                let isPrettyPrinted = options.contains(.prettyPrinted)
                if isPrettyPrinted {
                    serializeNewLine(into: &bytes)
                }

                let sorted = options.contains(.sortedKeys) ? usableObject.sorted { lhs, rhs in lhs.key < rhs.key } : []
                var unsorted = usableObject.makeIterator()
                let last = usableObject.count - 1
                for index in 0...last {
                    let (key, value) = options.contains(.sortedKeys) ? sorted[index] : unsorted.next().unsafelyUnwrapped
                    if index == last {
                        if isPrettyPrinted {
                            serializeIndentation(
                                level: childDepth,
                                into: &bytes
                            )
                            serializeString(
                                key,
                                options: options,
                                into: &bytes
                            )
                            serializeSpace(into: &bytes)
                            serializeColon(into: &bytes)
                            serializeSpace(into: &bytes)
                            try serializeValue(
                                json: value,
                                into: &bytes,
                                depth: childDepth,
                                limit: limit,
                                options: options
                            )
                            serializeNewLine(into: &bytes)
                        } else {
                            serializeString(
                                key,
                                options: options,
                                into: &bytes
                            )
                            serializeColon(into: &bytes)
                            try serializeValue(
                                json: value,
                                into: &bytes,
                                depth: childDepth,
                                limit: limit,
                                options: options
                            )
                        }
                    } else if isPrettyPrinted {
                        serializeIndentation(
                            level: childDepth,
                            into: &bytes
                        )
                        serializeString(
                            key,
                            options: options,
                            into: &bytes
                        )
                        serializeSpace(into: &bytes)
                        serializeColon(into: &bytes)
                        serializeSpace(into: &bytes)
                        try serializeValue(
                            json: value,
                            into: &bytes,
                            depth: childDepth,
                            limit: limit,
                            options: options
                        )
                        serializeComma(into: &bytes)
                        serializeNewLine(into: &bytes)
                    } else {
                        serializeString(
                            key,
                            options: options,
                            into: &bytes
                        )
                        serializeColon(into: &bytes)
                        try serializeValue(
                            json: value,
                            into: &bytes,
                            depth: childDepth,
                            limit: limit,
                            options: options
                        )
                        serializeComma(into: &bytes)
                    }
                }

                if isPrettyPrinted {
                    serializeIndentation(
                        level: depth,
                        into: &bytes
                    )
                }

                serializeCloseBrace(into: &bytes)
            }

            switch json {
            case let .bool(bool):
                serializeBool(
                    bool,
                    into: &bytes
                )
            case let .object(object):
                try serializeObject(
                    object,
                    into: &bytes,
                    depth: depth,
                    limit: limit,
                    options: options
                )
            case let .array(array):
                try serializeArray(
                    array,
                    into: &bytes,
                    depth: depth,
                    limit: limit,
                    options: options
                )
            case let .number(number):
                try serializeNumber(
                    number,
                    options: options,
                    into: &bytes
                )
            case let .string(string):
                serializeString(
                    string,
                    options: options,
                    into: &bytes
                )
            case .null:
                serializeNull(into: &bytes)
            }
        }

    }

    @inline(__always)
    private static func serializeByteOrderMark(
        into bytes: inout [UInt8]
    ) {
        bytes += [0xEF, 0xBB, 0xBF]
    }

    @inline(__always)
    private static func serializeOpenBracket(
        into bytes: inout [UInt8]
    ) {
        bytes.append(0x5B)
    }

    @inline(__always)
    private static func serializeCloseBracket(
        into bytes: inout [UInt8]
    ) {
        bytes.append(0x5D)
    }

    @inline(__always)
    private static func serializeNewLine(
        into bytes: inout [UInt8]
    ) {
        bytes.append(0x0A)
    }

    @inline(__always)
    private static func serializeComma(
        into bytes: inout [UInt8]
    ) {
        bytes.append(0x2C)
    }

    @inline(__always)
    private static func serializeOpenBrace(
        into bytes: inout [UInt8]
    ) {
        bytes.append(0x7B)
    }

    @inline(__always)
    private static func serializeCloseBrace(
        into bytes: inout [UInt8]
    ) {
        bytes.append(0x7D)
    }

    @inline(__always)
    private static func serializeSpace(
        into bytes: inout [UInt8]
    ) {
        bytes.append(0x20)
    }

    @inline(__always)
    private static func serializeColon(
        into bytes: inout [UInt8]
    ) {
        bytes.append(0x3A)
    }

    @inline(__always)
    private static func serializeBool(
        _ bool: Bool,
        into bytes: inout [UInt8]
    ) {

        func serializeTrue(into bytes: inout [UInt8]) {
            bytes += [0x74, 0x72, 0x75, 0x65]
        }

        func serializeFalse(into bytes: inout [UInt8]) {
            bytes += [0x66, 0x61, 0x6C, 0x73, 0x65]
        }

        switch bool {
        case true:
            serializeTrue(into: &bytes)
        case false:
            serializeFalse(into: &bytes)
        }
    }

    @inline(__always)
    private static func serializeNull(
        into bytes: inout [UInt8]
    ) {
        bytes += [0x6E, 0x75, 0x6C, 0x6C]
    }

    @inline(__always)
    private static func serializeNumber(
        _ number: Number,
        options: SerializationOptions,
        into bytes: inout [UInt8]
    ) throws {

        func serializeInteger(
            _ magnitude: UInt64,
            isNegative: Bool,
            into bytes: inout [UInt8]
        ) {
            if isNegative {
                bytes.append(.minus)
            }
            withUnsafeTemporaryAllocation(of: UInt8.self, capacity: 20) { digits in
                var remaining = magnitude
                var position = digits.count
                repeat {
                    position -= 1
                    digits[position] = .digitZero + UInt8(truncatingIfNeeded: remaining % 10)
                    remaining /= 10
                } while remaining != 0
                bytes.append(contentsOf: UnsafeBufferPointer(rebasing: digits[position...]))
            }
        }

        func serializeDouble(
            _ double: Double,
            options: SerializationOptions,
            into bytes: inout [UInt8]
        ) throws {
            if double.isNaN {
                if options.contains(.allowNonConformingFloatingPointValues) {
                    if options.contains(.nullifyNonConformingFloatingPointValues) {
                        serializeNull(into: &bytes)
                        return
                    } else {
                        serializeString("NaN", options: options, into: &bytes)
                        return
                    }
                } else {
                    throw SerializationError.invalidFloat
                }
            } else if double.isInfinite {
                if options.contains(.allowNonConformingFloatingPointValues) {
                    if options.contains(.nullifyNonConformingFloatingPointValues) {
                        serializeNull(into: &bytes)
                        return
                    } else {
                        switch double.sign {
                        case .plus:
                            serializeString("Infinity", options: options, into: &bytes)
                        case .minus:
                            serializeString("-Infinity", options: options, into: &bytes)
                        }
                        return
                    }
                } else {
                    throw SerializationError.invalidFloat
                }
            }

            var digits = FloatingPointDigits()
            double.write(to: &digits)
            digits.withBytes { utf8 in
                var count = utf8.count
                if options.contains(.truncateWholeFloatingPointValues),
                   count > 2,
                   utf8[count - 2] == .decimalPoint,
                   utf8[count - 1] == .digitZero {
                    count -= 2
                }
                bytes.append(contentsOf: UnsafeBufferPointer(rebasing: utf8[..<count]))
            }
        }

        switch number.storage {
        case let .int(value):
            serializeInteger(value.magnitude, isNegative: value < 0, into: &bytes)
        case let .uint(value):
            serializeInteger(value, isNegative: false, into: &bytes)
        case let .double(value):
            try serializeDouble(value, options: options, into: &bytes)
        case let .decimal(significand, exponent, isNegative):
            Number.format(
                significand: significand,
                exponent: exponent,
                isNegative: isNegative,
                truncatingWholeValues: options.contains(.truncateWholeFloatingPointValues),
                into: &bytes
            )
        case let .text(text):
            Number.format(
                text: text,
                truncatingWholeValues: options.contains(.truncateWholeFloatingPointValues),
                into: &bytes
            )
        }
    }

    private struct FloatingPointDigits: TextOutputStream {

        mutating func write(
            _ string: String
        ) {
            var string = string
            string.withUTF8 { utf8 in
                append(utf8)
            }
        }

        /// This function looks like dead code, but it is not!
        /// It can be found in a hidden part of the standard library's protocol definition for `TextOutputStream`:
        /// https://github.com/swiftlang/swift/blob/main/stdlib/public/core/OutputStream.swift
        ///
        /// It exists so that certain standard library types that only contain ASCII can hand their values
        /// to a stream directly as raw bytes, without needing to allocate, initialize, and validate a new `String` instance.
        ///
        /// In our case, we use this to take advantage of `Double.write(to:)`, which passes its digits
        /// to this method as ASCII bytes, so we can copy them directly into `storage` without the `String` creation overhead.
        ///
        /// Deleting this function will not cause any correctness issues, nor will it cause the tests to fail.
        /// It will, however, regress serialization performance.
        mutating func _writeASCII(
            _ buffer: UnsafeBufferPointer<UInt8>
        ) {
            append(buffer)
        }

        func withBytes(
            _ body: (UnsafeBufferPointer<UInt8>) -> Void
        ) {
            withUnsafeBytes(of: storage) { bytes in
                body(UnsafeBufferPointer(rebasing: bytes.bindMemory(to: UInt8.self)[..<count]))
            }
        }

        private var storage: (UInt64, UInt64, UInt64, UInt64) = (0, 0, 0, 0)
        private var count = 0

        private mutating func append(
            _ buffer: UnsafeBufferPointer<UInt8>
        ) {
            precondition(count + buffer.count <= MemoryLayout.size(ofValue: storage))
            withUnsafeMutableBytes(of: &storage) { bytes in
                UnsafeMutableRawBufferPointer(rebasing: bytes[count...]).copyMemory(from: UnsafeRawBufferPointer(buffer))
            }
            count += buffer.count
        }

    }

    @inline(__always)
    private static func serializeString(
        _ string: String,
        options: SerializationOptions,
        into bytes: inout [UInt8]
    ) {

        func serializeEscape(
            _ character: UInt8,
            into bytes: inout [UInt8]
        ) {
            bytes.append(UInt8(ascii: "\\"))
            bytes.append(character)
        }

        func serializeUnicodeEscape(
            _ value: UInt32,
            into bytes: inout [UInt8]
        ) {

            func digit(
                _ value: UInt32
            ) -> UInt8 {
                let nibble = UInt8(truncatingIfNeeded: value & 0xF)
                return nibble < 10 ? UInt8(ascii: "0") + nibble : UInt8(ascii: "A") + nibble - 10
            }

            serializeEscape(UInt8(ascii: "u"), into: &bytes)
            bytes.append(digit(value >> 12))
            bytes.append(digit(value >> 8))
            bytes.append(digit(value >> 4))
            bytes.append(digit(value))
        }

        let escapeForwardSlash = options.contains(.escapeForwardSlash)
        let escapeNonASCII = options.contains(.escapeNonASCII)
        let escapeSupplementary = escapeNonASCII || options.contains(.escapeSpecialCharacters)
        var string = string
        bytes.append(UInt8(ascii: "\""))
        string.withUTF8 { utf8 in
            var start = 0
            var index = 0
            let count = utf8.count
            let quote = SIMD16<UInt8>(repeating: 0x22)
            let backslash = SIMD16<UInt8>(repeating: 0x5C)
            let space = SIMD16<UInt8>(repeating: 0x20)
            let slash = SIMD16<UInt8>(repeating: escapeForwardSlash ? 0x2F : 0x22)
            let high = SIMD16<UInt8>(repeating: escapeNonASCII ? 0x80 : escapeSupplementary ? 0xF0 : 0xFF)
            while index < count {
                while count &- index >= 16 {
                    let chunk = UnsafeRawPointer(utf8.baseAddress.unsafelyUnwrapped + index).loadUnaligned(as: SIMD16<UInt8>.self)
                    let stops = (chunk .== quote) .| (chunk .== backslash) .| (chunk .== slash) .| (chunk .< space) .| (chunk .>= high)
                    if any(stops) {
                        break
                    }
                    index &+= 16
                }
                var byte: UInt8 = 0
                while index < count {
                    byte = utf8[index]
                    if byte >= 0x20,
                       byte != 0x22,
                       byte != 0x5C,
                       byte != 0x2F || !escapeForwardSlash,
                       byte < 0x80 || !escapeNonASCII && (byte < 0xF0 || !escapeSupplementary) {
                        index &+= 1
                        continue
                    }
                    break
                }
                if index == count {
                    break
                }
                if start < index {
                    bytes.append(contentsOf: UnsafeBufferPointer(rebasing: utf8[start..<index]))
                }
                var length = 1
                switch byte {
                case 0x08:
                    serializeEscape(
                        UInt8(ascii: "b"),
                        into: &bytes
                    )
                case 0x0C:
                    serializeEscape(
                        UInt8(ascii: "f"),
                        into: &bytes
                    )
                case 0x0A:
                    serializeEscape(
                        UInt8(ascii: "n"),
                        into: &bytes
                    )
                case 0x0D:
                    serializeEscape(
                        UInt8(ascii: "r"),
                        into: &bytes
                    )
                case 0x09:
                    serializeEscape(
                        UInt8(ascii: "t"),
                        into: &bytes
                    )
                case 0x00...0x1F:
                    serializeUnicodeEscape(UInt32(byte), into: &bytes)
                case 0x22, 0x2F, 0x5C:
                    serializeEscape(byte, into: &bytes)
                case 0x80...0xDF:
                    length = 2
                    let scalar = UInt32(byte & 0x1F) << 6 | UInt32(utf8[index + 1] & 0x3F)
                    serializeUnicodeEscape(scalar, into: &bytes)
                case 0xE0...0xEF:
                    length = 3
                    let scalar = UInt32(byte & 0x0F) << 12 | UInt32(utf8[index + 1] & 0x3F) << 6 | UInt32(utf8[index + 2] & 0x3F)
                    serializeUnicodeEscape(scalar, into: &bytes)
                default:
                    length = 4
                    let scalar = UInt32(byte & 0x07) << 18 | UInt32(utf8[index + 1] & 0x3F) << 12 | UInt32(utf8[index + 2] & 0x3F) << 6 | UInt32(utf8[index + 3] & 0x3F)
                    let codepoint = scalar - 0x10000
                    serializeUnicodeEscape(0xD800 + (codepoint >> 10), into: &bytes)
                    serializeUnicodeEscape(0xDC00 + (codepoint & 0x3FF), into: &bytes)
                }
                index &+= length
                start = index
            }
            bytes.append(contentsOf: UnsafeBufferPointer(rebasing: utf8[start...]))
        }
        bytes.append(UInt8(ascii: "\""))
    }

    @inline(__always)
    private static func serializeIndentation(
        level: Int,
        into bytes: inout [UInt8]
    ) {

        func indent(into bytes: inout [UInt8]) {
            serializeSpace(into: &bytes)
            serializeSpace(into: &bytes)
        }

        for _ in 0..<level {
            indent(into: &bytes)
        }
    }

}
