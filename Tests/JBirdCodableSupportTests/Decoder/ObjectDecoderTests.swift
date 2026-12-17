// JBird
// ObjectDecoderTests.swift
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

@Suite("Object Decoder Tests")
struct ObjectDecoderTests {

    struct SomeCodable: Codable, Equatable {
        let foo: String
    }

    static let someCodableData = try! JSONEncoder().encode(KeyedValue(value: SomeCodable(foo: "bar")))

    @Test("Decode Keyed String")
    func keyedString() throws {
        let value = KeyedString(value: "foo")
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(KeyedString.self, from: data)
        let jbird = try JSON.Decoder().decode(KeyedString.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                KeyedString.self,
                from: ObjectDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Keyed Bool")
    func keyedBool() throws {
        let value = KeyedBool(value: false)
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(KeyedBool.self, from: data)
        let jbird = try JSON.Decoder().decode(KeyedBool.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                KeyedBool.self,
                from: ObjectDecoderTests.someCodableData
            )
        }
    }

    @Suite("Decode Keyed Signed Integers")
    struct SignedIntegers {

        @Test("Keyed Int")
        func keyedInt() throws {
            let value = KeyedInt(value: 42)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedInt.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedInt.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedInt.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
        }

        @Test("Keyed Int8")
        func keyedInt8() throws {
            let value = KeyedInt8(value: -1)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedInt8.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedInt8.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedInt8.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
        }

        @Test("Keyed Int16")
        func keyedInt16() throws {
            let value = KeyedInt16(value: -3)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedInt16.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedInt16.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedInt16.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
        }

        @Test("Keyed Int32")
        func keyedInt32() throws {
            let value = KeyedInt32(value: -1000)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedInt32.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedInt32.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedInt32.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
        }

        @Test("Keyed Int64")
        func keyedInt64() throws {
            let value = KeyedInt64(value: -9000)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedInt64.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedInt64.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedInt64.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
        }

        @Test("Keyed Int128")
        @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
        func keyedInt128() throws {
            for value in [KeyedInt128(value: .min), KeyedInt128(value: -9000), KeyedInt128(value: .max)] {
                let data = try JSONEncoder().encode(value)
                let foundation = try JSONDecoder().decode(KeyedInt128.self, from: data)
                let jbird = try JSON.Decoder().decode(KeyedInt128.self, from: data)
                #expect(foundation == jbird)
                #expect(jbird == value)
            }
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedInt128.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
            do {
                _ = try JSON.Decoder().decode(KeyedInt128.self, from: Data(#"{"value":170141183460469231731687303715884105728}"#.utf8))
                Issue.record("170141183460469231731687303715884105728 decoded as Int128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <170141183460469231731687303715884105728> does not fit in Int128.")
                #expect(context.codingPath.map(\.stringValue) == ["value"])
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(KeyedInt128.self, from: Data(#"{"value":170141183460469231731687303715884105728}"#.utf8))
            }
            do {
                _ = try JSON.Decoder().decode(KeyedInt128.self, from: Data(#"{"value":-170141183460469231731687303715884105729}"#.utf8))
                Issue.record("-170141183460469231731687303715884105729 decoded as Int128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <-170141183460469231731687303715884105729> does not fit in Int128.")
                #expect(context.codingPath.map(\.stringValue) == ["value"])
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(KeyedInt128.self, from: Data(#"{"value":-170141183460469231731687303715884105729}"#.utf8))
            }
        }

    }

    @Suite("Decode Keyed Unsigned Integers")
    struct UnsignedIntegers {

        @Test("Keyed UInt")
        func keyedUInt() throws {
            let value = KeyedUInt(value: 42)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedUInt.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedUInt.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedUInt.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
        }

        @Test("Keyed UInt8")
        func keyedUInt8() throws {
            let value = KeyedUInt8(value: 200)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedUInt8.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedUInt8.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedUInt8.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
        }

        @Test("Keyed UInt16")
        func keyedUInt16() throws {
            let value = KeyedUInt16(value: 65000)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedUInt16.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedUInt16.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedUInt16.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
        }

        @Test("Keyed UInt32")
        func keyedUInt32() throws {
            let value = KeyedUInt32(value: 1_000_000)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedUInt32.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedUInt32.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedUInt32.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
        }

        @Test("Keyed UInt64")
        func keyedUInt64() throws {
            let value = KeyedUInt64(value: 1_000_000_000)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedUInt64.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedUInt64.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedUInt64.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
        }

        @Test("Keyed UInt128")
        @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
        func keyedUInt128() throws {
            for value in [KeyedUInt128(value: .min), KeyedUInt128(value: 1_000_000_000), KeyedUInt128(value: .max)] {
                let data = try JSONEncoder().encode(value)
                let foundation = try JSONDecoder().decode(KeyedUInt128.self, from: data)
                let jbird = try JSON.Decoder().decode(KeyedUInt128.self, from: data)
                #expect(foundation == jbird)
                #expect(jbird == value)
            }
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    KeyedUInt128.self,
                    from: ObjectDecoderTests.someCodableData
                )
            }
            do {
                _ = try JSON.Decoder().decode(KeyedUInt128.self, from: Data(#"{"value":340282366920938463463374607431768211456}"#.utf8))
                Issue.record("340282366920938463463374607431768211456 decoded as UInt128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <340282366920938463463374607431768211456> does not fit in UInt128.")
                #expect(context.codingPath.map(\.stringValue) == ["value"])
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(KeyedUInt128.self, from: Data(#"{"value":340282366920938463463374607431768211456}"#.utf8))
            }
            do {
                _ = try JSON.Decoder().decode(KeyedUInt128.self, from: Data(#"{"value":-1}"#.utf8))
                Issue.record("-1 decoded as UInt128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <-1> does not fit in UInt128.")
                #expect(context.codingPath.map(\.stringValue) == ["value"])
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(KeyedUInt128.self, from: Data(#"{"value":-1}"#.utf8))
            }
        }

    }

    @Test("Decode Keyed Float")
    func keyedFloat() throws {
        let value = KeyedFloat(value: 1.5)
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(KeyedFloat.self, from: data)
        let jbird = try JSON.Decoder().decode(KeyedFloat.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                KeyedFloat.self,
                from: ObjectDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Keyed Double")
    func keyedDouble() throws {
        let value = KeyedDouble(value: 1.2)
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(KeyedDouble.self, from: data)
        let jbird = try JSON.Decoder().decode(KeyedDouble.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                KeyedDouble.self,
                from: ObjectDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Keyed Codable")
    func keyedCodable() throws {
        let value = KeyedValue<Int>(value: 12)
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(KeyedValue<Int>.self, from: data)
        let jbird = try JSON.Decoder().decode(KeyedValue<Int>.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                KeyedValue<Int>.self,
                from: ObjectDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Keyed Subclass")
    func keyedSubClass() throws {
        let value = SomeSub(foo: "bar", bar: "foo", qux: .init(quux: false, grault: 1.2))
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(SomeSub.self, from: data)
        let jbird = try JSON.Decoder().decode(SomeSub.self, from: data)
        #expect(foundation == jbird)
    }

    @Test("Decode Keyed Subclass With Key")
    func keyedSubClassWithKey() throws {
        let value = SomeSubWithKey(foo: "bar", bar: "foo", qux: .init(quux: false, grault: 1.2))
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(SomeSubWithKey.self, from: data)
        let jbird = try JSON.Decoder().decode(SomeSubWithKey.self, from: data)
        #expect(foundation == jbird)
    }

    @Test("Decode Keyed with nested keys")
    func decodeKeyedWithNestedKeyed() throws {
        let value = KeyedWithNestedKeyed(foo: "foo", baz: "baz", qux: "qux")
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(KeyedWithNestedKeyed.self, from: data)
        let jbird = try JSON.Decoder().decode(KeyedWithNestedKeyed.self, from: data)
        #expect(foundation == jbird)
    }

    @Test("Decode Keyed nested unkeyed container")
    func decodeKeyedNestedUnkeyed() throws {
        let value = KeyedNestedUnkeyed(name: "foo", numbers: [1, 2, 3])
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(KeyedNestedUnkeyed.self, from: data)
        let jbird = try JSON.Decoder().decode(KeyedNestedUnkeyed.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                KeyedNestedUnkeyed.self,
                from: ObjectDecoderTests.someCodableData
            )
        }
    }

    @Suite("Decode Keyed Arrays")
    struct DecodeKeyedArrays {

        struct Arrays<Element>: Codable, Equatable where Element: Codable & Equatable {
            let values: [Element]
            let optional: [Element]?
        }

        static func expectParity<Element>(
            _ values: [Element],
            sourceLocation: SourceLocation = #_sourceLocation
        ) throws where Element: Codable & Equatable {
            let value = Arrays(values: values, optional: values)
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Arrays<Element>.self, from: data)
            let jbird = try JSON.Decoder().decode(Arrays<Element>.self, from: data)
            #expect(foundation == jbird, sourceLocation: sourceLocation)
            #expect(jbird == value, sourceLocation: sourceLocation)
        }

        @Test("Keyed Strings")
        func keyedStrings() throws {
            try DecodeKeyedArrays.expectParity(["foo", "", "bar\n\"baz\"", "🐦"])
        }

        @Test("Keyed Bools")
        func keyedBools() throws {
            try DecodeKeyedArrays.expectParity([true, false, true])
        }

        @Test("Keyed Floating Point Values")
        func keyedFloatingPointValues() throws {
            try DecodeKeyedArrays.expectParity([3.14159, -0.1234, 0, 1e100, 5e-324] as [Double])
            try DecodeKeyedArrays.expectParity([1.5, -2.25, 0, 16_777_216] as [Float])
        }

        @Test("Keyed Integers")
        func keyedIntegers() throws {
            try DecodeKeyedArrays.expectParity([Int.min, -1, 0, 1, Int.max])
            try DecodeKeyedArrays.expectParity([Int8.min, -1, 0, 1, Int8.max])
            try DecodeKeyedArrays.expectParity([Int16.min, -1, 0, 1, Int16.max])
            try DecodeKeyedArrays.expectParity([Int32.min, -1, 0, 1, Int32.max])
            try DecodeKeyedArrays.expectParity([Int64.min, -1, 0, 1, Int64.max])
            try DecodeKeyedArrays.expectParity([UInt.min, 1, UInt.max])
            try DecodeKeyedArrays.expectParity([UInt8.min, 1, UInt8.max])
            try DecodeKeyedArrays.expectParity([UInt16.min, 1, UInt16.max])
            try DecodeKeyedArrays.expectParity([UInt32.min, 1, UInt32.max])
            try DecodeKeyedArrays.expectParity([UInt64.min, 1, UInt64.max])
        }

        @Test("Keyed Optional Arrays")
        func keyedOptionalArrays() throws {
            let missing = Data(#"{"values": [1, 2]}"#.utf8)
            let null = Data(#"{"values": [1, 2], "optional": null}"#.utf8)
            let present = Data(#"{"values": [1, 2], "optional": [3]}"#.utf8)
            #expect(try JSON.Decoder().decode(Arrays<Int>.self, from: missing) == Arrays(values: [1, 2], optional: nil))
            #expect(try JSON.Decoder().decode(Arrays<Int>.self, from: null) == Arrays(values: [1, 2], optional: nil))
            #expect(try JSON.Decoder().decode(Arrays<Int>.self, from: present) == Arrays(values: [1, 2], optional: [3]))
        }

        @Test("Keyed Mismatched Element")
        func keyedMismatchedElement() throws {
            do {
                _ = try JSON.Decoder().decode(Arrays<Int>.self, from: Data(#"{"values": [1, "two"]}"#.utf8))
                Issue.record("A string decoded as a keyed Int")
            } catch let DecodingError.typeMismatch(_, context) {
                #expect(context.codingPath.map(\.stringValue) == ["values", "1"])
                #expect(context.codingPath.map(\.intValue) == [nil, 1])
            }
        }

    }

}
