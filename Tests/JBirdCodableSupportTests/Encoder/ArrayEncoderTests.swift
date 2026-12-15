// JBird
// ArrayEncoderTests.swift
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

@Suite("Array Encoder Tests")
struct ArrayEncoderTests {

    @Test("Encode String Array")
    func stringArray() throws {
        let value: Strings = ["foo", "bar", "baz"]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Bool Array")
    func boolArray() throws {
        let value: Bools = [true, false, true]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Int Array")
    func intArray() throws {
        let value: Ints = [1, 2, 3]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Int8 Array")
    func int8Array() throws {
        let value: Int8s = [1, 2, 3]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Int16 Array")
    func int16Array() throws {
        let value: Int16s = [1, 2, 3]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Int32 Array")
    func int32Array() throws {
        let value: Int32s = [1, 2, 3]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Int64 Array")
    func int64Array() throws {
        let value: Int64s = [1, 2, 3]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Int128 Array")
    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
    func int128Array() throws {
        let value: Int128s = [.min, 1, .max]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
        #expect(String(decoding: jbird, as: UTF8.self) == "[-170141183460469231731687303715884105728,1,170141183460469231731687303715884105727]")
    }

    @Test("Encode UInt Array")
    func uintArray() throws {
        let value: UInts = [1, 2, 3]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode UInt8 Array")
    func uint8Array() throws {
        let value: UInt8s = [1, 2, 3]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode UInt16 Array")
    func uint16Array() throws {
        let value: UInt16s = [1, 2, 3]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode UInt32 Array")
    func uint32Array() throws {
        let value: UInt32s = [1, 2, 3]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode UInt64 Array")
    func uint64Array() throws {
        let value: UInt64s = [1, 2, 3]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode UInt128 Array")
    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
    func uint128Array() throws {
        let value: UInt128s = [.min, 1, .max]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
        #expect(String(decoding: jbird, as: UTF8.self) == "[0,1,340282366920938463463374607431768211455]")
    }

    @Test("Encode Float Array")
    func floatArray() throws {
        let value: Floats = [1.25, 2.5, 3.75]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Double Array")
    func doubleArray() throws {
        let value: Doubles = [1.25, 2.5, 3.75]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Optional Array")
    func optionalArray() throws {
        let value: Optionals<String> = ["foo", nil, "baz"]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Codable Array")
    func codableArray() throws {
        struct Foo: Codable, Equatable, ExpressibleByStringLiteral {
            let bar: String

            init(bar: String) {
                self.bar = bar
            }

            init(stringLiteral value: StringLiteralType) {
                self.init(bar: value)
            }
        }
        let value: Values<Foo> = ["foo", "bar", "baz"]
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Nested Unkeyed")
    func nestedUnkeyed() throws {
        let value = NestedUnkeyedModel(foo: "foo", int: [1, 2, 3])
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Nested Keyed")
    func decodeUnkeyedWithNestedKeyed() throws {
        let value = UnkeyedWithNestedKeyedModel(qux: "qux", foo: "foo", bar: "bar")
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        let foundation = try foundationEncoder.encode(value)
        let jbirdEncoder = JSON.Encoder()
        jbirdEncoder.outputFormatting = [.sortedKeys]
        let jbird = try jbirdEncoder.encode(value)
        #expect(foundation == jbird)
    }

    @Test("Repeated unkeyed container request merges like Foundation")
    func unkeyedFlattenMatchesFoundation() throws {
        let value = PrefixedNumbers(header: 1, rest: [2, 3, 4])
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Flattened unkeyed payload round-trips")
    func unkeyedFlattenRoundTrips() throws {
        let value = PrefixedNumbers(header: 1, rest: [2, 3, 4])
        let data = try JSON.Encoder().encode(value)
        let decoded = try JSON.Decoder().decode(PrefixedNumbers.self, from: data)
        #expect(decoded == value)
    }

    @Suite("Encode Standard Library Arrays")
    struct EncodeStandardLibraryArrays {

        static func expectParity<Element>(
            _ value: [Element],
            sourceLocation: SourceLocation = #_sourceLocation
        ) throws where Element: Codable & Equatable {
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird, sourceLocation: sourceLocation)
            #expect(try JSON.Encoder().encode(Values(value)) == jbird, sourceLocation: sourceLocation)
            #expect(try JSON.Decoder().decode([Element].self, from: jbird) == value, sourceLocation: sourceLocation)
            let nested = [value, [], value]
            let nestedFoundation = try JSONEncoder().encode(nested)
            let nestedJBird = try JSON.Encoder().encode(nested)
            #expect(nestedFoundation == nestedJBird, sourceLocation: sourceLocation)
        }

        @Test("Encode Strings")
        func encodeStrings() throws {
            try EncodeStandardLibraryArrays.expectParity(["foo", "", "bar\n\"baz\"", "a/b", "🐦"])
        }

        @Test("Encode Bools")
        func encodeBools() throws {
            try EncodeStandardLibraryArrays.expectParity([true, false, true])
        }

        @Test("Encode Floating Point Values")
        func encodeFloatingPointValues() throws {
            try EncodeStandardLibraryArrays.expectParity([3.14159, -0.1234, 0, 1e100, 5e-324] as [Double])
            try EncodeStandardLibraryArrays.expectParity([1.5, -2.25, 0, 16_777_216] as [Float])
        }

        @Test("Encode Signed Integers")
        func encodeSignedIntegers() throws {
            try EncodeStandardLibraryArrays.expectParity([Int.min, -1, 0, 1, Int.max])
            try EncodeStandardLibraryArrays.expectParity([Int8.min, -1, 0, 1, Int8.max])
            try EncodeStandardLibraryArrays.expectParity([Int16.min, -1, 0, 1, Int16.max])
            try EncodeStandardLibraryArrays.expectParity([Int32.min, -1, 0, 1, Int32.max])
            try EncodeStandardLibraryArrays.expectParity([Int64.min, -1, 0, 1, Int64.max])
        }

        @Test("Encode Unsigned Integers")
        func encodeUnsignedIntegers() throws {
            try EncodeStandardLibraryArrays.expectParity([UInt.min, 1, UInt.max])
            try EncodeStandardLibraryArrays.expectParity([UInt8.min, 1, UInt8.max])
            try EncodeStandardLibraryArrays.expectParity([UInt16.min, 1, UInt16.max])
            try EncodeStandardLibraryArrays.expectParity([UInt32.min, 1, UInt32.max])
            try EncodeStandardLibraryArrays.expectParity([UInt64.min, 1, UInt64.max])
        }

        @Test("Encode Empty Arrays")
        func encodeEmptyArrays() throws {
            try EncodeStandardLibraryArrays.expectParity([String]())
            try EncodeStandardLibraryArrays.expectParity([Int]())
            try EncodeStandardLibraryArrays.expectParity([Double]())
            try EncodeStandardLibraryArrays.expectParity([Bool]())
        }

        @Test("Encode Large Array")
        func encodeLargeArray() throws {
            try EncodeStandardLibraryArrays.expectParity(Array(-5000 ... 5000))
        }

        @Test("Encode Deeply Nested Arrays")
        func encodeDeeplyNestedArrays() throws {
            let value: [[[Double]]] = [[[1.5, 2.5], [3.5, 4.5]], [], [[5.5, 6.5]]]
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
            #expect(String(decoding: jbird, as: UTF8.self) == "[[[1.5,2.5],[3.5,4.5]],[],[[5.5,6.5]]]")
        }

        @Test("Encode Optional Elements")
        func encodeOptionalElements() throws {
            try EncodeStandardLibraryArrays.expectParity([1, nil, 3] as [Int?])
            try EncodeStandardLibraryArrays.expectParity([1.5, nil] as [Double?])
            try EncodeStandardLibraryArrays.expectParity([nil, "foo"] as [String?])
            try EncodeStandardLibraryArrays.expectParity([true, nil] as [Bool?])
        }

        @Test("Encode Numbers")
        func encodeNumbers() throws {
            let value: [JSON.Number] = [1, 2.5, -3]
            let jbird = try JSON.Encoder().encode(value)
            #expect(String(decoding: jbird, as: UTF8.self) == "[1,2.5,-3]")
            #expect(try JSON.Encoder().encode(Values(value)) == jbird)
            #expect(try JSON.Encoder().encode([value, []]) == Data("[[1,2.5,-3],[]]".utf8))
        }

        @Test("Encode Exceptional Numbers")
        func encodeExceptionalNumbers() throws {
            let value: [JSON.Number] = [1, .nan, .infinity]
            #expect(throws: EncodingError.self) {
                try JSON.Encoder().encode(value)
            }
            let converting = JSON.Encoder()
            converting.nonConformingFloatEncodingStrategy = .convertToString()
            #expect(try String(decoding: converting.encode(value), as: UTF8.self) == #"[1,"NaN","Infinity"]"#)
        }

        @Test("Encode Arrays As Unkeyed Elements")
        func encodeArraysAsUnkeyedElements() throws {
            struct Mixed: Encodable {
                func encode(to encoder: any Encoder) throws {
                    var container = encoder.unkeyedContainer()
                    try container.encode([1, 2, 3])
                    try container.encode("foo")
                    try container.encode([1.5, 2.5])
                    try container.encode([String]())
                    try container.encode(true)
                    try container.encode(["bar", "baz"])
                    try container.encode(4)
                }
            }
            let foundation = try JSONEncoder().encode(Mixed())
            let jbird = try JSON.Encoder().encode(Mixed())
            #expect(foundation == jbird)
            #expect(String(decoding: jbird, as: UTF8.self) == #"[[1,2,3],"foo",[1.5,2.5],[],true,["bar","baz"],4]"#)
        }

        @Test("Encode Other Collections Of Scalars")
        func encodeOtherCollectionsOfScalars() throws {
            let contiguous = ContiguousArray([1, 2, 3])
            #expect(try JSONEncoder().encode(contiguous) == JSON.Encoder().encode(contiguous))
            let set = Set(["foo"])
            #expect(try JSONEncoder().encode(set) == JSON.Encoder().encode(set))
        }

    }

}
