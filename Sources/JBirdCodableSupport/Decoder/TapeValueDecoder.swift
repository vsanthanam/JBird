// JBird
// TapeValueDecoder.swift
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
struct TapeValueDecoder: SingleValueDecodingContainer {

    // MARK: - Initializers

    init(
        decoder: TapeDecoder
    ) {
        self.decoder = decoder
    }

    // MARK: - SingleValueDecodingContainer

    var codingPath: [any CodingKey] {
        decoder.codingPath
    }

    func decodeNil() -> Bool {
        Tape.kind(decoder.document.head(decoder.node)) == Tape.null
    }

    func decode(
        _ type: Bool.Type
    ) throws -> Bool {
        try decoder.bool(at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: Float.Type
    ) throws -> Float {
        try decoder.float(at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: Double.Type
    ) throws -> Double {
        try decoder.double(at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: String.Type
    ) throws -> String {
        try decoder.string(at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: Int.Type
    ) throws -> Int {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: Int8.Type
    ) throws -> Int8 {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: Int16.Type
    ) throws -> Int16 {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: Int32.Type
    ) throws -> Int32 {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: Int64.Type
    ) throws -> Int64 {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
    func decode(
        _ type: Int128.Type
    ) throws -> Int128 {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: UInt.Type
    ) throws -> UInt {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: UInt8.Type
    ) throws -> UInt8 {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: UInt16.Type
    ) throws -> UInt16 {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: UInt32.Type
    ) throws -> UInt32 {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode(
        _ type: UInt64.Type
    ) throws -> UInt64 {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *)
    func decode(
        _ type: UInt128.Type
    ) throws -> UInt128 {
        try decoder.integer(type, at: decoder.node) {
            decoder.codingPath
        }
    }

    func decode<T>(
        _ type: T.Type
    ) throws -> T where T: Decodable {
        try decoder.decodeValue(type)
    }

    // MARK: - Private

    private let decoder: TapeDecoder

}
