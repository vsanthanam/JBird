// JBird
// ObjectEncoderTests.swift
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

    @Suite("Encode Keyed Generic Values")
    struct EncodeKeyedGenericValues {

        struct Arrays<Element>: Codable, Equatable where Element: Codable & Equatable {
            let values: [Element]
            let optional: [Element]?
        }

        static func expectParity(
            _ value: some Encodable,
            sourceLocation: SourceLocation = #_sourceLocation
        ) throws {
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = [.sortedKeys]
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = [.sortedKeys]
            let foundation = try foundationEncoder.encode(value)
            let jbird = try jbirdEncoder.encode(value)
            #expect(foundation == jbird, sourceLocation: sourceLocation)
        }

        static func expectArrayParity<Element>(
            _ values: [Element],
            sourceLocation: SourceLocation = #_sourceLocation
        ) throws where Element: Codable & Equatable {
            try expectParity(KeyedValue(value: values), sourceLocation: sourceLocation)
            try expectParity(Arrays(values: values, optional: values), sourceLocation: sourceLocation)
            try expectParity(Arrays(values: values, optional: nil), sourceLocation: sourceLocation)
            try expectParity(["foo": values, "bar": []], sourceLocation: sourceLocation)
            let value = Arrays(values: values, optional: values)
            let decoded = try JSON.Decoder().decode(Arrays<Element>.self, from: JSON.Encoder().encode(value))
            #expect(decoded == value, sourceLocation: sourceLocation)
        }

        @Test("Keyed Scalars")
        func keyedScalars() throws {
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: "foo/bar"))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: true))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: 1.5))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: Float(2.5)))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: Int.min))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: Int8.min))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: Int16.min))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: Int32.min))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: Int64.min))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: UInt.max))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: UInt8.max))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: UInt16.max))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: UInt32.max))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: UInt64.max))
            let jbird = try JSON.Encoder().encode(KeyedValue(value: UInt64.max))
            #expect(String(decoding: jbird, as: UTF8.self) == #"{"value":18446744073709551615}"#)
        }

        @Test("Keyed Optional Scalars")
        func keyedOptionalScalars() throws {
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: String?.some("foo")))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: String?.none))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: Int?.some(1)))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: Double?.some(1.5)))
            try EncodeKeyedGenericValues.expectParity(KeyedValue(value: Double?.none))
        }

        @Test("Keyed Numbers")
        func keyedNumbers() throws {
            let conforming = try JSON.Encoder().encode(KeyedValue(value: JSON.Number(42)))
            #expect(String(decoding: conforming, as: UTF8.self) == #"{"value":42}"#)
            #expect(throws: EncodingError.self) {
                try JSON.Encoder().encode(KeyedValue(value: JSON.Number.nan))
            }
            let converting = JSON.Encoder()
            converting.nonConformingFloatEncodingStrategy = .convertToString()
            let exceptional = try converting.encode(KeyedValue(value: JSON.Number.nan))
            #expect(String(decoding: exceptional, as: UTF8.self) == #"{"value":"NaN"}"#)
        }

        @Test("Keyed Strings")
        func keyedStrings() throws {
            try EncodeKeyedGenericValues.expectArrayParity(["foo", "", "bar\n\"baz\"", "a/b", "🐦"])
        }

        @Test("Keyed Bools")
        func keyedBools() throws {
            try EncodeKeyedGenericValues.expectArrayParity([true, false, true])
        }

        @Test("Keyed Floating Point Values")
        func keyedFloatingPointValues() throws {
            try EncodeKeyedGenericValues.expectArrayParity([3.14159, -0.1234, 0, 1e100, 5e-324] as [Double])
            try EncodeKeyedGenericValues.expectArrayParity([1.5, -2.25, 0, 16_777_216] as [Float])
            try EncodeKeyedGenericValues.expectArrayParity([[1.5, 2.5], [], [3.5]])
        }

        @Test("Keyed Integers")
        func keyedIntegers() throws {
            try EncodeKeyedGenericValues.expectArrayParity([Int.min, -1, 0, 1, Int.max])
            try EncodeKeyedGenericValues.expectArrayParity([Int8.min, -1, 0, 1, Int8.max])
            try EncodeKeyedGenericValues.expectArrayParity([Int16.min, -1, 0, 1, Int16.max])
            try EncodeKeyedGenericValues.expectArrayParity([Int32.min, -1, 0, 1, Int32.max])
            try EncodeKeyedGenericValues.expectArrayParity([Int64.min, -1, 0, 1, Int64.max])
            try EncodeKeyedGenericValues.expectArrayParity([UInt.min, 1, UInt.max])
            try EncodeKeyedGenericValues.expectArrayParity([UInt8.min, 1, UInt8.max])
            try EncodeKeyedGenericValues.expectArrayParity([UInt16.min, 1, UInt16.max])
            try EncodeKeyedGenericValues.expectArrayParity([UInt32.min, 1, UInt32.max])
            try EncodeKeyedGenericValues.expectArrayParity([UInt64.min, 1, UInt64.max])
        }

        @Test("Keyed Empty Arrays")
        func keyedEmptyArrays() throws {
            try EncodeKeyedGenericValues.expectArrayParity([String]())
            try EncodeKeyedGenericValues.expectArrayParity([Int]())
            try EncodeKeyedGenericValues.expectArrayParity([Double]())
        }

        @Test("Keyed Array With Exceptional Value")
        func keyedArrayWithExceptionalValue() throws {
            let value = KeyedValue(value: [1.5, .nan, 2.5])
            #expect(throws: EncodingError.self) {
                try JSONEncoder().encode(value)
            }
            do {
                _ = try JSON.Encoder().encode(value)
                Issue.record("A keyed NaN was encoded")
            } catch let EncodingError.invalidValue(_, context) {
                #expect(context.codingPath.first?.stringValue == "value")
                #expect(context.codingPath.map(\.intValue) == [nil, 1])
            }
            let nullifying = JSON.Encoder()
            nullifying.nonConformingFloatEncodingStrategy = .useNull
            #expect(try String(decoding: nullifying.encode(value), as: UTF8.self) == #"{"value":[1.5,null,2.5]}"#)
            let converting = JSON.Encoder()
            converting.nonConformingFloatEncodingStrategy = .convertToString()
            #expect(try String(decoding: converting.encode(value), as: UTF8.self) == #"{"value":[1.5,"NaN",2.5]}"#)
        }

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
