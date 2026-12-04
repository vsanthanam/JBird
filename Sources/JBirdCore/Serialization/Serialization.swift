// JBird
// Serialization.swift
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
            if options.contains(.omitNullValues), json.isNull {
                throw SerializationError.illegalFragment
            }
            var bytes = [UInt8]()
            if options.contains(.includeByteOrderMark) {
                serializeByteOrderMark(into: &bytes)
            }
            try serializeValue(
                json: json,
                into: &bytes,
                level: options.contains(.prettyPrinted) ? 0 : nil,
                options: options
            )
            return Data(bytes)
        }

        private static func serializeValue(
            json: JSON,
            into bytes: inout [UInt8],
            level: Int?,
            options: SerializationOptions
        ) throws {

            func serializeArray(
                _ array: Array,
                into bytes: inout [UInt8],
                level: Int?,
                options: SerializationOptions
            ) throws {
                serializeOpenBracket(into: &bytes)

                let realArray: Array = if options.contains(.omitNullValues) {
                    array.compactMap { value in value.isNull ? JSON?.none : value }
                } else {
                    array
                }

                if realArray.isEmpty {
                    serializeCloseBracket(into: &bytes)
                    return
                }

                if level != nil {
                    serializeNewLine(into: &bytes)
                }

                let last = realArray.count - 1
                for index in realArray.indices {
                    let value = realArray[index]
                    if index == last {
                        if let level {
                            serializeIndentation(level: level + 1, into: &bytes)
                            try serializeValue(json: value, into: &bytes, level: level + 1, options: options)
                            serializeNewLine(into: &bytes)
                        } else {
                            try serializeValue(json: value, into: &bytes, level: level, options: options)
                        }
                    } else if let level {
                        serializeIndentation(level: level + 1, into: &bytes)
                        try serializeValue(json: value, into: &bytes, level: level + 1, options: options)
                        serializeComma(into: &bytes)
                        serializeNewLine(into: &bytes)
                    } else {
                        try serializeValue(json: value, into: &bytes, level: level, options: options)
                        serializeComma(into: &bytes)
                    }
                }

                if let level {
                    serializeIndentation(level: level, into: &bytes)
                }

                serializeCloseBracket(into: &bytes)
            }

            func serializeMembers(
                _ members: some Sequence<Object.Element>,
                count: Int,
                into bytes: inout [UInt8],
                level: Int?,
                options: SerializationOptions
            ) throws {
                var remaining = count
                for (key, value) in members {
                    remaining -= 1
                    if let level {
                        serializeIndentation(level: level + 1, into: &bytes)
                        serializeString(key, options: options, into: &bytes)
                        serializeSpace(into: &bytes)
                        serializeColon(into: &bytes)
                        serializeSpace(into: &bytes)
                        try serializeValue(json: value, into: &bytes, level: level + 1, options: options)
                        if remaining > 0 {
                            serializeComma(into: &bytes)
                        }
                        serializeNewLine(into: &bytes)
                    } else {
                        serializeString(key, options: options, into: &bytes)
                        serializeColon(into: &bytes)
                        try serializeValue(json: value, into: &bytes, level: nil, options: options)
                        if remaining > 0 {
                            serializeComma(into: &bytes)
                        }
                    }
                }
            }

            func serializeObject(
                _ object: Object,
                into bytes: inout [UInt8],
                level: Int?,
                options: SerializationOptions
            ) throws {
                serializeOpenBrace(into: &bytes)

                if object.isEmpty {
                    serializeCloseBrace(into: &bytes)
                    return
                }

                if level != nil {
                    serializeNewLine(into: &bytes)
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
                if options.contains(.sortedKeys) {
                    try serializeMembers(
                        usableObject.sorted { lhs, rhs in lhs.key < rhs.key },
                        count: usableObject.count,
                        into: &bytes,
                        level: level,
                        options: options
                    )
                } else {
                    try serializeMembers(
                        usableObject,
                        count: usableObject.count,
                        into: &bytes,
                        level: level,
                        options: options
                    )
                }

                if let level {
                    serializeIndentation(level: level, into: &bytes)
                }

                serializeCloseBrace(into: &bytes)
            }

            switch json {
            case let .bool(bool):
                serializeBool(bool, into: &bytes)
            case let .object(object):
                try serializeObject(object, into: &bytes, level: level, options: options)
            case let .array(array):
                try serializeArray(array, into: &bytes, level: level, options: options)
            case let .number(number):
                try serializeNumber(number, options: options, into: &bytes)
            case let .string(string):
                serializeString(string, options: options, into: &bytes)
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
            _ integer: some BinaryInteger,
            into bytes: inout [UInt8]
        ) {
            bytes += String(integer).utf8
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

            var string = String(double)
            if options.contains(.truncateWholeFloatingPointValues),
               !string.contains("e"),
               !string.contains("E"),
               string.hasSuffix(".0") {
                string.removeLast(2)
            }
            bytes += string.utf8
        }

        switch number.storage {
        case let .int(value):
            serializeInteger(value, into: &bytes)
        case let .uint(value):
            serializeInteger(value, into: &bytes)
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

    @inline(__always)
    private static func serializeString(
        _ string: String,
        options: SerializationOptions,
        into bytes: inout [UInt8]
    ) {
        bytes.append(UInt8(ascii: "\""))
        for scalar in string.unicodeScalars {
            switch scalar.value {
            case 0x08:
                bytes.append(contentsOf: "\\b".utf8)
            case 0x0C:
                bytes.append(contentsOf: "\\f".utf8)
            case 0x0A:
                bytes.append(contentsOf: "\\n".utf8)
            case 0x0D:
                bytes.append(contentsOf: "\\r".utf8)
            case 0x09:
                bytes.append(contentsOf: "\\t".utf8)
            case 0x00...0x1F:
                serializeUnicodeEscape(
                    scalar.value,
                    into: &bytes
                )
            case 0x22:
                bytes.append(contentsOf: "\\\"".utf8)
            case 0x2F:
                if options.contains(.escapeForwardSlash) {
                    bytes.append(contentsOf: "\\/".utf8)
                } else {
                    bytes.append(UInt8(scalar.value))
                }
            case 0x5C:
                bytes.append(contentsOf: "\\\\".utf8)
            case 0x20...0x7F:
                bytes.append(UInt8(scalar.value))
            case 0x80...0xFFFF:
                if options.contains(.escapeNonASCII) {
                    serializeUnicodeEscape(
                        scalar.value,
                        into: &bytes
                    )
                } else {
                    bytes.append(contentsOf: String(scalar).utf8)
                }
            default:
                if options.contains(.escapeSpecialCharacters) || options.contains(.escapeNonASCII) {
                    let codepoint = scalar.value - 0x10000
                    let high = 0xD800 + (codepoint >> 10)
                    let low = 0xDC00 + (codepoint & 0x3FF)
                    serializeUnicodeEscape(
                        high,
                        into: &bytes
                    )
                    serializeUnicodeEscape(
                        low,
                        into: &bytes
                    )
                } else {
                    bytes.append(contentsOf: String(scalar).utf8)
                }
            }
        }
        bytes.append(UInt8(ascii: "\""))
    }

    @inline(__always)
    private static func serializeUnicodeEscape(
        _ codeUnit: UInt32,
        into bytes: inout [UInt8]
    ) {

        func hexDigit(
            _ shift: UInt32
        ) -> UInt8 {
            let nibble = UInt8(truncatingIfNeeded: (codeUnit >> shift) & 0xF)
            return nibble < 10 ? 0x30 &+ nibble : 0x37 &+ nibble
        }

        bytes.append(0x5C)
        bytes.append(0x75)
        bytes.append(hexDigit(12))
        bytes.append(hexDigit(8))
        bytes.append(hexDigit(4))
        bytes.append(hexDigit(0))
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
