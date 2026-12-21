// JBird
// BufferObjectEncoder.swift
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
struct BufferObjectEncoder<Key>: KeyedEncodingContainerProtocol where Key: CodingKey {

    // MARK: - Initializers

    init(
        buffer: EncodingBuffer,
        handle: BufferHandle,
        table: UnsafeMutablePointer<EncodingBuffer.KeyTable>?
    ) {
        self.buffer = buffer
        self.handle = handle
        self.table = table
    }

    // MARK: - KeyedEncodingContainerProtocol

    var codingPath: [any CodingKey] {
        buffer.path(
            of: index,
            serial: serial
        )
    }

    func encodeNil(
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encodeNil(forKey: key)
            return
        }
        buffer.writeNull()
    }

    func encode(
        _ value: Bool,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(value)
    }

    func encode(
        _ value: String,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(value)
    }

    func encode(
        _ value: Double,
        forKey key: Key
    ) throws {
        guard value.isFinite else {
            guard buffer.top == serial else {
                try legacy.encode(
                    value,
                    forKey: key
                )
                return
            }
            let json = try JSON.Encoder.encodeDouble(
                value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key)
            )
            guard writeKey(key) else {
                try legacy.encode(
                    value,
                    forKey: key
                )
                return
            }
            buffer.write(json)
            return
        }
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(value)
    }

    func encode(
        _ value: Float,
        forKey key: Key
    ) throws {
        guard value.isFinite else {
            guard buffer.top == serial else {
                try legacy.encode(
                    value,
                    forKey: key
                )
                return
            }
            let json = try JSON.Encoder.encodeFloat(
                value,
                codingPath: codingPath + CollectionOfOne<any CodingKey>(key)
            )
            guard writeKey(key) else {
                try legacy.encode(
                    value,
                    forKey: key
                )
                return
            }
            buffer.write(json)
            return
        }
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(JSON(value))
    }

    func encode(
        _ value: Int,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(Int64(value))
    }

    func encode(
        _ value: Int8,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(Int64(value))
    }

    func encode(
        _ value: Int16,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(Int64(value))
    }

    func encode(
        _ value: Int32,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(Int64(value))
    }

    func encode(
        _ value: Int64,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(value)
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func encode(
        _ value: Int128,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(JSON(value))
    }

    func encode(
        _ value: UInt,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(UInt64(value))
    }

    func encode(
        _ value: UInt8,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(UInt64(value))
    }

    func encode(
        _ value: UInt16,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(UInt64(value))
    }

    func encode(
        _ value: UInt32,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(UInt64(value))
    }

    func encode(
        _ value: UInt64,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(value)
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func encode(
        _ value: UInt128,
        forKey key: Key
    ) throws {
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        buffer.write(JSON(value))
    }

    func encode<T>(
        _ value: T,
        forKey key: Key
    ) throws where T: Encodable {
        guard buffer.top == serial else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        var mark = buffer.mark(at: index)
        guard writeKey(key) else {
            try legacy.encode(
                value,
                forKey: key
            )
            return
        }
        let kind = buffer.kind(of: T.self)
        if buffer.write(
            value,
            as: kind
        ) {
            return
        }
        mark.hash = buffer.claimed
        do {
            try withUnsafePointer(to: key) { pointer in
                try buffer.nest(
                    value,
                    as: kind,
                    index: -1,
                    keyType: Key.self,
                    key: UnsafeRawPointer(pointer)
                )
            }
        } catch {
            buffer.restore(
                mark,
                at: index
            )
            throw error
        }
        if buffer.isLegacy(at: index) {
            buffer.supersede(
                key.stringValue,
                at: index
            )
        }
    }

    func nestedContainer<NestedKey>(
        keyedBy keyType: NestedKey.Type,
        forKey key: Key
    ) -> KeyedEncodingContainer<NestedKey> where NestedKey: CodingKey {
        legacy.nestedContainer(
            keyedBy: keyType,
            forKey: key
        )
    }

    func nestedUnkeyedContainer(
        forKey key: Key
    ) -> any UnkeyedEncodingContainer {
        legacy.nestedUnkeyedContainer(forKey: key)
    }

    func superEncoder() -> any Encoder {
        legacy.superEncoder()
    }

    func superEncoder(
        forKey key: Key
    ) -> any Encoder {
        legacy.superEncoder(forKey: key)
    }

    // MARK: - Private

    private let buffer: EncodingBuffer
    private let handle: BufferHandle
    private let table: UnsafeMutablePointer<EncodingBuffer.KeyTable>?

    private var index: Int {
        handle.index
    }

    private var serial: UInt {
        handle.serial
    }

    private var legacy: ObjectEncoder<Key> {
        ObjectEncoder(
            encoder: buffer.legacy(
                at: index,
                serial: serial
            ),
            reusing: 0
        )
    }

    @inline(__always)
    private func writeKey(
        _ key: Key
    ) -> Bool {
        guard buffer.top == serial else {
            return false
        }
        let tag: UInt8 = MemoryLayout<Key>.size == 1 ? unsafeBitCast(
            key,
            to: UInt8.self
        ) : 0
        if let table,
           buffer.writeKey(
               tag,
               in: table
           ) {
            return true
        }
        return buffer.writeKey(
            key.stringValue,
            tag: tag,
            in: table
        )
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
final class BufferHandle {

    // MARK: - Initializers

    init(
        index: Int,
        serial: UInt
    ) {
        self.index = index
        self.serial = serial
    }

    // MARK: - API

    var index: Int
    var serial: UInt

}
