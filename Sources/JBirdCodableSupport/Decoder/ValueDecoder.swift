// JBird
// ValueDecoder.swift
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
struct ValueDecoder: SingleValueDecodingContainer {

    // MARK: - Initializers

    init(
        decoder: InternalDecoder
    ) {
        self.decoder = decoder
    }

    // MARK: - SingleValueDecodingContainer

    var codingPath: [any CodingKey] {
        decoder.codingPath
    }

    func decodeNil() -> Bool {
        document.isNull(at: index)
    }

    func decode(
        _ type: Bool.Type
    ) throws -> Bool {
        try document.bool(at: index) ?? document.convert(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: Float.Type
    ) throws -> Float {
        try document.number(at: index, type) ?? document.convertFloat(
            index,
            at: codingPath
        )
    }

    func decode(
        _ type: Double.Type
    ) throws -> Double {
        try document.double(at: index) ?? document.convertDouble(
            index,
            at: codingPath
        )
    }

    func decode(
        _ type: String.Type
    ) throws -> String {
        try document.string(at: index) ?? document.convert(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: Int.Type
    ) throws -> Int {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: Int8.Type
    ) throws -> Int8 {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: Int16.Type
    ) throws -> Int16 {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: Int32.Type
    ) throws -> Int32 {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: Int64.Type
    ) throws -> Int64 {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: Int128.Type
    ) throws -> Int128 {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: UInt.Type
    ) throws -> UInt {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: UInt8.Type
    ) throws -> UInt8 {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: UInt16.Type
    ) throws -> UInt16 {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: UInt32.Type
    ) throws -> UInt32 {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode(
        _ type: UInt64.Type
    ) throws -> UInt64 {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: UInt128.Type
    ) throws -> UInt128 {
        try document.integer(at: index, type) ?? document.convertNumber(
            index,
            to: type,
            at: codingPath
        )
    }

    func decode<T>(
        _ type: T.Type
    ) throws -> T where T: Decodable {
        @inline(__always)
        func nested() throws -> T {
            try decoder.decode(type)
        }
        return try document.decodePrimitive(
            type,
            at: index,
            otherwise: nested
        )
    }

    // MARK: - Private

    private let decoder: InternalDecoder

    private var document: Document {
        decoder.document
    }

    private var index: Int {
        decoder.index
    }

}
