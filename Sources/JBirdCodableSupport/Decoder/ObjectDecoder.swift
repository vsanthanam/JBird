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
struct ObjectDecoder<Key>: KeyedDecodingContainerProtocol where Key: CodingKey {

    // MARK: - Initializer

    init(
        decoder: InternalDecoder
    ) {
        self.decoder = decoder
    }

    // MARK: - KeyedDecodingContainerProtocol

    var codingPath: [any CodingKey] {
        decoder.codingPath
    }

    var allKeys: [Key] {
        decoder.keys().compactMap(Key.init(stringValue:))
    }

    func contains(
        _ key: Key
    ) -> Bool {
        decoder.value(for: key.stringValue) != nil
    }

    func decodeNil(
        forKey key: Key
    ) throws -> Bool {
        try document.isNull(at: value(forKey: key))
    }

    func decode(
        _ type: Bool.Type,
        forKey key: Key
    ) throws -> Bool {
        let index = try value(forKey: key)
        return try document.bool(at: index) ?? document.convert(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: Float.Type,
        forKey key: Key
    ) throws -> Float {
        let index = try value(forKey: key)
        return try document.number(at: index, type) ?? document.convertFloat(
            index,
            at: path(to: key)
        )
    }

    func decode(
        _ type: Double.Type,
        forKey key: Key
    ) throws -> Double {
        let index = try value(forKey: key)
        return try document.double(at: index) ?? document.convertDouble(
            index,
            at: path(to: key)
        )
    }

    func decode(
        _ type: Int.Type,
        forKey key: Key
    ) throws -> Int {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: Int8.Type,
        forKey key: Key
    ) throws -> Int8 {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: Int16.Type,
        forKey key: Key
    ) throws -> Int16 {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: Int32.Type,
        forKey key: Key
    ) throws -> Int32 {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: Int64.Type,
        forKey key: Key
    ) throws -> Int64 {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: Int128.Type,
        forKey key: Key
    ) throws -> Int128 {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: UInt.Type,
        forKey key: Key
    ) throws -> UInt {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: UInt8.Type,
        forKey key: Key
    ) throws -> UInt8 {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: UInt16.Type,
        forKey key: Key
    ) throws -> UInt16 {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: UInt32.Type,
        forKey key: Key
    ) throws -> UInt32 {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: UInt64.Type,
        forKey key: Key
    ) throws -> UInt64 {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: UInt128.Type,
        forKey key: Key
    ) throws -> UInt128 {
        let index = try value(forKey: key)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode(
        _ type: String.Type,
        forKey key: Key
    ) throws -> String {
        let index = try value(forKey: key)
        return try document.string(at: index) ?? document.convert(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decode<T>(
        _ type: T.Type,
        forKey key: Key
    ) throws -> T where T: Decodable {
        let index = try value(forKey: key)
        @inline(__always)
        func nested() throws -> T {
            try nestedDecoder(
                for: index,
                forKey: key
            )
            .decode(type)
        }
        return try document.decodePrimitive(
            type,
            at: index,
            otherwise: nested
        )
    }

    func decodeIfPresent(
        _ type: Bool.Type,
        forKey key: Key
    ) throws -> Bool? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.bool(at: index) ?? document.convert(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: Float.Type,
        forKey key: Key
    ) throws -> Float? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.number(at: index, type) ?? document.convertFloat(
            index,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: Double.Type,
        forKey key: Key
    ) throws -> Double? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.double(at: index) ?? document.convertDouble(
            index,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: Int.Type,
        forKey key: Key
    ) throws -> Int? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: Int8.Type,
        forKey key: Key
    ) throws -> Int8? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: Int16.Type,
        forKey key: Key
    ) throws -> Int16? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: Int32.Type,
        forKey key: Key
    ) throws -> Int32? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: Int64.Type,
        forKey key: Key
    ) throws -> Int64? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decodeIfPresent(
        _ type: Int128.Type,
        forKey key: Key
    ) throws -> Int128? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: UInt.Type,
        forKey key: Key
    ) throws -> UInt? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: UInt8.Type,
        forKey key: Key
    ) throws -> UInt8? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: UInt16.Type,
        forKey key: Key
    ) throws -> UInt16? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: UInt32.Type,
        forKey key: Key
    ) throws -> UInt32? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: UInt64.Type,
        forKey key: Key
    ) throws -> UInt64? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decodeIfPresent(
        _ type: UInt128.Type,
        forKey key: Key
    ) throws -> UInt128? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent(
        _ type: String.Type,
        forKey key: Key
    ) throws -> String? {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        return try document.string(at: index) ?? document.convert(
            index,
            to: type,
            at: path(to: key)
        )
    }

    func decodeIfPresent<T>(
        _ type: T.Type,
        forKey key: Key
    ) throws -> T? where T: Decodable {
        guard let index = valueIfPresent(forKey: key) else {
            return nil
        }
        @inline(__always)
        func nested() throws -> T {
            try nestedDecoder(
                for: index,
                forKey: key
            )
            .decode(type)
        }
        return try document.decodePrimitive(
            type,
            at: index,
            otherwise: nested
        )
    }

    func nestedContainer<NestedKey>(
        keyedBy type: NestedKey.Type,
        forKey key: Key
    ) throws -> KeyedDecodingContainer<NestedKey> where NestedKey: CodingKey {
        try nestedDecoder(
            for: value(forKey: key),
            forKey: key
        )
        .container(keyedBy: type)
    }

    func nestedUnkeyedContainer(
        forKey key: Key
    ) throws -> any UnkeyedDecodingContainer {
        try nestedDecoder(
            for: value(forKey: key),
            forKey: key
        )
        .unkeyedContainer()
    }

    func superDecoder() throws -> any Decoder {
        let index = decoder.value(forWritten: "super") ?? decoder.index
        return InternalDecoder(
            document: document,
            index: index,
            parent: decoder,
            key: SuperCodingKey()
        )
    }

    func superDecoder(
        forKey key: Key
    ) throws -> any Decoder {
        try nestedDecoder(
            for: value(forKey: key),
            forKey: key
        )
    }

    // MARK: - Private

    /// The decoder of the object, which is the only thing that the container has, so that it is cheap to copy. The container is copied
    /// every time that something is decoded from it.
    private let decoder: InternalDecoder

    private var document: Document {
        decoder.document
    }

    /// Find the value of a member.
    /// - Returns: The index of the node of the value.
    @inline(__always)
    private func value(
        forKey key: Key
    ) throws -> Int {
        guard let index = decoder.value(for: key.stringValue) else {
            throw notFound(key)
        }
        return index
    }

    /// Find the value of a member that an object does not have to have.
    /// - Returns: The index of the node of the value, or `nil` if the object does not have the key, or if the value is `null`.
    @inline(__always)
    private func valueIfPresent(
        forKey key: Key
    ) -> Int? {
        guard let index = decoder.value(for: key.stringValue),
              !document.isNull(at: index) else {
            return nil
        }
        return index
    }

    @inline(never)
    private func notFound(
        _ key: Key
    ) -> any Error {
        DecodingError.keyNotFound(
            key,
            .init(
                codingPath: path(to: key),
                debugDescription: "Couldn't find value for key '\(key.stringValue)'"
            )
        )
    }

    @inline(never)
    private func nestedDecoder(
        for index: Int,
        forKey key: Key
    ) -> InternalDecoder {
        InternalDecoder(
            document: document,
            index: index,
            parent: decoder,
            key: key
        )
    }

    private func path(
        to key: Key
    ) -> [any CodingKey] {
        decoder.codingPath + CollectionOfOne<any CodingKey>(key)
    }

}
