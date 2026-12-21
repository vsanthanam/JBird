// JBird
// TapeObjectDecoder.swift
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
struct TapeObjectDecoder<Key>: KeyedDecodingContainerProtocol where Key: CodingKey {

    // MARK: - Initializer

    init(
        decoder: TapeDecoder
    ) {
        self.decoder = decoder
    }

    // MARK: - KeyedDecodingContainerProtocol

    var codingPath: [any CodingKey] {
        decoder.codingPath
    }

    var allKeys: [Key] {
        if let shape = decoder.shape?.object {
            shape.keys.compactMap(Key.init(stringValue:))
        } else {
            decoder.mapping.unsafelyUnwrapped.keys.compactMap(Key.init(stringValue:))
        }
    }

    func contains(
        _ key: Key
    ) -> Bool {
        node(forKey: key) != nil
    }

    func decodeNil(
        forKey key: Key
    ) throws -> Bool {
        try Tape.kind(decoder.document.head(value(forKey: key))) == Tape.null
    }

    func decode(
        _ type: Bool.Type,
        forKey key: Key
    ) throws -> Bool {
        try decoder.bool(at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: Float.Type,
        forKey key: Key
    ) throws -> Float {
        try decoder.float(at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: Double.Type,
        forKey key: Key
    ) throws -> Double {
        try decoder.double(at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: String.Type,
        forKey key: Key
    ) throws -> String {
        try decoder.string(at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: Int.Type,
        forKey key: Key
    ) throws -> Int {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: Int8.Type,
        forKey key: Key
    ) throws -> Int8 {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: Int16.Type,
        forKey key: Key
    ) throws -> Int16 {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: Int32.Type,
        forKey key: Key
    ) throws -> Int32 {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: Int64.Type,
        forKey key: Key
    ) throws -> Int64 {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: Int128.Type,
        forKey key: Key
    ) throws -> Int128 {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: UInt.Type,
        forKey key: Key
    ) throws -> UInt {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: UInt8.Type,
        forKey key: Key
    ) throws -> UInt8 {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: UInt16.Type,
        forKey key: Key
    ) throws -> UInt16 {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: UInt32.Type,
        forKey key: Key
    ) throws -> UInt32 {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode(
        _ type: UInt64.Type,
        forKey key: Key
    ) throws -> UInt64 {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: UInt128.Type,
        forKey key: Key
    ) throws -> UInt128 {
        try decoder.integer(type, at: value(forKey: key)) {
            decoder.path(appending: key)
        }
    }

    func decode<T>(
        _ type: T.Type,
        forKey key: Key
    ) throws -> T where T: Decodable {
        try decoder.decodeValue(
            type,
            at: value(forKey: key),
            key: key
        )
    }

    func decodeIfPresent(
        _ type: Bool.Type,
        forKey key: Key
    ) throws -> Bool? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.bool(at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: Float.Type,
        forKey key: Key
    ) throws -> Float? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.float(at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: Double.Type,
        forKey key: Key
    ) throws -> Double? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.double(at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: String.Type,
        forKey key: Key
    ) throws -> String? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.string(at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: Int.Type,
        forKey key: Key
    ) throws -> Int? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: Int8.Type,
        forKey key: Key
    ) throws -> Int8? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: Int16.Type,
        forKey key: Key
    ) throws -> Int16? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: Int32.Type,
        forKey key: Key
    ) throws -> Int32? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: Int64.Type,
        forKey key: Key
    ) throws -> Int64? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decodeIfPresent(
        _ type: Int128.Type,
        forKey key: Key
    ) throws -> Int128? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: UInt.Type,
        forKey key: Key
    ) throws -> UInt? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: UInt8.Type,
        forKey key: Key
    ) throws -> UInt8? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: UInt16.Type,
        forKey key: Key
    ) throws -> UInt16? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: UInt32.Type,
        forKey key: Key
    ) throws -> UInt32? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent(
        _ type: UInt64.Type,
        forKey key: Key
    ) throws -> UInt64? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decodeIfPresent(
        _ type: UInt128.Type,
        forKey key: Key
    ) throws -> UInt128? {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.integer(type, at: node) {
            decoder.path(appending: key)
        }
    }

    func decodeIfPresent<T>(
        _ type: T.Type,
        forKey key: Key
    ) throws -> T? where T: Decodable {
        guard let node = present(forKey: key) else {
            return nil
        }
        return try decoder.decodeValue(
            type,
            at: node,
            key: key
        )
    }

    func nestedContainer<NestedKey>(
        keyedBy type: NestedKey.Type,
        forKey key: Key
    ) throws -> KeyedDecodingContainer<NestedKey> where NestedKey: CodingKey {
        try decoder.nested(
            at: value(forKey: key),
            key: key
        )
        .container(keyedBy: type)
    }

    func nestedUnkeyedContainer(
        forKey key: Key
    ) throws -> any UnkeyedDecodingContainer {
        try decoder.nested(
            at: value(forKey: key),
            key: key
        )
        .unkeyedContainer()
    }

    func superDecoder() throws -> any Decoder {
        decoder.nested(
            at: decoder.find("super") ?? decoder.node,
            key: SuperCodingKey()
        )
    }

    func superDecoder(
        forKey key: Key
    ) throws -> any Decoder {
        try decoder.nested(
            at: value(forKey: key),
            key: key
        )
    }

    // MARK: - Private

    private let decoder: TapeDecoder

    @inline(__always)
    private func node(
        forKey key: Key
    ) -> Int? {
        let decoder = decoder
        if let shape = decoder.shape?.object {
            return decoder.value(
                for: key.stringValue,
                in: shape
            )
        }
        return decoder.mapping.unsafelyUnwrapped[key.stringValue]
    }

    @inline(__always)
    private func value(
        forKey key: Key
    ) throws -> Int {
        guard let node = node(forKey: key) else {
            throw notFound(key)
        }
        return node
    }

    @inline(__always)
    private func present(
        forKey key: Key
    ) -> Int? {
        guard let node = node(forKey: key),
              Tape.kind(decoder.document.head(node)) != Tape.null else {
            return nil
        }
        return node
    }

    @inline(never)
    private func notFound(
        _ key: Key
    ) -> any Error {
        DecodingError.keyNotFound(
            key,
            DecodingError.Context(
                codingPath: decoder.path(appending: key),
                debugDescription: "Couldn't find value for key '\(key.stringValue)'"
            )
        )
    }

}
