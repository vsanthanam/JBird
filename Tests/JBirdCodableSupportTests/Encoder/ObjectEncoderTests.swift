// JBird
// ObjectEncoderTests.swift
//
// MIT License
//
// Copyright (c) 2026 Varun Santhanam
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the  Software), to deal
//
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED  AS IS, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

import Foundation
import JBirdCodableSupport
import JBirdCore
import Testing

@Suite("Object Encoder Tests")
struct ObjectEncoderTests {

    @Test("Encode Keyed Scalars")
    func encodeAllScalars() throws {
        let value = AllScalars(
            foo: "foo",
            bar: 1.2,
            baz: 2.3,
            int: 1,
            int8: 2,
            int16: 3,
            int32: 4,
            int64: 5,
            uint: 6,
            uint8: 7,
            uint16: 8,
            uint32: 9,
            uint64: 10,
            bool: true,
            optional: nil,
            nested: .init(foo: 1.2, bar: false)
        )
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        let foundation = try foundationEncoder.encode(value)
        let jbirdEncoder = JSON.Encoder()
        jbirdEncoder.outputFormatting = [.sortedKeys]
        let jbird = try jbirdEncoder.encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Keyed 128-Bit Integers")
    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
    func encodeWideIntegers() throws {
        for value in [KeyedInt128(value: .min), KeyedInt128(value: -1), KeyedInt128(value: .max)] {
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
            #expect(String(decoding: jbird, as: UTF8.self) == #"{"value":\#(value.value)}"#)
        }
        for value in [KeyedUInt128(value: .min), KeyedUInt128(value: 1), KeyedUInt128(value: .max)] {
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
            #expect(String(decoding: jbird, as: UTF8.self) == #"{"value":\#(value.value)}"#)
        }
    }

    @Test("Keyed Subclass")
    func keyedSubClass() throws {
        let value = SomeSub(foo: "bar", bar: "foo", qux: .init(quux: false, grault: 1.2))
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        let foundation = try foundationEncoder.encode(value)
        let jbirdEncoder = JSON.Encoder()
        jbirdEncoder.outputFormatting = [.sortedKeys]
        let jbird = try jbirdEncoder.encode(value)
        #expect(foundation == jbird)
    }

    @Test("Keyed Subclass With Key")
    func keyedSubClassWithKey() throws {
        let value = SomeSubWithKey(foo: "bar", bar: "foo", qux: .init(quux: false, grault: 1.2))
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        let foundation = try foundationEncoder.encode(value)
        let jbirdEncoder = JSON.Encoder()
        jbirdEncoder.outputFormatting = [.sortedKeys]
        let jbird = try jbirdEncoder.encode(value)
        #expect(foundation == jbird)
    }

    @Test("Keyed with nested keys")
    func decodeKeyedWithNestedKeyed() throws {
        let value = KeyedWithNestedKeyed(foo: "foo", baz: "baz", qux: "qux")
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        let foundation = try foundationEncoder.encode(value)
        let jbirdEncoder = JSON.Encoder()
        jbirdEncoder.outputFormatting = [.sortedKeys]
        let jbird = try jbirdEncoder.encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Keyed Nil")
    func encodeKeyedNil() throws {
        let value = ExplicitNilKeyed(value: nil)
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        let foundation = try foundationEncoder.encode(value)
        let jbirdEncoder = JSON.Encoder()
        jbirdEncoder.outputFormatting = [.sortedKeys]
        let jbird = try jbirdEncoder.encode(value)
        #expect(foundation == jbird)
    }

    @Test("Keyed nested unkeyed container")
    func encodeKeyedNestedUnkeyed() throws {
        let value = KeyedNestedUnkeyed(name: "foo", numbers: [1, 2, 3])
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        let foundation = try foundationEncoder.encode(value)
        let jbirdEncoder = JSON.Encoder()
        jbirdEncoder.outputFormatting = [.sortedKeys]
        let jbird = try jbirdEncoder.encode(value)
        #expect(foundation == jbird)
    }

    @Test("Repeated keyed container request merges like Foundation")
    func keyedFlattenMatchesFoundation() throws {
        let values: [TaggedGeometry] = [
            .coordinate(Coordinate(x: 3, y: 4)),
            .empty(label: "nothing")
        ]
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        let jbirdEncoder = JSON.Encoder()
        jbirdEncoder.outputFormatting = [.sortedKeys]
        for value in values {
            let foundation = try foundationEncoder.encode(value)
            let jbird = try jbirdEncoder.encode(value)
            #expect(foundation == jbird)
        }
    }

    @Test("Flattened keyed payload round-trips")
    func keyedFlattenRoundTrips() throws {
        let value = TaggedGeometry.coordinate(Coordinate(x: 3, y: 4))
        let data = try JSON.Encoder().encode(value)
        let decoded = try JSON.Decoder().decode(TaggedGeometry.self, from: data)
        #expect(decoded == value)
    }

    // Exit tests are unavailable on WebAssembly and Android, so trap tests are skipped there.
    #if !os(WASI) && !os(Android)
        @Test("Requesting an unkeyed container after a keyed one traps")
        func mismatchedContainerKindsTrap() async {
            await #expect(processExitsWith: .failure) {
                _ = try JSON.Encoder().encode(MismatchedContainers())
            }
        }
    #endif

}
