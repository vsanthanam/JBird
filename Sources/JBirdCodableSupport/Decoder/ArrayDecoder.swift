// JBird
// ArrayDecoder.swift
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
final class ArrayDecoder: UnkeyedDecodingContainer {

    // MARK: - Initializers

    init(
        decoder: InternalDecoder,
        index: Int
    ) {
        self.decoder = decoder
        document = decoder.document
        length = decoder.document.nodes[index].length
        position = index &+ 1
    }

    // MARK: - UnkeyedDecodingContainer

    var count: Int? {
        length
    }

    var isAtEnd: Bool {
        currentIndex >= length
    }

    var currentIndex: Int = 0

    var codingPath: [any CodingKey] {
        decoder.codingPath
    }

    func decodeNil() throws -> Bool {
        guard currentIndex < length else {
            let context = DecodingError.Context(
                codingPath: path(to: currentIndex),
                debugDescription: "Unkeyed container is at end."
            )
            throw DecodingError.valueNotFound(Any?.self, context)
        }
        if document.isNull(at: position) {
            currentIndex += 1
            position += 1
            return true
        } else {
            return false
        }
    }

    func decode(
        _ type: Bool.Type
    ) throws -> Bool {
        let (index, element) = try next(type)
        return try document.bool(at: index) ?? document.convert(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: Float.Type
    ) throws -> Float {
        let (index, element) = try next(type)
        return try document.number(at: index, type) ?? document.convertFloat(
            index,
            at: path(to: element)
        )
    }

    func decode(
        _ type: Double.Type
    ) throws -> Double {
        let (index, element) = try next(type)
        return try document.double(at: index) ?? document.convertDouble(
            index,
            at: path(to: element)
        )
    }

    func decode(
        _ type: Int.Type
    ) throws -> Int {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: Int8.Type
    ) throws -> Int8 {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: Int16.Type
    ) throws -> Int16 {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: Int32.Type
    ) throws -> Int32 {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: Int64.Type
    ) throws -> Int64 {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: Int128.Type
    ) throws -> Int128 {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: UInt.Type
    ) throws -> UInt {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: UInt8.Type
    ) throws -> UInt8 {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: UInt16.Type
    ) throws -> UInt16 {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: UInt32.Type
    ) throws -> UInt32 {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: UInt64.Type
    ) throws -> UInt64 {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: UInt128.Type
    ) throws -> UInt128 {
        let (index, element) = try next(type)
        return try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode(
        _ type: String.Type
    ) throws -> String {
        let (index, element) = try next(type)
        return try document.string(at: index) ?? document.convert(
            index,
            to: type,
            at: path(to: element)
        )
    }

    func decode<T>(
        _ type: T.Type
    ) throws -> T where T: Decodable {
        let (index, element) = try next(type)
        @inline(__always)
        func nested() throws -> T {
            // The decoder of the element before this one is used again if nothing kept it, which is one less object to make for each
            // element.
            var child: InternalDecoder
            if let spare {
                child = spare
                self.spare = nil
                child.reuse(
                    for: index,
                    key: IndexCodingKey(element)
                )
            } else {
                child = nestedDecoder(
                    for: index,
                    at: element
                )
            }
            defer {
                if isKnownUniquelyReferenced(&child) {
                    spare = child
                }
            }
            return try child.decode(type)
        }
        return try document.decodePrimitive(
            type,
            at: index,
            otherwise: nested
        )
    }

    func nestedContainer<NestedKey>(
        keyedBy type: NestedKey.Type
    ) throws -> KeyedDecodingContainer<NestedKey> where NestedKey: CodingKey {
        let (index, element) = try next(JSON.self)
        return try nestedDecoder(
            for: index,
            at: element
        )
        .container(keyedBy: type)
    }

    func nestedUnkeyedContainer() throws -> any UnkeyedDecodingContainer {
        let (index, element) = try next(JSON.self)
        return try nestedDecoder(
            for: index,
            at: element
        )
        .unkeyedContainer()
    }

    func superDecoder() throws -> any Decoder {
        let (index, element) = try next(JSON.self)
        return nestedDecoder(
            for: index,
            at: element
        )
    }

    // MARK: - Private

    @inline(never)
    private func nestedDecoder(
        for index: Int,
        at element: Int
    ) -> InternalDecoder {
        InternalDecoder(
            document: document,
            index: index,
            parent: decoder,
            key: IndexCodingKey(element)
        )
    }

    /// Move to the next element.
    /// - Returns: The index of the node of the element that was moved past, and its position in the array.
    @inline(__always)
    private func next<T>(
        _ type: T.Type = T.self
    ) throws -> (Int, Int) {
        guard currentIndex < length else {
            throw notFound(type)
        }
        let index = position
        let element = currentIndex
        let node = document.nodes[index]
        position = node.isContainer ? node.end : index &+ 1
        currentIndex = element &+ 1
        return (index, element)
    }

    @inline(never)
    private func notFound<T>(
        _ type: T.Type
    ) -> any Error {
        let context = DecodingError.Context(
            codingPath: path(to: currentIndex),
            debugDescription: "Couldn't find value"
        )
        return DecodingError.valueNotFound(type, context)
    }

    private func path(
        to element: Int
    ) -> [any CodingKey] {
        decoder.codingPath + CollectionOfOne<any CodingKey>(IndexCodingKey(element))
    }

    private let decoder: InternalDecoder
    private let document: Document
    private let length: Int

    /// The index of the node of the next element.
    private var position: Int

    /// A decoder of an element that has been decoded, which nothing else has.
    private var spare: InternalDecoder?

}
