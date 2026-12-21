// JBird
// ValueEncoderTests.swift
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

@Suite("Value Encoder Tests")
struct ValueEncoderTests {

    @Suite("Encode Booleans")
    struct Bools {

        @Test("Encode True")
        func encodeTrue() throws {
            let value = true
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode False")
        func encodeFalse() throws {
            let value = false
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

    }

    @Suite("Encode Signed Integers")
    struct SignedIntegers {

        @Test("Encode Int")
        func encodeInt() throws {
            let value = Int.max
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode Int8")
        func encodeInt8() throws {
            let value: Int8 = 32
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode Int16")
        func encodeInt16() throws {
            let value: Int16 = 64
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode Int32")
        func encodeInt32() throws {
            let value: Int32 = 128
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode Int64")
        func encodeInt64() throws {
            let value: Int64 = -256
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode Int128")
        @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
        func encodeInt128() throws {
            for value: Int128 in [.min, -256, .max] {
                let foundation = try JSONEncoder().encode(value)
                let jbird = try JSON.Encoder().encode(value)
                #expect(foundation == jbird)
                #expect(String(decoding: jbird, as: UTF8.self) == value.description)
            }
        }
    }

    @Suite("Encode Unsigned Integers")
    struct UnsignedIntegers {

        @Test("Encode UInt")
        func encodeUInt() throws {
            let value: UInt = 1029
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode UInt8")
        func encodeUInt8() throws {
            let value: UInt8 = 32
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode UInt16")
        func encodeUInt16() throws {
            let value: UInt16 = 64
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode UInt32")
        func encodeUInt32() throws {
            let value: UInt32 = 128
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode UInt64")
        func encodeUInt64() throws {
            let value: UInt64 = 256
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode UInt128")
        @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
        func encodeUInt128() throws {
            for value: UInt128 in [.min, 256, .max] {
                let foundation = try JSONEncoder().encode(value)
                let jbird = try JSON.Encoder().encode(value)
                #expect(foundation == jbird)
                #expect(String(decoding: jbird, as: UTF8.self) == value.description)
            }
        }
    }

    @Test("Encode Double")
    func encodeDouble() throws {
        let value = -0.00000023
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Float")
    func encodeFloat() throws {
        let value: Float = 121.2e14
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Suite("Encode String")
    struct EncodeStrings {

        @Test("Regular String")
        func regular() throws {
            let value = "abcdefgHIJKLMNOPqrstuvWXYZ"
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Beyond BMP String")
        func emoji() throws {
            let value = "Hello 😉"
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Escaped String")
        func escaped() throws {
            let value = "\"\n\t\""
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Control Characters")
        func controlCharacters() throws {
            var value = ""
            for scalar in 0..<0x80 {
                value.unicodeScalars.append(Unicode.Scalar(UInt8(scalar)))
            }
            let sortingEncoder = JSON.Encoder()
            sortingEncoder.outputFormatting = [.sortedKeys]
            let jbird = try JSON.Encoder().encode(value)
            #expect(try JSON(jbird) == .string(value))
            #expect(try JSON(jbird) == JSON(JSONEncoder().encode(value)))
            for payload in [[value: value], [value + value: value + "/" + value]] {
                let unsorted = try JSON.Encoder().encode(payload)
                #expect(try unsorted == sortingEncoder.encode(payload))
                #expect(try JSON(unsorted) == JSON(JSONEncoder().encode(payload)))
            }
            for scalar in 0..<0x80 {
                let single = String(Unicode.Scalar(UInt8(scalar)))
                #expect(try JSON.Encoder().encode([single]) == sortingEncoder.encode([single]), "\(scalar)")
                #expect(try JSON.Encoder().encode([single: single]) == sortingEncoder.encode([single: single]), "\(scalar)")
                #expect(try JSON(JSON.Encoder().encode([single: single])) == .object([single: .string(single)]), "\(scalar)")
            }
        }
    }

    @Test("Encode Optional")
    func optional() throws {
        let value: String? = nil
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Codable")
    func encodeCodable() throws {
        struct SomeCodable: Codable {
            var foo = "bar"
        }
        let value = SomeCodable()
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Unkeyed Super Encoder")
    func encodeUnkeyedSuper() throws {
        let value = UnkeyedSub(foo: "bar", bar: "foo")
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Single Value")
    func encodeSingleValue() throws {
        let value = Transparent(foo: Transparent.Bar(baz: "qux"))
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
    }

    @Test("Encode Single Value Date")
    func encodeSingleValueDate() throws {
        let value = SingleValueDate(value: Date(timeIntervalSinceReferenceDate: 1234.5))
        let jbird = try JSON.Encoder().encode(value)
        let decoded = try JSONDecoder().decode(SingleValueDate.self, from: jbird)
        #expect(decoded == value)
    }

    @Test("Encode Single Value Data")
    func encodeSingleValueData() throws {
        let value = SingleValueData(value: Data([0x01, 0x02, 0x03, 0x04]))
        let jbird = try JSON.Encoder().encode(value)
        let decoded = try JSONDecoder().decode(SingleValueData.self, from: jbird)
        #expect(decoded == value)
    }

    @Test("Encode Single Value URL")
    func encodeSingleValueURL() throws {
        let value = try SingleValueURL(value: #require(URL(string: "https://example.com/path")))
        let jbird = try JSON.Encoder().encode(value)
        let decoded = try JSONDecoder().decode(SingleValueURL.self, from: jbird)
        #expect(decoded == value)
    }

    @Test("Encode Single Value Decimal")
    func encodeSingleValueDecimal() throws {
        let value = try SingleValueDecimal(value: #require(Decimal(string: "2.5")))
        let jbird = try JSON.Encoder().encode(value)
        let decoded = try JSONDecoder().decode(SingleValueDecimal.self, from: jbird)
        #expect(decoded == value)
    }

    @Test("Encode Single Value Scalars")
    func encodeSingleValueScalars() throws {
        #expect(try JSONEncoder().encode(SingleValue(value: "foo/bar")) == JSON.Encoder().encode(SingleValue(value: "foo/bar")))
        #expect(try JSONEncoder().encode(SingleValue(value: true)) == JSON.Encoder().encode(SingleValue(value: true)))
        #expect(try JSONEncoder().encode(SingleValue(value: -12)) == JSON.Encoder().encode(SingleValue(value: -12)))
        #expect(try JSONEncoder().encode(SingleValue(value: UInt8.max)) == JSON.Encoder().encode(SingleValue(value: UInt8.max)))
        #expect(try JSONEncoder().encode(SingleValue(value: UInt64.max)) == JSON.Encoder().encode(SingleValue(value: UInt64.max)))
        #expect(try JSONEncoder().encode(SingleValue(value: 1.5)) == JSON.Encoder().encode(SingleValue(value: 1.5)))
        #expect(try JSONEncoder().encode(SingleValue(value: Float(2.5))) == JSON.Encoder().encode(SingleValue(value: Float(2.5))))
        #expect(try JSONEncoder().encode(SingleValue(value: Int?.some(3))) == JSON.Encoder().encode(SingleValue(value: Int?.some(3))))
        #expect(try JSONEncoder().encode(SingleValue(value: Int?.none)) == JSON.Encoder().encode(SingleValue(value: Int?.none)))
        let number = try JSON.Encoder().encode(SingleValue(value: JSON.Number(42)))
        #expect(String(decoding: number, as: UTF8.self) == "42")
    }

    @Test("Encode 128-Bit Integers Through Every Container Method", arguments: 0..<4)
    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
    func encodeConcreteWideIntegers(shape: Int) throws {
        struct Wide: Encodable {
            enum CodingKeys: String, CodingKey {
                case signed, unsigned
            }

            let shape: Int

            func encode(to encoder: any Encoder) throws {
                switch shape {
                case 0:
                    var container = encoder.singleValueContainer()
                    try container.encode(Int128.min)
                case 1:
                    var container = encoder.singleValueContainer()
                    try container.encode(UInt128.max)
                case 2:
                    var container = encoder.unkeyedContainer()
                    try container.encode(Int128.min)
                    try container.encode(UInt128.max)
                    var nested = container.nestedUnkeyedContainer()
                    try nested.encode(Int128.max)
                    try container.encode(Int128.min)
                    try container.encode(UInt128.max)
                default:
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encode(Int128.max, forKey: .signed)
                    try container.encode(UInt128.min, forKey: .unsigned)
                    try container.encode(Int128.min, forKey: .signed)
                    try container.encode(UInt128.max, forKey: .unsigned)
                }
            }
        }
        let value = Wide(shape: shape)
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        let jbirdEncoder = JSON.Encoder()
        jbirdEncoder.outputFormatting = [.sortedKeys]
        for payload in [[value], [value, value]] {
            let foundation = try foundationEncoder.encode(payload)
            #expect(try jbirdEncoder.encode(payload) == foundation)
            let unsorted = try JSON.Encoder().encode(payload)
            #expect(try JSON(unsorted) == JSON(foundation))
            #expect(unsorted.sorted() == foundation.sorted())
        }
        let foundation = try foundationEncoder.encode(["foo": value])
        #expect(try jbirdEncoder.encode(["foo": value]) == foundation)
        #expect(try JSON(JSON.Encoder().encode(["foo": value])) == JSON(foundation))
        #expect(try JSON(JSON.Encoder().encode(value)) == JSON(jbirdEncoder.encode(value)))
    }

    @Test("Encode Single Values Through Every Container Method")
    func encodeConcreteSingleValues() throws {
        struct Concrete: Encodable {
            let write: (inout any SingleValueEncodingContainer) throws -> Void

            func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                try write(&container)
            }
        }
        let values = [
            Concrete { try $0.encodeNil() },
            Concrete { try $0.encode(true) },
            Concrete { try $0.encode("foo/bar") },
            Concrete { try $0.encode(1.5) },
            Concrete { try $0.encode(Float(2.5)) },
            Concrete { try $0.encode(Int(-1)) },
            Concrete { try $0.encode(Int8(-2)) },
            Concrete { try $0.encode(Int16(-3)) },
            Concrete { try $0.encode(Int32(-4)) },
            Concrete { try $0.encode(Int64(-5)) },
            Concrete { try $0.encode(UInt(1)) },
            Concrete { try $0.encode(UInt8(2)) },
            Concrete { try $0.encode(UInt16(3)) },
            Concrete { try $0.encode(UInt32(4)) },
            Concrete { try $0.encode(UInt64(5)) },
            Concrete { try $0.encode([1, 2, 3]) },
            Concrete { try $0.encode(KeyedValue(value: "foo")) }
        ]
        for value in values {
            #expect(try JSONEncoder().encode(value) == JSON.Encoder().encode(value))
            #expect(try JSONEncoder().encode([value, value]) == JSON.Encoder().encode([value, value]))
            #expect(try JSONEncoder().encode(["foo": value]) == JSON.Encoder().encode(["foo": value]))
        }
        #expect(try JSONEncoder().encode(values) == JSON.Encoder().encode(values))
    }

    @Test("Encode Single Value Array")
    func encodeSingleValueArray() throws {
        #expect(try JSONEncoder().encode(SingleValue(value: [1, 2, 3])) == JSON.Encoder().encode(SingleValue(value: [1, 2, 3])))
        #expect(try JSONEncoder().encode(SingleValue(value: [1.5, 2.5])) == JSON.Encoder().encode(SingleValue(value: [1.5, 2.5])))
        #expect(try JSONEncoder().encode(SingleValue(value: ["foo", "bar"])) == JSON.Encoder().encode(SingleValue(value: ["foo", "bar"])))
        #expect(try JSONEncoder().encode(SingleValue(value: [Bool]())) == JSON.Encoder().encode(SingleValue(value: [Bool]())))
        let value = SingleValue(value: [1.5, 2.5, .nan])
        do {
            _ = try JSON.Encoder().encode(value)
            Issue.record("A single value NaN was encoded")
        } catch let EncodingError.invalidValue(_, context) {
            #expect(context.codingPath.map(\.intValue) == [2])
        }
        let nullifying = JSON.Encoder()
        nullifying.nonConformingFloatEncodingStrategy = .useNull
        #expect(try String(decoding: nullifying.encode(value), as: UTF8.self) == "[1.5,2.5,null]")
    }

    @Test("Encode Root Numbers")
    func encodeRootNumbers() throws {
        #expect(try String(decoding: JSON.Encoder().encode(JSON.Number(42)), as: UTF8.self) == "42")
        #expect(try String(decoding: JSON.Encoder().encode(JSON.Number(1.5)), as: UTF8.self) == "1.5")
        #expect(try String(decoding: JSON.Encoder().encode(JSON.Number?.some(JSON.Number(42))), as: UTF8.self) == "42")
        #expect(throws: EncodingError.self) {
            try JSON.Encoder().encode(JSON.Number.nan)
        }
        let converting = JSON.Encoder()
        converting.nonConformingFloatEncodingStrategy = .convertToString()
        #expect(try String(decoding: converting.encode(JSON.Number.nan), as: UTF8.self) == #""NaN""#)
    }

    @Test("Repeated single value container request reuses like Foundation")
    func singleValueForwarderMatchesFoundation() throws {
        let value = ForwardedSingleValue(value: "hello")
        let foundation = try JSONEncoder().encode(value)
        let jbird = try JSON.Encoder().encode(value)
        #expect(foundation == jbird)
        #expect(String(decoding: jbird, as: UTF8.self) == #""hello""#)
    }

    @Test("Forwarded single value round-trips")
    func singleValueForwarderRoundTrips() throws {
        let value = ForwardedSingleValue(value: "hello")
        let data = try JSON.Encoder().encode(value)
        let decoded = try JSON.Decoder().decode(ForwardedSingleValue.self, from: data)
        #expect(decoded == value)
    }

    @Test("Writing once across two reused single value containers succeeds")
    func writeOnceAcrossReusedContainers() throws {
        // The first container is vended and discarded without writing; the
        // wrapped value writes through a second, reused container. A single
        // write total must succeed — only a *second* write should trap.
        struct DiscardsFirstContainer: Encodable {
            func encode(to encoder: any Encoder) throws {
                _ = encoder.singleValueContainer()
                var second = encoder.singleValueContainer()
                try second.encode(42)
            }
        }
        let data = try JSON.Encoder().encode(DiscardsFirstContainer())
        #expect(String(decoding: data, as: UTF8.self) == "42")
    }

    // Exit tests are unavailable on WebAssembly and Android, so trap tests are skipped there.
    #if !os(WASI) && !os(Android)
        @Test("Writing twice through reused single value containers traps")
        func doubleSingleValueWriteTraps() async {
            await #expect(processExitsWith: .failure) {
                _ = try JSON.Encoder().encode(DoubleSingleValueWrite())
            }
        }
    #endif

}
