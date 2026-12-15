// JBird
// ObjectDecoder.swift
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
        let value = try value(forKey: key)
        @inline(__always)
        func nested() throws -> T {
            try nestedDecoder(
                for: value,
                forKey: key
            )
            .decode(type)
        }
        return try value.decodePrimitive(
            type,
            otherwise: nested
        )
    }

    func decodeIfPresent(
        _ type: Bool.Type,
        forKey key: Key
    ) throws -> Bool? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: Float.Type,
        forKey key: Key
    ) throws -> Float? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: Double.Type,
        forKey key: Key
    ) throws -> Double? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: Int.Type,
        forKey key: Key
    ) throws -> Int? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: Int8.Type,
        forKey key: Key
    ) throws -> Int8? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: Int16.Type,
        forKey key: Key
    ) throws -> Int16? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: Int32.Type,
        forKey key: Key
    ) throws -> Int32? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: Int64.Type,
        forKey key: Key
    ) throws -> Int64? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decodeIfPresent(
        _ type: Int128.Type,
        forKey key: Key
    ) throws -> Int128? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: UInt.Type,
        forKey key: Key
    ) throws -> UInt? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: UInt8.Type,
        forKey key: Key
    ) throws -> UInt8? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: UInt16.Type,
        forKey key: Key
    ) throws -> UInt16? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: UInt32.Type,
        forKey key: Key
    ) throws -> UInt32? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: UInt64.Type,
        forKey key: Key
    ) throws -> UInt64? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decodeIfPresent(
        _ type: UInt128.Type,
        forKey key: Key
    ) throws -> UInt128? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent(
        _ type: String.Type,
        forKey key: Key
    ) throws -> String? {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        return try value.decodePrimitive(type) {
            let nestedDecoder = InternalDecoder(
                storage: decoder.storage,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
                userInfo: decoder.userInfo,
                parent: decoder
            )
            return try nestedDecoder.decode(type)
        }
    }

    func decodeIfPresent<T>(
        _ type: T.Type,
        forKey key: Key
    ) throws -> T? where T: Decodable {
        guard let value = valueIfPresent(forKey: key),
              !value.isNull else {
            return nil
        }
        @inline(__always)
        func nested() throws -> T {
            try nestedDecoder(
                for: value,
                forKey: key
            )
            .decode(type)
        }
        return try value.decodePrimitive(
            type,
            otherwise: nested
        )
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

    @inline(never)
    private func nestedDecoder(
        for value: JSON,
        forKey key: Key
    ) -> InternalDecoder {
        InternalDecoder(
            storage: decoder.storage,
            value: value,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(key),
            userInfo: decoder.userInfo,
            parent: decoder
        )
    }

    @inline(__always)
    private func valueIfPresent(
        forKey key: Key
    ) -> JSON? {
        if let keyMapping {
            keyMapping[key.stringValue]
                .flatMap { objectKey in
                    object[objectKey]
                }
        } else {
            object[key.stringValue]
        }
    }

}
