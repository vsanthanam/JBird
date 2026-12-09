// JBird
// Number.swift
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

    /// A JSON number
    ///
    /// A `Number` holds the exact decimal value it was created from, at any length.
    /// Numbers parsed from JSON keep every digit they were written with, and are serialized with those same digits.
    public struct Number: Equatable, Hashable, Sendable, ExpressibleByIntegerLiteral, ExpressibleByFloatLiteral, CustomStringConvertible, LosslessStringConvertible, Codable {

        // MARK: - Initializers

        /// Create a JSON number from a ``JSONNumberConvertible`` type
        /// - Parameter convertible: An instance of the type to convert to a JSON number
        public init<T>(
            _ convertible: borrowing T
        ) where T: JSONNumberConvertible & ~Copyable & ~Escapable {
            self = convertible.jsonNumber
        }

        // MARK: - API

        /// Whether or not the number is written as an integer
        ///
        /// A number is an integer when it has no fraction and no exponent, regardless of its magnitude.
        /// A number with a whole value that is written with a fraction or an exponent, such as `1.0` or `1e2`, is not an integer.
        public var isInteger: Bool {
            switch storage {
            case .int, .uint:
                true
            case .double, .decimal:
                false
            case let .text(text):
                !text.contains { $0 == .decimalPoint || $0 | .lowercaseBit == .lowercaseE }
            }
        }

        /// Whether or not the number is written with a fraction or an exponent
        public var isFloatingPoint: Bool {
            !isInteger
        }

        /// Whether or not the number represents a finite value
        public var isFinite: Bool {
            switch storage {
            case let .double(value):
                value.isFinite
            case .int, .uint, .decimal, .text:
                true
            }
        }

        /// Whether or not the number represents an infinite value
        public var isInfinite: Bool {
            switch storage {
            case let .double(value):
                value.isInfinite
            case .int, .uint, .decimal, .text:
                false
            }
        }

        /// Whether or not the number is NaN (not a number)
        public var isNaN: Bool {
            switch storage {
            case let .double(value):
                value.isNaN
            case .int, .uint, .decimal, .text:
                false
            }
        }

        /// A number representing zero (`0`)
        public static let zero: Number = 0

        /// A NaN ("not a number") floating point value
        public static let nan: Number = .init(Double.nan)

        /// An infinite floating point value
        public static let infinity: Number = .init(Double.infinity)

        /// Whether or not the number is a non-conforming floating point values, such as `NaN`
        ///
        /// JSON numbers cannot legally be non-conforming floating point values.
        /// When serialized these values need to be removed or altered.
        ///
        /// For more information, see ``JSON/SerializationOptions/allowNonConformingFloatingPointValues``.
        public var isNonConformingFloatingPointValue: Bool {
            isInfinite || isNaN
        }

        /// The untyped representation of the JSON literal
        ///
        /// This conversion never fails, but it can lose precision.
        /// A number that is too large or too small for a `Double` becomes an infinite value or zero.
        /// Use ``convert(into:)`` to convert a number without losing precision.
        ///
        /// - Returns: An `AnyHashable` containing an `Int` if the number is an integer that fits in an `Int`, or otherwise the nearest `Double`.
        public func unboxed() -> AnyHashable {
            if case let .double(value) = storage {
                return value
            }
            if isInteger,
               let value = exactInteger(Int.self) {
                return value
            }
            return nearestDouble
        }

        /// Convert the JSON number into a ``JSONNumberInitializable`` type
        /// - Parameter type: The type to convert into
        /// - Returns: The converted value
        /// - Throws: An error, if the JSON number cannot be converted into the provided type
        public func convert<T>(
            into type: T.Type = T.self
        ) throws -> T where T: JSONNumberInitializable & ~Copyable {
            try T(jsonNumber: self)
        }

        // MARK: - ExpressibleByIntegerLiteral

        /// The type used to create a number from an integer literal.
        public typealias IntegerLiteralType = Int

        /// Creates a number from an integer literal.
        /// - Parameter value: The integer literal value.
        public init(
            integerLiteral value: IntegerLiteralType
        ) {
            self.init(.int(Int64(value)))
        }

        // MARK: - ExpressibleByFloatLiteral

        /// The type used to create a number from a floating-point literal.
        public typealias FloatLiteralType = Double

        /// Creates a number from a floating-point literal.
        /// - Parameter value: The floating-point literal value.
        public init(
            floatLiteral value: FloatLiteralType
        ) {
            self.init(.double(value))
        }

        // MARK: - Equatable

        public static func == (lhs: Number, rhs: Number) -> Bool {
            switch (lhs.storage, rhs.storage) {
            case let (.int(lhs), .int(rhs)):
                lhs == rhs
            case let (.uint(lhs), .uint(rhs)):
                lhs == rhs
            case (.int, .uint), (.uint, .int):
                false
            case let (.double(lhs), .double(rhs)):
                lhs == rhs
            case let (.double(double), _):
                rhs.isEqual(to: double)
            case let (_, .double(double)):
                lhs.isEqual(to: double)
            default:
                lhs.exact == rhs.exact
            }
        }

        // MARK: - Hashable

        public func hash(
            into hasher: inout Hasher
        ) {
            let value = nearestDouble
            hasher.combine(value == 0 ? 0 : value)
        }

        // MARK: - CustomStringConvertible

        /// A textual representation of the number, matching its serialized JSON form.
        public var description: String {
            switch storage {
            case let .int(value):
                return value.description
            case let .uint(value):
                return value.description
            case let .double(value):
                return value.isNaN ? "nan" : value.description
            case let .decimal(significand, exponent, isNegative):
                var bytes = [UInt8]()
                Number.format(
                    significand: significand,
                    exponent: exponent,
                    isNegative: isNegative,
                    truncatingWholeValues: false,
                    into: &bytes
                )
                return String(decoding: bytes, as: UTF8.self)
            case let .text(text):
                return String(decoding: text, as: UTF8.self)
            }
        }

        // MARK: - LosslessStringConvertible

        /// Creates a number from its textual representation.
        ///
        /// Use this initializer to create a number with more precision than the standard library's numeric types can hold.
        /// The number keeps every digit of `description`.
        ///
        /// - Parameter description: A number written in JSON's number syntax, or one of `nan`, `inf`, or `-inf`.
        public init?(
            _ description: String
        ) {
            var description = description
            let number = description.withUTF8 { bytes in
                unsafe Number(token: bytes)
            }
            if let number {
                self = number
            } else {
                switch description {
                case "nan":
                    self.init(.double(.nan))
                case "inf":
                    self.init(.double(.infinity))
                case "-inf":
                    self.init(.double(-.infinity))
                default:
                    return nil
                }
            }
        }

        // MARK: - Encodable

        public func encode(
            to encoder: any Encoder
        ) throws {
            var container = encoder.singleValueContainer()
            switch storage {
            case let .int(value):
                try container.encode(value)
            case let .uint(value):
                try container.encode(value)
            case let .double(value):
                try container.encode(value)
            case .decimal, .text:
                if #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *),
                   isInteger {
                    if let value = exactInteger(Int128.self) {
                        try container.encode(value)
                        return
                    } else if let value = exactInteger(UInt128.self) {
                        try container.encode(value)
                        return
                    }
                }
                guard let value = try? Double(jsonNumber: self) else {
                    throw EncodingError.invalidValue(
                        self,
                        .init(
                            codingPath: encoder.codingPath,
                            debugDescription: "JSON number <\(description)> does not fit in Double"
                        )
                    )
                }
                try container.encode(value)
            }
        }

        // MARK: - Decodable

        public init(
            from decoder: any Decoder
        ) throws {
            let container = try decoder.singleValueContainer()
            if let value = try? container.decode(Int64.self) {
                self.init(.int(value))
            } else if let value = try? container.decode(UInt64.self) {
                self.init(integer: value)
            } else if #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *),
                      let value = try? container.decode(Int128.self) {
                self.init(integer: value)
            } else if #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *),
                      let value = try? container.decode(UInt128.self) {
                self.init(integer: value)
            } else if let value = try? container.decode(Double.self) {
                self.init(.double(value))
            } else {
                throw DecodingError.typeMismatch(
                    Number.self,
                    .init(
                        codingPath: decoder.codingPath,
                        debugDescription: "Malformed JSON Number"
                    )
                )
            }
        }

        // MARK: - Private

        init(_ storage: Storage) {
            self.storage = storage
        }

        init(
            integer: some BinaryInteger
        ) {
            if let value = Int64(exactly: integer) {
                self.init(.int(value))
            } else if let value = UInt64(exactly: integer) {
                self.init(.uint(value))
            } else {
                self.init(.text(Swift.Array(integer.description.utf8)))
            }
        }

        enum Storage: Sendable {
            case int(Int64)
            case uint(UInt64)
            case double(Double)
            case decimal(significand: UInt64, exponent: Int32, isNegative: Bool)
            case text([UInt8])
        }

        let storage: Storage

        var negated: Number {
            switch storage {
            case let .int(value):
                if value == .min {
                    return Number(.uint(value.magnitude))
                }
                return Number(.int(-value))
            case let .uint(value):
                if value == Int64.min.magnitude {
                    return Number(.int(.min))
                }
                return Number(.text([.minus] + value.description.utf8))
            case let .double(value):
                return Number(.double(-value))
            case let .decimal(significand, exponent, isNegative):
                return Number(
                    .decimal(
                        significand: significand,
                        exponent: exponent,
                        isNegative: !isNegative
                    )
                )
            case let .text(text):
                let negated = text.first == .minus ? Swift.Array(text.dropFirst()) : [.minus] + text
                #if compiler(>=6.4)
                    return negated.withUnsafeBufferPointer { bytes in
                        unsafe Number(token: bytes).unsafelyUnwrapped
                    }
                #else
                    return unsafe negated.withUnsafeBufferPointer { bytes in
                        unsafe Number(token: bytes).unsafelyUnwrapped
                    }
                #endif
            }
        }

        var nearestDouble: Double {
            switch storage {
            case let .int(value):
                return Double(value)
            case let .uint(value):
                return Double(value)
            case let .double(value):
                return value
            case let .decimal(significand, exponent, isNegative):
                let magnitude = decimal_to_double(significand, Int(exponent))
                return isNegative ? -magnitude : magnitude
            case .text:
                return unsafe exact.unsafelyUnwrapped.nearestDouble
            }
        }

        func exactInteger<T>(
            _ type: T.Type = T.self
        ) -> T? where T: FixedWidthInteger {
            switch storage {
            case let .int(value):
                T(exactly: value)
            case let .uint(value):
                T(exactly: value)
            case .double,
                 .decimal,
                 .text:
                exact?.integer(T.self)
            }
        }

        private func isEqual(
            to double: Double
        ) -> Bool {
            guard double.isFinite,
                  nearestDouble == double else {
                return false
            }
            return exact == Number(.double(double)).exact
        }

    }

}

/// Returns the additive inverse of a JSON number.
/// - Parameter number: The number to negate.
/// - Returns: A number with the same magnitude and the opposite sign.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
public prefix func - (_ number: JSON.Number) -> JSON.Number {
    number.negated
}
