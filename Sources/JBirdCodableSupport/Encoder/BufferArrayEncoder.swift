// JBird
// BufferArrayEncoder.swift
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
struct BufferArrayEncoder: UnkeyedEncodingContainer {

    // MARK: - Initializers

    init(
        buffer: EncodingBuffer,
        index: Int,
        serial: UInt
    ) {
        self.buffer = buffer
        self.index = index
        self.serial = serial
    }

    // MARK: - UnkeyedEncodingContainer

    var codingPath: [any CodingKey] {
        buffer.path(
            of: index,
            serial: serial
        )
    }

    var count: Int {
        buffer.count(
            at: index,
            serial: serial
        )
    }

    func encodeNil() throws {
        guard buffer.top == serial else {
            try legacy.encodeNil()
            return
        }
        buffer.writeNull()
        buffer.increment(at: index)
    }

    func encode(
        _ value: Bool
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(value)
        buffer.increment(at: index)
    }

    func encode(
        _ value: String
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(value)
        buffer.increment(at: index)
    }

    func encode(
        _ value: Double
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        if value.isFinite {
            buffer.write(value)
        } else {
            try buffer.write(
                JSON.Encoder.encodeDouble(
                    value,
                    codingPath: codingPath
                )
            )
        }
        buffer.increment(at: index)
    }

    func encode(
        _ value: Float
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        if value.isFinite {
            buffer.write(JSON(value))
        } else {
            try buffer.write(
                JSON.Encoder.encodeFloat(
                    value,
                    codingPath: codingPath
                )
            )
        }
        buffer.increment(at: index)
    }

    func encode(
        _ value: Int
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(Int64(value))
        buffer.increment(at: index)
    }

    func encode(
        _ value: Int8
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(Int64(value))
        buffer.increment(at: index)
    }

    func encode(
        _ value: Int16
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(Int64(value))
        buffer.increment(at: index)
    }

    func encode(
        _ value: Int32
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(Int64(value))
        buffer.increment(at: index)
    }

    func encode(
        _ value: Int64
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(value)
        buffer.increment(at: index)
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func encode(
        _ value: Int128
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(JSON(value))
        buffer.increment(at: index)
    }

    func encode(
        _ value: UInt
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(UInt64(value))
        buffer.increment(at: index)
    }

    func encode(
        _ value: UInt8
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(UInt64(value))
        buffer.increment(at: index)
    }

    func encode(
        _ value: UInt16
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(UInt64(value))
        buffer.increment(at: index)
    }

    func encode(
        _ value: UInt32
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(UInt64(value))
        buffer.increment(at: index)
    }

    func encode(
        _ value: UInt64
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(value)
        buffer.increment(at: index)
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func encode(
        _ value: UInt128
    ) throws {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        buffer.write(JSON(value))
        buffer.increment(at: index)
    }

    func encode<T>(
        _ value: T
    ) throws where T: Encodable {
        guard buffer.top == serial else {
            try legacy.encode(value)
            return
        }
        let kind = buffer.kind(of: T.self)
        if buffer.write(
            value,
            as: kind
        ) {
            buffer.increment(at: index)
            return
        }
        let mark = buffer.mark(at: index)
        do {
            try buffer.nest(
                value,
                as: kind,
                index: buffer.element(at: index),
                keyType: nil,
                key: nil
            )
        } catch {
            buffer.restore(
                mark,
                at: index
            )
            throw error
        }
        if buffer.isLegacy(at: index) {
            buffer.relocate(
                from: mark.bytes,
                at: index
            )
        } else {
            buffer.increment(at: index)
        }
    }

    func nestedContainer<NestedKey>(
        keyedBy keyType: NestedKey.Type
    ) -> KeyedEncodingContainer<NestedKey> where NestedKey: CodingKey {
        legacy.nestedContainer(keyedBy: keyType)
    }

    func nestedUnkeyedContainer() -> any UnkeyedEncodingContainer {
        legacy.nestedUnkeyedContainer()
    }

    func superEncoder() -> any Encoder {
        legacy.superEncoder()
    }

    // MARK: - Private

    private let buffer: EncodingBuffer
    private let index: Int
    private let serial: UInt

    private var legacy: ArrayEncoder {
        ArrayEncoder(
            encoder: buffer.legacy(
                at: index,
                serial: serial
            ),
            reusing: 0
        )
    }

}
