// JBird
// TapeArrayDecoder.swift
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
struct TapeArrayDecoder: UnkeyedDecodingContainer {

    // MARK: - Initializers

    init(
        decoder: TapeDecoder
    ) {
        self.decoder = decoder
        total = UInt32(truncatingIfNeeded: Tape.length(decoder.document.head(decoder.node)))
        cursor = UInt32(truncatingIfNeeded: decoder.node &+ 1)
    }

    // MARK: - UnkeyedDecodingContainer

    var count: Int? {
        Int(total)
    }

    var isAtEnd: Bool {
        position >= total
    }

    var currentIndex: Int {
        Int(position)
    }

    var codingPath: [any CodingKey] {
        decoder.codingPath
    }

    mutating func decodeNil() throws -> Bool {
        guard position < total else {
            let context = DecodingError.Context(
                codingPath: decoder.path(appending: IndexCodingKey(currentIndex)),
                debugDescription: "Unkeyed container is at end."
            )
            throw DecodingError.valueNotFound(Any?.self, context)
        }
        guard Tape.kind(decoder.document.head(Int(cursor))) == Tape.null else {
            return false
        }
        cursor &+= 1
        position &+= 1
        return true
    }

    mutating func decode(
        _ type: Bool.Type
    ) throws -> Bool {
        let (node, index) = try next(type)
        return try decoder.bool(at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: Float.Type
    ) throws -> Float {
        let (node, index) = try next(type)
        return try decoder.float(at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: Double.Type
    ) throws -> Double {
        let (node, index) = try next(type)
        return try decoder.double(at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: String.Type
    ) throws -> String {
        let (node, index) = try next(type)
        return try decoder.string(at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: Int.Type
    ) throws -> Int {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: Int8.Type
    ) throws -> Int8 {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: Int16.Type
    ) throws -> Int16 {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: Int32.Type
    ) throws -> Int32 {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: Int64.Type
    ) throws -> Int64 {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    mutating func decode(
        _ type: Int128.Type
    ) throws -> Int128 {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: UInt.Type
    ) throws -> UInt {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: UInt8.Type
    ) throws -> UInt8 {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: UInt16.Type
    ) throws -> UInt16 {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: UInt32.Type
    ) throws -> UInt32 {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode(
        _ type: UInt64.Type
    ) throws -> UInt64 {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    mutating func decode(
        _ type: UInt128.Type
    ) throws -> UInt128 {
        let (node, index) = try next(type)
        return try decoder.integer(type, at: node) {
            decoder.path(appending: IndexCodingKey(index))
        }
    }

    mutating func decode<T>(
        _ type: T.Type
    ) throws -> T where T: Decodable {
        let (node, index) = try next(type)
        return try decoder.decodeValue(
            type,
            at: node,
            index: index
        )
    }

    mutating func nestedContainer<NestedKey>(
        keyedBy type: NestedKey.Type
    ) throws -> KeyedDecodingContainer<NestedKey> where NestedKey: CodingKey {
        let (node, index) = try next(JSON.self)
        return try decoder.nested(
            at: node,
            index: index
        )
        .container(keyedBy: type)
    }

    mutating func nestedUnkeyedContainer() throws -> any UnkeyedDecodingContainer {
        let (node, index) = try next(JSON.self)
        return try decoder.nested(
            at: node,
            index: index
        )
        .unkeyedContainer()
    }

    mutating func superDecoder() throws -> any Decoder {
        let (node, index) = try next(JSON.self)
        return decoder.nested(
            at: node,
            index: index
        )
    }

    // MARK: - Private

    @inline(__always)
    private mutating func next<T>(
        _ type: T.Type
    ) throws -> (Int, Int) {
        guard position < total else {
            throw notFound(type)
        }
        let node = Int(cursor)
        let index = Int(position)
        cursor = UInt32(truncatingIfNeeded: decoder.document.next(after: node))
        position &+= 1
        return (node, index)
    }

    @inline(never)
    private func notFound<T>(
        _ type: T.Type
    ) -> any Error {
        let context = DecodingError.Context(
            codingPath: decoder.path(appending: IndexCodingKey(currentIndex)),
            debugDescription: "Couldn't find value"
        )
        return DecodingError.valueNotFound(type, context)
    }

    private let decoder: TapeDecoder
    private let total: UInt32
    private var cursor: UInt32
    private var position: UInt32 = 0

}
