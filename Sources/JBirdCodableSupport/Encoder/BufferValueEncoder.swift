// JBird
// BufferValueEncoder.swift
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
struct BufferValueEncoder: SingleValueEncodingContainer {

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

    // MARK: - SingleValueEncodingContainer

    var codingPath: [any CodingKey] {
        buffer.path(
            of: index,
            serial: serial
        )
    }

    func encodeNil() throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.writeNull()
        buffer.fill(at: index)
    }

    func encode(
        _ value: Bool
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(value)
        buffer.fill(at: index)
    }

    func encode(
        _ value: String
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(value)
        buffer.fill(at: index)
    }

    func encode(
        _ value: Double
    ) throws {
        guard value.isFinite else {
            let json = try JSON.Encoder.encodeDouble(
                value,
                codingPath: codingPath
            )
            buffer.prepare(
                at: index,
                serial: serial
            )
            buffer.write(json)
            buffer.fill(at: index)
            return
        }
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(value)
        buffer.fill(at: index)
    }

    func encode(
        _ value: Float
    ) throws {
        guard value.isFinite else {
            let json = try JSON.Encoder.encodeFloat(
                value,
                codingPath: codingPath
            )
            buffer.prepare(
                at: index,
                serial: serial
            )
            buffer.write(json)
            buffer.fill(at: index)
            return
        }
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(JSON(value))
        buffer.fill(at: index)
    }

    func encode(
        _ value: Int
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(Int64(value))
        buffer.fill(at: index)
    }

    func encode(
        _ value: Int8
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(Int64(value))
        buffer.fill(at: index)
    }

    func encode(
        _ value: Int16
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(Int64(value))
        buffer.fill(at: index)
    }

    func encode(
        _ value: Int32
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(Int64(value))
        buffer.fill(at: index)
    }

    func encode(
        _ value: Int64
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(value)
        buffer.fill(at: index)
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func encode(
        _ value: Int128
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(JSON(value))
        buffer.fill(at: index)
    }

    func encode(
        _ value: UInt
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(UInt64(value))
        buffer.fill(at: index)
    }

    func encode(
        _ value: UInt8
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(UInt64(value))
        buffer.fill(at: index)
    }

    func encode(
        _ value: UInt16
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(UInt64(value))
        buffer.fill(at: index)
    }

    func encode(
        _ value: UInt32
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(UInt64(value))
        buffer.fill(at: index)
    }

    func encode(
        _ value: UInt64
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(value)
        buffer.fill(at: index)
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func encode(
        _ value: UInt128
    ) throws {
        buffer.prepare(
            at: index,
            serial: serial
        )
        buffer.write(JSON(value))
        buffer.fill(at: index)
    }

    func encode<T>(
        _ value: T
    ) throws where T: Encodable {
        buffer.prepare(
            at: index,
            serial: serial
        )
        let kind = buffer.kind(of: T.self)
        if !buffer.write(
            value,
            as: kind
        ) {
            let mark = buffer.mark(at: index)
            do {
                try buffer.nest(
                    value,
                    as: kind,
                    index: -1,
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
        }
        buffer.fill(at: index)
    }

    // MARK: - Private

    private let buffer: EncodingBuffer
    private let index: Int
    private let serial: UInt

}
