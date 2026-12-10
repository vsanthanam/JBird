// JBird
// ObjectDecoder.swift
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
final class ObjectDecoder<Key>: KeyedDecodingContainerProtocol where Key: CodingKey {

    // MARK: - Initializer

    init(
        decoder: InternalDecoder,
        object: JSON.Object
    ) {
        self.decoder = decoder
        self.object = object
        if case .useDefaultKeys = JSON.Decoder.decodingStrategy.unsafelyUnwrapped.keyDecodingStrategy {
            keyMapping = nil
        } else {
            var mapping: [String: JSON.Key] = [:]
            mapping.reserveCapacity(object.count)
            for key in object.keys {
                let decodedKey = JSON.Decoder.decodeKey(
                    path: decoder.codingPath,
                    key: key
                )
                mapping[decodedKey.stringValue] = key
            }
            keyMapping = mapping
        }
    }

    // MARK: - KeyedDecodingContainerProtocol

    var codingPath: [any CodingKey] {
        decoder.codingPath
    }

    var allKeys: [Key] {
        if let keyMapping {
            keyMapping.keys.compactMap(Key.init(stringValue:))
        } else {
            object.keys.compactMap(Key.init(stringValue:))
        }
    }

    func contains(
        _ key: Key
    ) -> Bool {
        if let keyMapping {
            keyMapping[key.stringValue] != nil
        } else {
            object[key.stringValue] != nil
        }
    }

    func decodeNil(
        forKey key: Key
    ) throws -> Bool {
        try value(forKey: key).isNull
    }

    func decode(
        _ type: Bool.Type,
        forKey key: Key
    ) throws -> Bool {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            let context = DecodingError.Context(
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                debugDescription: "Expected \(type) but found \(value.backingTypeDescription)",
                underlyingError: error
            )
            throw DecodingError.typeMismatch(
                type,
                context
            )
        }
    }

    func decode(
        _ type: Float.Type,
        forKey key: Key
    ) throws -> Float {
        let value = try value(forKey: key)
        do {
            return try value.decodeFloat()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Double.Type,
        forKey key: Key
    ) throws -> Double {
        let value = try value(forKey: key)
        do {
            return try value.decodeDouble()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Int.Type,
        forKey key: Key
    ) throws -> Int {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Int8.Type,
        forKey key: Key
    ) throws -> Int8 {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Int16.Type,
        forKey key: Key
    ) throws -> Int16 {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Int32.Type,
        forKey key: Key
    ) throws -> Int32 {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Int64.Type,
        forKey key: Key
    ) throws -> Int64 {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: Int128.Type,
        forKey key: Key
    ) throws -> Int128 {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: UInt.Type,
        forKey key: Key
    ) throws -> UInt {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: UInt8.Type,
        forKey key: Key
    ) throws -> UInt8 {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: UInt16.Type,
        forKey key: Key
    ) throws -> UInt16 {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: UInt32.Type,
        forKey key: Key
    ) throws -> UInt32 {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: UInt64.Type,
        forKey key: Key
    ) throws -> UInt64 {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: UInt128.Type,
        forKey key: Key
    ) throws -> UInt128 {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: String.Type,
        forKey key: Key
    ) throws -> String {
        let value = try value(forKey: key)
        do {
            return try value.convert()
        } catch {
            let context = DecodingError.Context(
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                debugDescription: "Expected \(type) but found \(value.backingTypeDescription)",
                underlyingError: error
            )
            throw DecodingError.typeMismatch(
                type,
                context
            )
        }
    }

    func decode<T>(
        _ type: T.Type,
        forKey key: Key
    ) throws -> T where T: Decodable {
        if let primitive = try decodePrimitive(
            type,
            forKey: key
        ) {
            return primitive
        }
        let value = try value(forKey: key)
        if type == JSON.Number.self,
           case let .number(number) = value {
            return unsafeBitCast(
                number,
                to: type
            )
        }
        if case let .array(array) = value,
           let primitives = JSON.decodeArrayPrimitives(
               type,
               from: array
           ) {
            return primitives
        }
        let nestedDecoder = InternalDecoder(
            storage: decoder.storage,
            value: value,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
            userInfo: decoder.userInfo,
            parent: decoder
        )
        switch ObjectIdentifier(type) {
        case ObjectIdentifier(Date.self):
            let date = try JSON.Decoder.decodeDate(decoder: nestedDecoder)
            return unsafeBitCast(
                date,
                to: type
            )
        case ObjectIdentifier(Data.self):
            let data = try JSON.Decoder.decodeData(decoder: nestedDecoder)
            return unsafeBitCast(
                data,
                to: type
            )
        case ObjectIdentifier(URL.self):
            let url = try JSON.Decoder.decodeURL(decoder: nestedDecoder)
            return unsafeBitCast(
                url,
                to: type
            )
        case ObjectIdentifier(Decimal.self):
            let decimal = try JSON.Decoder.decodeDecimal(decoder: nestedDecoder)
            return unsafeBitCast(
                decimal,
                to: type
            )
        default:
            return try T(from: nestedDecoder)
        }
    }

    func nestedContainer<NestedKey>(
        keyedBy type: NestedKey.Type,
        forKey key: Key
    ) throws -> KeyedDecodingContainer<NestedKey> where NestedKey: CodingKey {
        let value = try value(forKey: key)
        let nestedDecoder = InternalDecoder(
            storage: decoder.storage,
            value: value,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
            userInfo: decoder.userInfo,
            parent: decoder
        )
        return try nestedDecoder.container(keyedBy: type)
    }

    func nestedUnkeyedContainer(
        forKey key: Key
    ) throws -> any UnkeyedDecodingContainer {
        let value = try value(forKey: key)
        let nestedDecoder = InternalDecoder(
            storage: decoder.storage,
            value: value,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
            userInfo: decoder.userInfo,
            parent: decoder
        )
        return try nestedDecoder.unkeyedContainer()
    }

    func superDecoder() throws -> any Decoder {
        let value = object["super"] ?? .object(object)
        return InternalDecoder(
            storage: decoder.storage,
            value: value,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(SuperCodingKey()),
            userInfo: decoder.userInfo,
            parent: decoder
        )
    }

    func superDecoder(
        forKey key: Key
    ) throws -> any Decoder {
        let value = try value(forKey: key)
        return InternalDecoder(
            storage: decoder.storage,
            value: value,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
            userInfo: decoder.userInfo,
            parent: decoder
        )
    }

    // MARK: - Private

    private let decoder: InternalDecoder
    private let object: JSON.Object
    private let keyMapping: [String: JSON.Key]?

    @inline(__always)
    private func decodePrimitive<T>(
        _ type: T.Type,
        forKey key: Key
    ) throws -> T? {
        switch ObjectIdentifier(type) {
        case ObjectIdentifier(String.self):
            try unsafeBitCast(
                decode(
                    String.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(Int.self):
            try unsafeBitCast(
                decode(
                    Int.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(Double.self):
            try unsafeBitCast(
                decode(
                    Double.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(Bool.self):
            try unsafeBitCast(
                decode(
                    Bool.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(Float.self):
            try unsafeBitCast(
                decode(
                    Float.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(Int8.self):
            try unsafeBitCast(
                decode(
                    Int8.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(Int16.self):
            try unsafeBitCast(
                decode(
                    Int16.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(Int32.self):
            try unsafeBitCast(
                decode(
                    Int32.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(Int64.self):
            try unsafeBitCast(
                decode(
                    Int64.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(UInt.self):
            try unsafeBitCast(
                decode(
                    UInt.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(UInt8.self):
            try unsafeBitCast(
                decode(
                    UInt8.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(UInt16.self):
            try unsafeBitCast(
                decode(
                    UInt16.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(UInt32.self):
            try unsafeBitCast(
                decode(
                    UInt32.self,
                    forKey: key
                ),
                to: type
            )
        case ObjectIdentifier(UInt64.self):
            try unsafeBitCast(
                decode(
                    UInt64.self,
                    forKey: key
                ),
                to: type
            )
        default:
            nil
        }
    }

    private func value(
        forKey key: Key
    ) throws -> JSON {
        let value = if let keyMapping {
            keyMapping[key.stringValue]
                .flatMap { objectKey in
                    object[objectKey]
                }
        } else {
            object[key.stringValue]
        }
        guard let value else {
            throw DecodingError.keyNotFound(
                key,
                .init(
                    codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                    debugDescription: "Couldn't find value for key '\(key.stringValue)'"
                )
            )
        }
        return value
    }

}
