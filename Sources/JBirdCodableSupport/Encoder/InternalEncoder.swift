// JBird
// InternalEncoder.swift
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
final class InternalEncoder: Encoder {

    // MARK: - Initializers

    init(
        storage: Storage,
        codingPath: [any CodingKey],
        userInfo: [CodingUserInfoKey: Any],
        autoPopContainers: Bool,
        onValueChange: ((JSON) -> Void)?
    ) {
        self.storage = storage
        parentPath = codingPath
        key = nil
        self.userInfo = userInfo
        self.autoPopContainers = autoPopContainers
        self.onValueChange = onValueChange
        self.depth = storage.count
    }

    init(
        storage: Storage,
        parentPath: [any CodingKey],
        key: any CodingKey,
        userInfo: [CodingUserInfoKey: Any]
    ) {
        self.storage = storage
        self.parentPath = parentPath
        self.key = key
        self.userInfo = userInfo
        autoPopContainers = false
        onValueChange = nil
        depth = storage.count
    }

    // MARK: - API

    static func root(
        userInfo: [CodingUserInfoKey: any Sendable]
    ) -> InternalEncoder {
        .init(
            storage: Storage(),
            codingPath: [],
            userInfo: userInfo,
            autoPopContainers: false,
            onValueChange: nil
        )
    }

    let storage: Storage

    final class Storage {

        // MARK: - API

        let keyEncodingStrategy = JSON.Encoder.currentKeyEncodingStrategy

        let stackLimit = StackSpace.limit

        var count: Int {
            containers.count
        }

        func push(
            container: JSON
        ) -> Int {
            containers.append(container)
            return containers.index(before: containers.endIndex)
        }

        func popContainer() -> JSON {
            precondition(!containers.isEmpty, "Attempted to pop an empty container stack.")
            return containers.removeLast()
        }

        func container(
            at index: Int
        ) -> JSON {
            containers[index]
        }

        func replace(
            container: JSON,
            at index: Int
        ) {
            containers[index] = container
        }

        func append(
            _ json: JSON,
            toArrayAt index: Int
        ) -> Int {
            containers.withUnsafeMutableBufferPointer { containers in
                precondition(containers.indices.contains(index), "Expected array container at index \(index)")
                guard case var .array(array) = containers[index] else {
                    preconditionFailure("Expected array container at index \(index)")
                }
                containers[index] = .null
                array.append(json)
                containers[index] = .array(array)
                return array.count - 1
            }
        }

        func set(
            _ json: JSON,
            forKey key: String,
            inObjectAt index: Int
        ) {
            containers.withUnsafeMutableBufferPointer { containers in
                precondition(containers.indices.contains(index), "Expected object container at index \(index)")
                guard case var .object(object) = containers[index] else {
                    preconditionFailure("Expected object container at index \(index)")
                }
                containers[index] = .null
                object[key] = json
                containers[index] = .object(object)
            }
        }

        func keyCount(
            for keyType: ObjectIdentifier
        ) -> Int {
            keyCounts[keyType] ?? 0
        }

        func record(
            keyCountOfObjectAt index: Int,
            for keyType: ObjectIdentifier,
            replacing reserved: Int
        ) {
            guard index < containers.count,
                  case let .object(object) = containers[index],
                  object.count != reserved else {
                return
            }
            keyCounts[keyType] = object.count
        }

        // MARK: - Private

        private var containers: [JSON] = []
        private var keyCounts: [ObjectIdentifier: Int] = [:]

    }

    func finalize() -> JSON {
        guard storage.count > depth else {
            preconditionFailure("No value encoded at coding path \(codingPath)")
        }
        guard storage.count == depth + 1 else {
            preconditionFailure("Multiple containers encoded at coding path \(codingPath)")
        }
        return storage.popContainer()
    }

    func object(
        at index: Int
    ) -> JSON.Object {
        do {
            return try storage.container(at: index).objectValue
        } catch {
            preconditionFailure("Expected object container at index \(index)")
        }
    }

    func array(
        at index: Int
    ) -> JSON.Array {
        do {
            return try storage.container(at: index).arrayValue
        } catch {
            preconditionFailure("Expected array container at index \(index)")
        }
    }

    @discardableResult
    func pushContainer(
        _ container: JSON
    ) -> Int {
        let index = storage.push(container: container)
        onValueChange?(container)
        return index
    }

    func store(
        container: JSON,
        at index: Int
    ) {
        storage.replace(
            container: container,
            at: index
        )
        onValueChange?(container)
    }

    @discardableResult
    func append(
        _ json: JSON,
        toArrayAt index: Int
    ) -> Int {
        let position = storage.append(json, toArrayAt: index)
        onValueChange?(storage.container(at: index))
        return position
    }

    func set(
        _ json: JSON,
        forKey key: String,
        inObjectAt index: Int
    ) {
        storage.set(json, forKey: key, inObjectAt: index)
        onValueChange?(storage.container(at: index))
    }

    @inline(__always)
    func encode<T>(
        _ value: T
    ) throws where T: Encodable {
        guard StackSpace.isAvailable(above: storage.stackLimit) else {
            throw JSON.SerializationError.depthLimitExceeded
        }
        switch ObjectIdentifier(T.self) {
        case ObjectIdentifier(Date.self),
             ObjectIdentifier(Data.self),
             ObjectIdentifier(URL.self),
             ObjectIdentifier(Decimal.self):
            try encodeFoundationValue(value)
        default:
            try value.encode(to: self)
        }
    }

    func recordSingleValueWrite() {
        precondition(
            !singleValueHasWritten,
            "Attempted to encode multiple values into a single value container at coding path \(codingPath)"
        )
        singleValueHasWritten = true
    }

    func popContainer() -> JSON {
        guard storage.count > depth else {
            preconditionFailure("Attempted to pop container at coding path \(codingPath) with empty stack.")
        }
        let container = storage.popContainer()
        guard storage.count == depth else {
            preconditionFailure("Unbalanced container stack at coding path \(codingPath)")
        }
        onValueChange?(container)
        return container
    }

    // MARK: - Encoder

    private(set) lazy var codingPath: [any CodingKey] = if let key {
        parentPath + CollectionOfOne(key)
    } else {
        parentPath
    }

    var userInfo: [CodingUserInfoKey: Any]

    func container<Key>(
        keyedBy type: Key.Type
    ) -> KeyedEncodingContainer<Key> where Key: CodingKey {
        switch containerType {
        case nil:
            containerType = .keyed
            let container = ObjectEncoder<Key>(
                encoder: self,
                autoPopContainers: autoPopContainers
            )
            reusableContainerIndex = container.containerIndex
            return KeyedEncodingContainer(container)
        case .keyed:
            let container = ObjectEncoder<Key>(
                encoder: self,
                reusing: reusableContainerIndex! // swiftlint:disable:this force_unwrapping
            )
            return KeyedEncodingContainer(container)
        case .unkeyed,
             .singleValue:
            preconditionFailure("Attempted to create a keyed container at coding path \(codingPath) where a non-keyed container already exists")
        }
    }

    func unkeyedContainer() -> any UnkeyedEncodingContainer {
        switch containerType {
        case nil:
            containerType = .unkeyed
            let container = ArrayEncoder(
                encoder: self,
                autoPopContainers: autoPopContainers
            )
            reusableContainerIndex = container.containerIndex
            return container
        case .unkeyed:
            return ArrayEncoder(
                encoder: self,
                reusing: reusableContainerIndex! // swiftlint:disable:this force_unwrapping
            )
        case .keyed,
             .singleValue:
            preconditionFailure("Attempted to create an unkeyed container at coding path \(codingPath) where a non-unkeyed container already exists")
        }
    }

    func singleValueContainer() -> any SingleValueEncodingContainer {
        switch containerType {
        case nil:
            containerType = .singleValue
            let container = ValueEncoder(encoder: self)
            reusableContainerIndex = container.containerIndex
            return container
        case .singleValue:
            return ValueEncoder(
                encoder: self,
                reusing: reusableContainerIndex! // swiftlint:disable:this force_unwrapping
            )
        case .keyed,
             .unkeyed:
            preconditionFailure("Attempted to create a single value container at coding path \(codingPath) where a non-single-value container already exists")
        }
    }

    // MARK: - Private

    private enum ContainerType {
        case keyed
        case unkeyed
        case singleValue
    }

    @inline(never)
    private func encodeFoundationValue<T>(
        _ value: T
    ) throws where T: Encodable {
        switch ObjectIdentifier(T.self) {
        case ObjectIdentifier(Date.self):
            try JSON.Encoder.encodeDate(
                unsafeBitCast(
                    value,
                    to: Date.self
                ),
                to: self
            )
        case ObjectIdentifier(Data.self):
            try JSON.Encoder.encodeData(
                unsafeBitCast(
                    value,
                    to: Data.self
                ),
                to: self
            )
        case ObjectIdentifier(URL.self):
            try JSON.Encoder.encodeURL(
                unsafeBitCast(
                    value,
                    to: URL.self
                ),
                to: self
            )
        case ObjectIdentifier(Decimal.self):
            try JSON.Encoder.encodeDecimal(
                unsafeBitCast(
                    value,
                    to: Decimal.self
                ),
                to: self
            )
        default:
            try value.encode(to: self)
        }
    }

    private let parentPath: [any CodingKey]
    private let key: (any CodingKey)?
    private let autoPopContainers: Bool
    private let depth: Int
    private let onValueChange: ((JSON) -> Void)?
    private var containerType: ContainerType?
    private var reusableContainerIndex: Int?
    private var singleValueHasWritten = false

    // MARK: - Deinit

    deinit {
        if autoPopContainers {
            while storage.count > depth {
                _ = storage.popContainer()
            }
        }
    }

}
