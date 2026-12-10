// JBird
// Decoder.swift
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
import JBirdCore

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON {

    /// An object that decodes JSON into a `Decodable`-conforming type.
    public final class Decoder: Sendable {

        // MARK: - Initializers

        /// Creates a new, reusable JSON decoder with the default formatting settings and decoding strategies.
        public init() {}

        // MARK: - API

        /// The values that determine how to decode a type’s coding keys from JSON keys.
        ///
        /// - Note: Key decoding strategies other than ``JSON/Decoder/KeyDecodingStrategy/useDefaultKeys`` may have a noticeable performance cost because those strategies may inspect and transform each key.
        public enum KeyDecodingStrategy: Sendable {

            /// A key decoding strategy that converts snake-case keys to camel-case keys.
            case convertFromSnakeCase

            /// A key decoding strategy that doesn’t change key names during decoding.
            ///
            /// This strategy is the strategy used if you don’t specify one.
            case useDefaultKeys

            /// A key decoding strategy defined by the closure you supply.
            case custom(@Sendable ([any CodingKey]) -> any CodingKey)
        }

        /// The strategies available for formatting dates when decoding them from JSON.
        public enum DateDecodingStrategy: Sendable {

            /// The strategy that uses formatting from the Date structure.
            case deferredToDate

            /// The strategy that formats dates according to the ISO 8601 standard.
            case iso8601

            /// The strategy that defers formatting settings to a supplied date formatter.
            case formatted(DateFormatter)

            /// The strategy that formats custom dates by calling a user-defined function.
            case custom(@Sendable (any Swift.Decoder) throws -> Date)

            /// The strategy that decodes dates in terms of milliseconds since midnight UTC on January 1st, 1970.
            case millisecondsSince1970

            /// The strategy that decodes dates in terms of seconds since midnight UTC on January 1st, 1970.
            case secondsSince1970
        }

        /// The strategies for decoding raw data.
        public enum DataDecodingStrategy: Sendable {

            /// The strategy that decodes data using Base 64 decoding.
            case base64

            /// The strategy that decodes data using a user-defined function.
            case custom(@Sendable (any Swift.Decoder) throws -> Data)

            /// The strategy that encodes data using the encoding specified by the data instance itself.
            case deferredToData
        }

        /// The strategies for encoding nonconforming floating-point numbers, also known as IEEE 754 exceptional values.
        ///
        /// The IEEE 754 floating-point specification defines exceptional values, which include infinity and nan.
        public enum NonConformingFloatDecodingStrategy: Sendable {

            /// The strategy that decodes exceptional floating-point values from a specified string representation.
            case convertFromString(positiveInfinity: String = "Infinity", negativeInfinity: String = "-Infinity", nan: String = "NaN")

            /// The strategy that throws an error upon decoding an exceptional floating-point value.
            case `throw`
        }

        /// A dictionary you use to customize the decoding process by providing contextual information.
        public var userInfo: [CodingUserInfoKey: any Sendable] {
            get {
                _userInfo.withLock { value in
                    value
                }
            }
            set {
                _userInfo.withLock { value in
                    value = newValue
                }
            }
        }

        /// A value that determines how to decode a type’s coding keys from JSON keys.
        public var keyDecodingStrategy: KeyDecodingStrategy {
            get {
                _keyDecodingStrategy.withLock { value in
                    value
                }
            }
            set {
                _keyDecodingStrategy.withLock { value in
                    value = newValue
                }
            }
        }

        /// The strategy used when decoding dates from part of a JSON object.
        ///
        /// The default strategy is ``JSON/Decoder/DateDecodingStrategy/deferredToDate``.
        public var dateDecodingStrategy: DateDecodingStrategy {
            get {
                _dateDecodingStrategy.withLock { value in
                    value
                }
            }
            set {
                _dateDecodingStrategy.withLock { value in
                    value = newValue
                }
            }
        }

        /// The strategy that a decoder uses to decode raw data.
        ///
        /// The default strategy is ``JSON/Decoder/DataDecodingStrategy/base64``.
        public var dataDecodingStrategy: DataDecodingStrategy {
            get {
                _dataDecodingStrategy.withLock { value in
                    value
                }
            }
            set {
                _dataDecodingStrategy.withLock { value in
                    value = newValue
                }
            }
        }

        /// The strategy used by a decoder when it encounters exceptional floating-point values.
        ///
        /// The default strategy is ``JSON/Decoder/NonConformingFloatDecodingStrategy/throw``.
        public var nonConformingFloatDecodingStrategy: NonConformingFloatDecodingStrategy {
            get {
                _nonConformingFloatDecodingStrategy.withLock { value in
                    value
                }
            }
            set {
                _nonConformingFloatDecodingStrategy.withLock { value in
                    value = newValue
                }
            }
        }

        /// Decode a JSON payload into a `Decodable` type
        /// - Parameters:
        ///   - type: The type to decode into
        ///   - data: The payload to decode
        /// - Returns: An instance of the decoded type, based on the provided payload
        public func decode<T>(
            _ type: T.Type = T.self,
            from data: Data
        ) throws -> T where T: Decodable {
            try snapshotStrategy {
                let json = try JSON.value(
                    for: data,
                    options: [.fragmentsAllowed, .allowByteOrderMark]
                )
                if type == JSON.Number.self,
                   case let .number(number) = json {
                    return unsafeBitCast(
                        number,
                        to: type
                    )
                }
                if case let .array(array) = json,
                   let primitives = JSON.decodeArrayPrimitives(
                       type,
                       from: array
                   ) {
                    return primitives
                }
                let decoder = InternalDecoder.root(
                    for: json,
                    userInfo: userInfo
                )
                if type == Date.self {
                    let date = try Decoder.decodeDate(decoder: decoder)
                    return unsafeBitCast(
                        date,
                        to: type
                    )
                } else if type == Data.self {
                    let data = try Decoder.decodeData(decoder: decoder)
                    return unsafeBitCast(
                        data,
                        to: type
                    )
                } else if type == URL.self {
                    let url = try Decoder.decodeURL(decoder: decoder)
                    return unsafeBitCast(
                        url,
                        to: type
                    )
                } else if type == Decimal.self {
                    let decimal = try Decoder.decodeDecimal(decoder: decoder)
                    return unsafeBitCast(
                        decimal,
                        to: type
                    )
                } else {
                    return try T(from: decoder)
                }
            }
        }

        /// Decode a JSON payload into a `DecodableWithConfiguration` type with a decoding configuration
        /// - Parameters:
        ///   - type: The type to decode into
        ///   - data: The payload to decode
        ///   - configuration: A decoding configuration provider
        /// - Returns: An instance of the decoded type, based on the provided payload
        public func decode<T>(
            _ type: T.Type,
            from data: Data,
            configuration: T.DecodingConfiguration
        ) throws -> T where T: DecodableWithConfiguration {
            try snapshotStrategy {
                let json = try JSON.value(
                    for: data,
                    options: [.fragmentsAllowed, .allowByteOrderMark]
                )
                let decoder = InternalDecoder.root(
                    for: json,
                    userInfo: userInfo
                )
                return try T(
                    from: decoder,
                    configuration: configuration
                )
            }
        }

        /// Decode a JSON payload into a `DecodableWithConfiguration` type with a decoding configuration provider.
        /// - Parameters:
        ///   - type: The type to decode into
        ///   - data: The payload to decode
        ///   - configuration: A decoding configuration provider
        /// - Returns: An instance of the decoded type, based on the provided payload
        public func decode<T, C>(
            _ type: T.Type,
            from data: Data,
            configuration: C.Type
        ) throws -> T where T: DecodableWithConfiguration, C: DecodingConfigurationProviding, T.DecodingConfiguration == C.DecodingConfiguration {
            try snapshotStrategy {
                let json = try JSON.value(
                    for: data,
                    options: [.fragmentsAllowed, .allowByteOrderMark]
                )
                let decoder = InternalDecoder.root(
                    for: json,
                    userInfo: userInfo
                )
                return try T(
                    from: decoder,
                    configuration: configuration.decodingConfiguration
                )
            }
        }

        // MARK: - Private

        struct DecodingStrategy {
            let keyDecodingStrategy: KeyDecodingStrategy
            let dateDecodingStrategy: DateDecodingStrategy
            let dataDecodingStrategy: DataDecodingStrategy
            let nonConformingFloatDecodingStrategy: NonConformingFloatDecodingStrategy
        }

        @TaskLocal
        static var decodingStrategy: DecodingStrategy? = nil

        private func snapshotStrategy<T>(
            _ fn: () throws -> T
        ) rethrows -> T {
            let decodingStrategy = DecodingStrategy(
                keyDecodingStrategy: keyDecodingStrategy,
                dateDecodingStrategy: dateDecodingStrategy,
                dataDecodingStrategy: dataDecodingStrategy,
                nonConformingFloatDecodingStrategy: nonConformingFloatDecodingStrategy
            )
            return try Decoder.$decodingStrategy.withValue(decodingStrategy) {
                try fn()
            }
        }

        private let _userInfo = CompatibilityMutex<[CodingUserInfoKey: any Sendable]>([:])
        private let _keyDecodingStrategy = CompatibilityMutex<KeyDecodingStrategy>(.useDefaultKeys)
        private let _dateDecodingStrategy = CompatibilityMutex<DateDecodingStrategy>(.deferredToDate)
        private let _dataDecodingStrategy = CompatibilityMutex<DataDecodingStrategy>(.base64)
        private let _nonConformingFloatDecodingStrategy = CompatibilityMutex<NonConformingFloatDecodingStrategy>(.throw)

        static func decodeKey(
            path: [any CodingKey],
            key: JSON.Key
        ) -> any CodingKey {
            switch decodingStrategy.unsafelyUnwrapped.keyDecodingStrategy {
            case .useDefaultKeys:
                return ObjectCodingKey(key)
            case .convertFromSnakeCase:
                return CamelCaseCodingKey(key)
            case let .custom(fn):
                let codingKey = ObjectCodingKey(key)
                let path = path + CollectionOfOne<any CodingKey>(codingKey)
                return fn(path)
            }
        }

        static func decodeDate(
            decoder: any Swift.Decoder
        ) throws -> Date {
            switch decodingStrategy.unsafelyUnwrapped.dateDecodingStrategy {
            case .deferredToDate:
                return try Date(from: decoder)
            case .iso8601:
                let str = try String(from: decoder)
                let formatter = ISO8601DateFormatter()
                guard let date = formatter.date(from: str) else {
                    throw DecodingError.dataCorrupted(
                        .init(
                            codingPath: decoder.codingPath,
                            debugDescription: "Couldn't decode date using ISO8601 decoding strategy."
                        )
                    )
                }
                return date
            case let .formatted(formatter):
                let str = try String(from: decoder)
                guard let date = formatter.date(from: str) else {
                    throw DecodingError.dataCorrupted(
                        .init(
                            codingPath: decoder.codingPath,
                            debugDescription: "Couldn't decode date using date formatter decoding strategy."
                        )
                    )
                }
                return date
            case let .custom(fn):
                do {
                    return try fn(decoder)
                } catch let error as DecodingError {
                    throw error
                } catch {
                    throw DecodingError.dataCorrupted(
                        .init(
                            codingPath: decoder.codingPath,
                            debugDescription: "Couldn't decode date using custom decoding strategy.",
                            underlyingError: error
                        )
                    )
                }
            case .secondsSince1970:
                let interval = try TimeInterval(from: decoder)
                return Date(timeIntervalSince1970: interval)
            case .millisecondsSince1970:
                let interval = try TimeInterval(from: decoder) / 1000.0
                return Date(timeIntervalSince1970: interval)
            }
        }

        static func decodeData(
            decoder: any Swift.Decoder
        ) throws -> Data {
            switch decodingStrategy.unsafelyUnwrapped.dataDecodingStrategy {
            case .base64:
                let str = try String(from: decoder)
                guard let data = Data(base64Encoded: str) else {
                    throw DecodingError.dataCorrupted(
                        .init(
                            codingPath: decoder.codingPath,
                            debugDescription: "Couldn't decode data using base64 decoding strategy."
                        )
                    )
                }
                return data
            case let .custom(fn):
                do {
                    return try fn(decoder)
                } catch let error as DecodingError {
                    throw error
                } catch {
                    throw DecodingError.dataCorrupted(
                        .init(
                            codingPath: decoder.codingPath,
                            debugDescription: "Couldn't decode data using custom decoding strategy.",
                            underlyingError: error
                        )
                    )
                }
            case .deferredToData:
                return try Data(from: decoder)
            }
        }

        static func decodeURL(
            decoder: any Swift.Decoder
        ) throws -> URL {
            // Apple's `JSONDecoder` special-cases `URL.self`
            // alongside `Date`, `Data`, and `Decimal` — read a single JSON
            // string and construct the URL via `URL(string:)`, bypassing
            // `URL.init(from:)` (which expects a keyed `relative`/`base`
            // container).
            //
            // swift-foundation reference (pinned to commit
            // 8a3e5c98e4673c28c5ce63d010b1a0ee91a9edf2):
            // https://github.com/swiftlang/swift-foundation/blob/8a3e5c98e4673c28c5ce63d010b1a0ee91a9edf2/Sources/FoundationEssentials/JSON/JSONDecoder.swift#L666-L668
            // https://github.com/swiftlang/swift-foundation/blob/8a3e5c98e4673c28c5ce63d010b1a0ee91a9edf2/Sources/FoundationEssentials/JSON/JSONDecoder.swift#L766-L775
            let str = try String(from: decoder)
            guard let url = URL(string: str) else {
                throw DecodingError.dataCorrupted(
                    .init(
                        codingPath: decoder.codingPath,
                        debugDescription: "Invalid URL string."
                    )
                )
            }
            return url
        }

        static func decodeDecimal(
            decoder: InternalDecoder
        ) throws -> Decimal {
            // Apple's `JSONDecoder` special-cases
            // `Decimal.self` alongside `Date`, `Data`, and `URL` — read the
            // JSON number and construct a `Decimal`, bypassing
            // `Decimal.init(from:)` (which would otherwise decode the keyed
            // exponent/mantissa form `Decimal` writes via its own
            // `encode(to:)`).
            //
            // swift-foundation reference (pinned to commit
            // 8a3e5c98e4673c28c5ce63d010b1a0ee91a9edf2):
            // https://github.com/swiftlang/swift-foundation/blob/8a3e5c98e4673c28c5ce63d010b1a0ee91a9edf2/Sources/FoundationEssentials/JSON/JSONDecoder.swift#L669-L671
            // https://github.com/swiftlang/swift-foundation/blob/8a3e5c98e4673c28c5ce63d010b1a0ee91a9edf2/Sources/FoundationEssentials/JSON/JSONDecoder.swift#L777-L820
            let number: JSON.Number = if case let .number(value) = decoder.value {
                value
            } else {
                try JSON.Number(decoder.singleValueContainer().decode(Double.self))
            }
            do {
                return try number.convert()
            } catch {
                throw DecodingError.numberMismatch(
                    Decimal.self,
                    value: .number(number),
                    codingPath: decoder.codingPath,
                    underlyingError: error
                )
            }
        }

    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON {

    func decodeDouble() throws -> Double {
        switch JSON.Decoder.decodingStrategy.unsafelyUnwrapped.nonConformingFloatDecodingStrategy {
        case .throw:
            return try convert()
        case let .convertFromString(positiveInfinity, negativeInfinity, nan):
            do {
                return try convert()
            } catch {
                guard case let .string(str) = self else {
                    throw error
                }
                switch str {
                case nan:
                    return .nan
                case positiveInfinity:
                    return .infinity
                case negativeInfinity:
                    return -.infinity
                default:
                    throw error
                }
            }
        }
    }

    func decodeFloat() throws -> Float {
        switch JSON.Decoder.decodingStrategy.unsafelyUnwrapped.nonConformingFloatDecodingStrategy {
        case .throw:
            return try convert()
        case let .convertFromString(positiveInfinity, negativeInfinity, nan):
            do {
                return try convert()
            } catch {
                guard case let .string(str) = self else {
                    throw error
                }
                switch str {
                case nan:
                    return .nan
                case positiveInfinity:
                    return .infinity
                case negativeInfinity:
                    return -.infinity
                default:
                    throw error
                }
            }
        }
    }

    @inline(__always)
    static func decodeArrayPrimitives<T>(
        _ type: T.Type,
        from array: JSON.Array
    ) -> T? {
        switch ObjectIdentifier(type) {
        case ObjectIdentifier([String].self):
            primitives(
                of: String.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([Int].self):
            primitives(
                of: Int.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([Double].self):
            primitives(
                of: Double.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([Bool].self):
            primitives(
                of: Bool.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([Float].self):
            primitives(
                of: Float.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([Int8].self):
            primitives(
                of: Int8.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([Int16].self):
            primitives(
                of: Int16.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([Int32].self):
            primitives(
                of: Int32.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([Int64].self):
            primitives(
                of: Int64.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([UInt].self):
            primitives(
                of: UInt.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([UInt8].self):
            primitives(
                of: UInt8.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([UInt16].self):
            primitives(
                of: UInt16.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([UInt32].self):
            primitives(
                of: UInt32.self,
                from: array,
                as: type
            )
        case ObjectIdentifier([UInt64].self):
            primitives(
                of: UInt64.self,
                from: array,
                as: type
            )
        default:
            nil
        }
    }

    @inline(__always)
    private static func primitives<Element, T>(
        of elementType: Element.Type,
        from array: JSON.Array,
        as type: T.Type
    ) -> T? where Element: JSONInitializable {
        guard let elements = elements(
            of: elementType,
            from: array
        ) else {
            return nil
        }
        return unsafeBitCast(
            elements,
            to: type
        )
    }

    private static func elements<Element>(
        of type: Element.Type,
        from array: JSON.Array
    ) -> [Element]? where Element: JSONInitializable {
        var elements: [Element] = []
        elements.reserveCapacity(array.count)
        for value in array {
            guard let element = try? value.convert(into: type) else {
                return nil
            }
            elements.append(element)
        }
        return elements
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension DecodingError {

    static func numberMismatch(
        _ type: any Any.Type,
        value: JSON,
        codingPath: [any CodingKey],
        underlyingError: any Error
    ) -> DecodingError {
        if case let .number(number) = value {
            .dataCorrupted(
                .init(
                    codingPath: codingPath,
                    debugDescription: "Parsed JSON number <\(number)> does not fit in \(type).",
                    underlyingError: underlyingError
                )
            )
        } else {
            .typeMismatch(
                type,
                .init(
                    codingPath: codingPath,
                    debugDescription: "Expected \(type) but found \(value.backingTypeDescription)",
                    underlyingError: underlyingError
                )
            )
        }
    }

}
