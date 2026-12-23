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
        storage: Storage,
        value: JSON,
        codingPath: [any CodingKey],
        userInfo: [CodingUserInfoKey: Any],
        parent: InternalDecoder?
    ) {
        self.storage = storage
        self.codingPath = codingPath
        self.userInfo = userInfo
        self.parent = parent
        stackLimit = storage.stackLimit
        self.storage.push(container: value)
    }

    // MARK: - API

    static func root(
        for json: JSON,
        userInfo: [CodingUserInfoKey: Any]
    ) -> InternalDecoder {
        .init(
            storage: Storage(),
            value: json,
            codingPath: [],
            userInfo: userInfo,
            parent: nil
        )
    }

    var value: JSON {
        storage.topContainer
    }

    final class Storage {

        init(containers: [JSON] = []) {
            self.containers = containers
        }

        let stackLimit = StackSpace.limit

        var topContainer: JSON {
            guard let container = containers.last else {
                preconditionFailure("Attempted to read from an empty container stack.")
            }
            return container
        }

        func push(
            container: JSON
        ) {
            containers.append(container)
        }

        func popContainer() {
            precondition(!containers.isEmpty, "Attempted to pop from an empty container stack.")
            containers.removeLast()
        }

        private var containers: [JSON] = []

    }

    let storage: Storage

    @inline(__always)
    func decode<T>(
        _ type: T.Type
    ) throws -> T where T: Decodable {
        guard StackSpace.isAvailable(above: stackLimit) else {
            throw JSON.DeserializationError.depthLimitExceeded
        }
        return switch ObjectIdentifier(type) {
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

    var codingPath: [any CodingKey]

    var userInfo: [CodingUserInfoKey: Any]

    func container<Key>(
        keyedBy type: Key.Type
    ) throws -> KeyedDecodingContainer<Key> where Key: CodingKey {
        do {
            let container = try ObjectDecoder<Key>(
                decoder: self,
                object: value.objectValue
            )
            return KeyedDecodingContainer(container)
        } catch {
            let context = DecodingError.Context(
                codingPath: codingPath,
                debugDescription: "Expected \(JSON.Object.self) but found \(value.backingTypeDescription)",
                underlyingError: error
            )
            throw DecodingError.typeMismatch(
                JSON.Object.self,
                context
            )
        }
    }

    func unkeyedContainer() throws -> any UnkeyedDecodingContainer {
        do {
            return try ArrayDecoder(
                decoder: self,
                array: value.arrayValue
            )
        } catch {
            let context = DecodingError.Context(
                codingPath: codingPath,
                debugDescription: "Expected \(JSON.Array.self) but found \(value.backingTypeDescription)"
            )
            throw DecodingError.typeMismatch(
                JSON.Array.self,
                context
            )
        }
    }

    func singleValueContainer() throws -> any SingleValueDecodingContainer {
        ValueDecoder(
            decoder: self,
            value: value
        )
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

    private let parent: InternalDecoder?
    private let stackLimit: UInt

    // MARK: - Deinit

    deinit {
        storage.popContainer()
    }

}
