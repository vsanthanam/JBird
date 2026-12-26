// JBird
// InternalDecoder.swift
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
final class InternalDecoder: Decoder {

    // MARK: - Initializers

    init(
        document: Document,
        index: Int,
        parent: InternalDecoder?,
        key: (any CodingKey)?
    ) {
        self.document = document
        self.index = index
        self.parent = parent
        self.key = key
        hint = index &+ 1
    }

    // MARK: - API

    static func root(
        for document: Document
    ) -> InternalDecoder {
        .init(
            document: document,
            index: 0,
            parent: nil,
            key: nil
        )
    }

    let document: Document

    /// The index of the node of the value that is being decoded.
    private(set) var index: Int

    /// The way that the members of the value are found, if it is an object. It is chosen when the first keyed container is made.
    var lookup = Lookup.undecided

    /// The index of the node of the key that is likely to be asked for next, if the members are looked through.
    var hint: Int

    /// The slots of the table of the members, if they are in a table, and one less than the number of slots.
    var slots: UnsafeMutablePointer<UInt32>?
    var mask = 0

    /// The index of the node of the value of each member, by its key after the key decoding strategy, if the strategy changes keys.
    var mapped: [String: Int]?

    /// The index of the node of the value of each member, by its key as it is written. It is made when keys have to be compared as strings.
    var written: [String: Int]?

    /// Decode another value with this decoder, which nothing else can be using.
    /// - Parameters:
    ///   - index: The index of the node of the value.
    ///   - key: The key of the value in the value that the decoder is inside of.
    func reuse(
        for index: Int,
        key: any CodingKey
    ) {
        self.index = index
        self.key = key
        hint = index &+ 1
        if lookup != .undecided {
            lookup = .undecided
            slots?.deallocate()
            slots = nil
            mapped = nil
            written = nil
        }
    }

    @inline(__always)
    func decode<T>(
        _ type: T.Type
    ) throws -> T where T: Decodable {
        switch ObjectIdentifier(type) {
        case ObjectIdentifier(Date.self),
             ObjectIdentifier(Data.self),
             ObjectIdentifier(URL.self),
             ObjectIdentifier(Decimal.self):
            try decodeFoundationValue(type)
        default:
            try T(from: self)
        }
    }

    // MARK: - Decoder

    /// The path to the value. It is put together when it is asked for, which is rare, from the key of each decoder on the way to this one.
    var codingPath: [any CodingKey] {
        var depth = 0
        var decoder = self
        while let parent = decoder.parent {
            depth += 1
            decoder = parent
        }
        guard depth > 0 else {
            return []
        }
        var path = [any CodingKey]()
        path.reserveCapacity(depth)
        decoder = self
        while let parent = decoder.parent,
              let key = decoder.key {
            path.append(key)
            decoder = parent
        }
        path.reverse()
        return path
    }

    var userInfo: [CodingUserInfoKey: Any] {
        document.userInfo
    }

    func container<Key>(
        keyedBy type: Key.Type
    ) throws -> KeyedDecodingContainer<Key> where Key: CodingKey {
        guard document.nodes[index].kind == Document.Node.object else {
            throw objectMismatch()
        }
        if lookup == .undecided {
            decideLookup()
        }
        return KeyedDecodingContainer(ObjectDecoder<Key>(decoder: self))
    }

    func unkeyedContainer() throws -> any UnkeyedDecodingContainer {
        guard document.nodes[index].kind == Document.Node.array else {
            throw arrayMismatch()
        }
        return ArrayDecoder(
            decoder: self,
            index: index
        )
    }

    func singleValueContainer() throws -> any SingleValueDecodingContainer {
        ValueDecoder(decoder: self)
    }

    // MARK: - Private

    @inline(never)
    private func decodeFoundationValue<T>(
        _ type: T.Type
    ) throws -> T where T: Decodable {
        switch ObjectIdentifier(type) {
        case ObjectIdentifier(Date.self):
            try unsafeBitCast(
                JSON.Decoder.decodeDate(decoder: self),
                to: type
            )
        case ObjectIdentifier(Data.self):
            try unsafeBitCast(
                JSON.Decoder.decodeData(decoder: self),
                to: type
            )
        case ObjectIdentifier(URL.self):
            try unsafeBitCast(
                JSON.Decoder.decodeURL(decoder: self),
                to: type
            )
        case ObjectIdentifier(Decimal.self):
            try unsafeBitCast(
                JSON.Decoder.decodeDecimal(decoder: self),
                to: type
            )
        default:
            try T(from: self)
        }
    }

    @inline(never)
    private func objectMismatch() -> any Error {
        let value = document.value(at: index)
        do {
            _ = try value.objectValue
            preconditionFailure("Attempted to describe an object as a mismatch.")
        } catch {
            let context = DecodingError.Context(
                codingPath: codingPath,
                debugDescription: "Expected \(JSON.Object.self) but found \(value.backingTypeDescription)",
                underlyingError: error
            )
            return DecodingError.typeMismatch(
                JSON.Object.self,
                context
            )
        }
    }

    @inline(never)
    private func arrayMismatch() -> any Error {
        let value = document.value(at: index)
        let context = DecodingError.Context(
            codingPath: codingPath,
            debugDescription: "Expected \(JSON.Array.self) but found \(value.backingTypeDescription)"
        )
        return DecodingError.typeMismatch(
            JSON.Array.self,
            context
        )
    }

    private let parent: InternalDecoder?
    private var key: (any CodingKey)?

    // MARK: - Deinit

    deinit {
        slots?.deallocate()
    }

}
