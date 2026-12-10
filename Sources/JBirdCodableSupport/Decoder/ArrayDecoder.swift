// JBird
// ArrayDecoder.swift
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
final class ArrayDecoder: UnkeyedDecodingContainer {

    // MARK: - Initializers

    init(
        decoder: InternalDecoder,
        array: JSON.Array
    ) {
        self.decoder = decoder
        self.array = array
    }

    // MARK: - UnkeyedDecodingContainer

    var count: Int? {
        array.count
    }

    var isAtEnd: Bool {
        currentIndex >= (count ?? 0)
    }

    var currentIndex: Int = 0

    var codingPath: [any CodingKey] {
        decoder.codingPath
    }

    func decodeNil() throws -> Bool {
        guard currentIndex < (count ?? 0) else {
            let context = DecodingError.Context(
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(currentIndex)),
                debugDescription: "Unkeyed container is at end."
            )
            throw DecodingError.valueNotFound(Any?.self, context)
        }

        let value = array[currentIndex]

        if value.isNull {
            currentIndex += 1
            return true
        } else {
            return false
        }
    }

    func decode(
        _ type: Bool.Type
    ) throws -> Bool {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            let context = DecodingError.Context(
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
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
        _ type: Float.Type
    ) throws -> Float {
        let (value, index) = try next(type)
        do {
            return try value.decodeFloat()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Double.Type
    ) throws -> Double {
        let (value, index) = try next(type)
        do {
            return try value.decodeDouble()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Int.Type
    ) throws -> Int {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Int8.Type
    ) throws -> Int8 {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Int16.Type
    ) throws -> Int16 {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Int32.Type
    ) throws -> Int32 {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: Int64.Type
    ) throws -> Int64 {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: Int128.Type
    ) throws -> Int128 {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: UInt.Type
    ) throws -> UInt {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: UInt8.Type
    ) throws -> UInt8 {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: UInt16.Type
    ) throws -> UInt16 {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: UInt32.Type
    ) throws -> UInt32 {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: UInt64.Type
    ) throws -> UInt64 {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: UInt128.Type
    ) throws -> UInt128 {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
                underlyingError: error
            )
        }
    }

    func decode(
        _ type: String.Type
    ) throws -> String {
        let (value, index) = try next(type)
        do {
            return try value.convert()
        } catch {
            let context = DecodingError.Context(
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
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
        _ type: T.Type
    ) throws -> T where T: Decodable {
        if let primitive = try decodePrimitive(type) {
            return primitive
        }
        let (value, index) = try next(type)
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
            codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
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
        keyedBy type: NestedKey.Type
    ) throws -> KeyedDecodingContainer<NestedKey> where NestedKey: CodingKey {
        let (value, index) = try next(JSON.self)
        let nestedDecoder = InternalDecoder(
            storage: decoder.storage,
            value: value,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
            userInfo: decoder.userInfo,
            parent: decoder
        )
        return try nestedDecoder.container(keyedBy: type)
    }

    func nestedUnkeyedContainer() throws -> any UnkeyedDecodingContainer {
        let (value, index) = try next(JSON.self)

        let nestedDecoder = InternalDecoder(
            storage: decoder.storage,
            value: value,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
            userInfo: decoder.userInfo,
            parent: decoder
        )

        return try nestedDecoder.unkeyedContainer()
    }

    func superDecoder() throws -> any Decoder {
        let (value, index) = try next(JSON.self)
        return InternalDecoder(
            storage: decoder.storage,
            value: value,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
            userInfo: decoder.userInfo,
            parent: decoder
        )
    }

    // MARK: - Private

    @inline(__always)
    private func decodePrimitive<T>(
        _ type: T.Type
    ) throws -> T? {
        switch ObjectIdentifier(type) {
        case ObjectIdentifier(String.self):
            try unsafeBitCast(
                decode(String.self),
                to: type
            )
        case ObjectIdentifier(Int.self):
            try unsafeBitCast(
                decode(Int.self),
                to: type
            )
        case ObjectIdentifier(Double.self):
            try unsafeBitCast(
                decode(Double.self),
                to: type
            )
        case ObjectIdentifier(Bool.self):
            try unsafeBitCast(
                decode(Bool.self),
                to: type
            )
        case ObjectIdentifier(Float.self):
            try unsafeBitCast(
                decode(Float.self),
                to: type
            )
        case ObjectIdentifier(Int8.self):
            try unsafeBitCast(
                decode(Int8.self),
                to: type
            )
        case ObjectIdentifier(Int16.self):
            try unsafeBitCast(
                decode(Int16.self),
                to: type
            )
        case ObjectIdentifier(Int32.self):
            try unsafeBitCast(
                decode(Int32.self),
                to: type
            )
        case ObjectIdentifier(Int64.self):
            try unsafeBitCast(
                decode(Int64.self),
                to: type
            )
        case ObjectIdentifier(UInt.self):
            try unsafeBitCast(
                decode(UInt.self),
                to: type
            )
        case ObjectIdentifier(UInt8.self):
            try unsafeBitCast(
                decode(UInt8.self),
                to: type
            )
        case ObjectIdentifier(UInt16.self):
            try unsafeBitCast(
                decode(UInt16.self),
                to: type
            )
        case ObjectIdentifier(UInt32.self):
            try unsafeBitCast(
                decode(UInt32.self),
                to: type
            )
        case ObjectIdentifier(UInt64.self):
            try unsafeBitCast(
                decode(UInt64.self),
                to: type
            )
        default:
            nil
        }
    }

    private func next<T>(
        _ type: T.Type = T.self
    ) throws -> (JSON, Int) {
        guard !isAtEnd else {
            let context = DecodingError.Context(
                codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(currentIndex)),
                debugDescription: "Couldn't find value"
            )
            throw DecodingError.valueNotFound(type, context)
        }
        let value = array[currentIndex]
        defer {
            currentIndex += 1
        }
        return (value, currentIndex)
    }

    private let decoder: InternalDecoder
    private let array: JSON.Array

}
