// JBird
// BufferEncoder.swift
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
struct BufferEncoder: Encoder {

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

    // MARK: - Encoder

    var codingPath: [any CodingKey] {
        buffer.path(
            of: index,
            serial: serial
        )
    }

    var userInfo: [CodingUserInfoKey: Any] {
        buffer.userInfo
    }

    func container<Key>(
        keyedBy type: Key.Type
    ) -> KeyedEncodingContainer<Key> where Key: CodingKey {
        buffer.open(
            .keyed,
            at: index,
            serial: serial
        )
        let table = buffer.table(
            for: type,
            at: index
        )
        guard let table,
              MemoryLayout<KeyedEncodingContainer<Key>>.size == MemoryLayout<AnyObject>.size else {
            return KeyedEncodingContainer(
                BufferObjectEncoder<Key>(
                    buffer: buffer,
                    handle: BufferHandle(
                        index: index,
                        serial: serial
                    ),
                    table: table
                )
            )
        }
        if isKnownUniquelyReferenced(&table.pointee.box),
           let box = table.pointee.box,
           let handle = table.pointee.handle {
            handle.index = index
            handle.serial = serial
            return unsafeBitCast(
                box,
                to: KeyedEncodingContainer<Key>.self
            )
        }
        let handle = BufferHandle(
            index: index,
            serial: serial
        )
        let container = KeyedEncodingContainer(
            BufferObjectEncoder<Key>(
                buffer: buffer,
                handle: handle,
                table: table
            )
        )
        if table.pointee.box == nil {
            table.pointee.box = unsafeBitCast(
                container,
                to: AnyObject.self
            )
            table.pointee.handle = handle
        }
        return container
    }

    func unkeyedContainer() -> any UnkeyedEncodingContainer {
        buffer.open(
            .unkeyed,
            at: index,
            serial: serial
        )
        return BufferArrayEncoder(
            buffer: buffer,
            index: index,
            serial: serial
        )
    }

    func singleValueContainer() -> any SingleValueEncodingContainer {
        buffer.open(
            .single,
            at: index,
            serial: serial
        )
        return BufferValueEncoder(
            buffer: buffer,
            index: index,
            serial: serial
        )
    }

    // MARK: - Private

    private let buffer: EncodingBuffer
    private let index: Int
    private let serial: UInt

}
