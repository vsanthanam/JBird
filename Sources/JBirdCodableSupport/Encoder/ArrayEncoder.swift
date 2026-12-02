// JBird
// ArrayEncoder.swift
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
final class ArrayEncoder: UnkeyedEncodingContainer {

    // MARK: - Initializers

    init(
        encoder: InternalEncoder,
        autoPopContainers: Bool,
    ) {
        self.encoder = encoder
        containerIndex = encoder.pushContainer([])
        self.autoPopContainers = autoPopContainers
    }

    init(
        encoder: InternalEncoder,
        reusing index: Int
    ) {
        self.encoder = encoder
        containerIndex = index
        autoPopContainers = false
    }

    // MARK: - API

    let containerIndex: Int

    // MARK: - UnkeyedEncodingContainer

    var codingPath: [any CodingKey] {
        encoder.codingPath
    }

    var count: Int {
        encoder.array(at: containerIndex).count
    }

    func encodeNil() throws {
        append(.null)
    }

    func encode(
        _ value: Bool
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: String
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: Double
    ) throws {
        try append(
            JSON.Encoder.encodeDouble(
                value,
                codingPath: codingPath
            )
        )
    }

    func encode(
        _ value: Float
    ) throws {
        try append(
            JSON.Encoder.encodeFloat(
                value,
                codingPath: codingPath
            )
        )
    }

    func encode(
        _ value: Int
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: Int8
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: Int16
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: Int32
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: Int64
    ) throws {
        append(JSON(value))
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func encode(
        _ value: Int128
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: UInt
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: UInt8
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: UInt16
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: UInt32
    ) throws {
        append(JSON(value))
    }

    func encode(
        _ value: UInt64
    ) throws {
        append(JSON(value))
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func encode(
        _ value: UInt128
    ) throws {
        append(JSON(value))
    }

    func encode<T>(
        _ value: T
    ) throws where T: Encodable {
        if let number = value as? JSON.Number,
           !number.isNonConformingFloatingPointValue {
            append(.number(number))
            return
        }
        let nestedEncoder = InternalEncoder(
            storage: encoder.storage,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(count)),
            userInfo: encoder.userInfo,
            autoPopContainers: false,
            onValueChange: nil
        )
        if let data = value as? Data {
            try JSON.Encoder.encodeData(
                data,
                to: nestedEncoder
            )
        } else if let date = value as? Date {
            try JSON.Encoder.encodeDate(
                date,
                to: nestedEncoder
            )
        } else if let url = value as? URL {
            try JSON.Encoder.encodeURL(
                url,
                to: nestedEncoder
            )
        } else if let decimal = value as? Decimal {
            try JSON.Encoder.encodeDecimal(
                decimal,
                to: nestedEncoder
            )
        } else {
            try value.encode(to: nestedEncoder)
        }
        let encoded = nestedEncoder.popContainer()
        append(encoded)
    }

    func nestedContainer<NestedKey>(
        keyedBy keyType: NestedKey.Type
    ) -> KeyedEncodingContainer<NestedKey> where NestedKey: CodingKey {
        let index = append(.object(JSON.Object()))
        let nestedEncoder = InternalEncoder(
            storage: encoder.storage,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
            userInfo: encoder.userInfo,
            autoPopContainers: true
        ) { [encoder, containerIndex] json in
            var array = encoder.array(at: containerIndex)
            array[index] = json
            encoder.store(
                container: .array(array),
                at: containerIndex
            )
        }
        let container = ObjectEncoder<NestedKey>(
            encoder: nestedEncoder,
            autoPopContainers: true
        )
        return KeyedEncodingContainer(container)
    }

    func nestedUnkeyedContainer() -> any UnkeyedEncodingContainer {
        let index = append(.array(JSON.Array()))
        let nestedEncoder = InternalEncoder(
            storage: encoder.storage,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
            userInfo: encoder.userInfo,
            autoPopContainers: true
        ) { [encoder, containerIndex] json in
            var array = encoder.array(at: containerIndex)
            array[index] = json
            encoder.store(
                container: .array(array),
                at: containerIndex
            )
        }
        return ArrayEncoder(
            encoder: nestedEncoder,
            autoPopContainers: true
        )
    }

    func superEncoder() -> any Encoder {
        let index = append(.null)
        return InternalEncoder(
            storage: encoder.storage,
            codingPath: codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(index)),
            userInfo: encoder.userInfo,
            autoPopContainers: true
        ) { [encoder, containerIndex] json in
            var array = encoder.array(at: containerIndex)
            array[index] = json
            encoder.store(
                container: .array(array),
                at: containerIndex
            )
        }
    }

    // MARK: - Private

    @discardableResult
    private func append(
        _ json: JSON
    ) -> Int {
        var array = encoder.array(at: containerIndex)
        array.append(json)
        encoder.store(
            container: .array(array),
            at: containerIndex
        )
        return array.index(before: array.endIndex)
    }

    private let encoder: InternalEncoder
    private let autoPopContainers: Bool

    // MARK: - Deinit

    deinit {
        if autoPopContainers {
            _ = encoder.popContainer()
        }
    }

}
