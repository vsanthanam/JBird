// JBird
// ValueDecoderTests.swift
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

@Suite("Value Decoder Tests")
struct ValueDecoderTests {

    struct SomeCodable: Codable {
        let foo: String
    }

    static let someCodableData = try! JSONEncoder().encode(SomeCodable(foo: "foo"))

    @Test("Decode String")
    func decodeString() throws {
        let value = "\n"
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(String.self, from: data)
        let jbird = try JSON.Decoder().decode(String.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                String.self,
                from: ValueDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Null")
    func decodeNull() throws {
        let value: String? = nil
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(String?.self, from: data)
        let jbird = try JSON.Decoder().decode(String?.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                String?.self,
                from: ValueDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Float")
    func decodeFloat() throws {
        let value: Float = -3.14
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(Float.self, from: data)
        let jbird = try JSON.Decoder().decode(Float.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                Float.self,
                from: ValueDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Double")
    func decodeDouble() throws {
        let value = 9.1
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(Double.self, from: data)
        let jbird = try JSON.Decoder().decode(Double.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                Double.self,
                from: ValueDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Bool")
    func decodeBool() throws {
        let value = false
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(Bool.self, from: data)
        let jbird = try JSON.Decoder().decode(Bool.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                Bool.self,
                from: ValueDecoderTests.someCodableData
            )
        }
    }

    @Suite("Decode Signed Integers")
    struct SignedIntegers {

        @Test("Decode Int")
        func decodeInt() throws {
            let value = 12
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Int.self, from: data)
            let jbird = try JSON.Decoder().decode(Int.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode Int8")
        func decodeInt8() throws {
            let value: Int8 = 94
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Int8.self, from: data)
            let jbird = try JSON.Decoder().decode(Int8.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int8.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode Int16")
        func decodeInt16() throws {
            let value: Int16 = -1029
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Int16.self, from: data)
            let jbird = try JSON.Decoder().decode(Int16.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int16.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode Int32")
        func decodeInt32() throws {
            let value: Int32 = 90210
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Int32.self, from: data)
            let jbird = try JSON.Decoder().decode(Int32.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int32.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode Int64")
        func decodeInt64() throws {
            let value: Int64 = -1_000_001
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Int64.self, from: data)
            let jbird = try JSON.Decoder().decode(Int64.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int64.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode Int128")
        @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
        func decodeInt128() throws {
            for value: Int128 in [.min, -1_000_001, .max] {
                let data = try JSONEncoder().encode(value)
                let foundation = try JSONDecoder().decode(Int128.self, from: data)
                let jbird = try JSON.Decoder().decode(Int128.self, from: data)
                #expect(foundation == jbird)
                #expect(jbird == value)
            }
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int128.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
            do {
                _ = try JSON.Decoder().decode(Int128.self, from: Data("170141183460469231731687303715884105728".utf8))
                Issue.record("170141183460469231731687303715884105728 decoded as Int128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <170141183460469231731687303715884105728> does not fit in Int128.")
                #expect(context.codingPath.isEmpty)
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(Int128.self, from: Data("170141183460469231731687303715884105728".utf8))
            }
        }

    }

    @Suite("Decode Unsigned Integers")
    struct UnsignedIntegers {

        @Test("Decode UInt")
        func decodeUInt() throws {
            let value: UInt = 12
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInt.self, from: data)
            let jbird = try JSON.Decoder().decode(UInt.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode UInt8")
        func decodeUInt8() throws {
            let value: UInt8 = 94
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInt8.self, from: data)
            let jbird = try JSON.Decoder().decode(UInt8.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt8.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode UInt16")
        func decodeUInt16() throws {
            let value: UInt16 = 1029
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInt16.self, from: data)
            let jbird = try JSON.Decoder().decode(UInt16.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt16.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode UInt32")
        func decodeUInt32() throws {
            let value: UInt32 = 90210
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInt32.self, from: data)
            let jbird = try JSON.Decoder().decode(UInt32.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt32.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode UInt64")
        func decodeUInt64() throws {
            let value: UInt64 = 1_000_001
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInt64.self, from: data)
            let jbird = try JSON.Decoder().decode(UInt64.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt64.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode UInt128")
        @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
        func decodeUInt128() throws {
            for value: UInt128 in [.min, 1_000_001, .max] {
                let data = try JSONEncoder().encode(value)
                let foundation = try JSONDecoder().decode(UInt128.self, from: data)
                let jbird = try JSON.Decoder().decode(UInt128.self, from: data)
                #expect(foundation == jbird)
                #expect(jbird == value)
            }
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt128.self,
                    from: ValueDecoderTests.someCodableData
                )
            }
            do {
                _ = try JSON.Decoder().decode(UInt128.self, from: Data("340282366920938463463374607431768211456".utf8))
                Issue.record("340282366920938463463374607431768211456 decoded as UInt128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <340282366920938463463374607431768211456> does not fit in UInt128.")
                #expect(context.codingPath.isEmpty)
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(UInt128.self, from: Data("340282366920938463463374607431768211456".utf8))
            }
            do {
                _ = try JSON.Decoder().decode(UInt128.self, from: Data("-1".utf8))
                Issue.record("-1 decoded as UInt128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <-1> does not fit in UInt128.")
                #expect(context.codingPath.isEmpty)
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(UInt128.self, from: Data("-1".utf8))
            }
        }

    }

    @Test("Decode Single Value")
    func decodeSingleValue() throws {
        let value = Transparent(foo: Transparent.Bar(baz: "qux"))
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(Transparent.self, from: data)
        let jbird = try JSON.Decoder().decode(Transparent.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                Transparent.self,
                from: ValueDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Single Value Date")
    func decodeSingleValueDate() throws {
        let value = SingleValueDate(value: Date(timeIntervalSinceReferenceDate: 1234.5))
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(SingleValueDate.self, from: data)
        let jbird = try JSON.Decoder().decode(SingleValueDate.self, from: data)
        #expect(foundation == jbird)
    }

    @Test("Decode Single Value Data")
    func decodeSingleValueData() throws {
        let value = SingleValueData(value: Data([0x01, 0x02, 0x03, 0x04]))
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(SingleValueData.self, from: data)
        let jbird = try JSON.Decoder().decode(SingleValueData.self, from: data)
        #expect(foundation == jbird)
    }

    @Test("Decode Single Value URL")
    func decodeSingleValueURL() throws {
        let value = try SingleValueURL(value: #require(URL(string: "https://example.com/path")))
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(SingleValueURL.self, from: data)
        let jbird = try JSON.Decoder().decode(SingleValueURL.self, from: data)
        #expect(foundation == jbird)
    }

    @Test("Decode Single Value Decimal")
    func decodeSingleValueDecimal() throws {
        let value = try SingleValueDecimal(value: #require(Decimal(string: "2.5")))
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(SingleValueDecimal.self, from: data)
        let jbird = try JSON.Decoder().decode(SingleValueDecimal.self, from: data)
        #expect(foundation == jbird)
    }

    @Test("Decode Single Value Scalars")
    func decodeSingleValueScalars() throws {
        let decoder = JSON.Decoder()
        #expect(try decoder.decode(SingleValue<String>.self, from: Data(#""foo""#.utf8)) == SingleValue(value: "foo"))
        #expect(try decoder.decode(SingleValue<Bool>.self, from: Data("true".utf8)) == SingleValue(value: true))
        #expect(try decoder.decode(SingleValue<Int>.self, from: Data("-12".utf8)) == SingleValue(value: -12))
        #expect(try decoder.decode(SingleValue<UInt8>.self, from: Data("255".utf8)) == SingleValue(value: 255))
        #expect(try decoder.decode(SingleValue<Double>.self, from: Data("1.5".utf8)) == SingleValue(value: 1.5))
        #expect(try decoder.decode(SingleValue<JSON.Number>.self, from: Data("1.5".utf8)) == SingleValue(value: 1.5))
        #expect(throws: DecodingError.self) {
            try decoder.decode(SingleValue<Int>.self, from: Data(#""foo""#.utf8))
        }
        #expect(throws: DecodingError.self) {
            try decoder.decode(SingleValue<UInt8>.self, from: Data("256".utf8))
        }
    }

    @Test("Decode Single Values Through Every Container Method")
    func decodeConcreteSingleValues() throws {
        struct Concrete: Decodable, Equatable {
            let values: [String?]

            init(from decoder: any Decoder) throws {
                let container = try decoder.singleValueContainer()
                values = [
                    String(container.decodeNil()),
                    try? container.decode(String.self),
                    (try? container.decode(Bool.self)).map { String($0) },
                    (try? container.decode(Double.self)).map { String($0) },
                    (try? container.decode(Float.self)).map { String($0) },
                    (try? container.decode(Int.self)).map { String($0) },
                    (try? container.decode(Int8.self)).map { String($0) },
                    (try? container.decode(Int16.self)).map { String($0) },
                    (try? container.decode(Int32.self)).map { String($0) },
                    (try? container.decode(Int64.self)).map { String($0) },
                    (try? container.decode(UInt.self)).map { String($0) },
                    (try? container.decode(UInt8.self)).map { String($0) },
                    (try? container.decode(UInt16.self)).map { String($0) },
                    (try? container.decode(UInt32.self)).map { String($0) },
                    (try? container.decode(UInt64.self)).map { String($0) }
                ]
            }
        }
        for payload in ["7", "-7", "300", "70000", "5000000000", "18446744073709551615", "1.5", "true", "null", #""foo""#, "[7]", #"{"foo": 7}"#] {
            let data = Data(payload.utf8)
            #expect(try JSONDecoder().decode(Concrete.self, from: data) == JSON.Decoder().decode(Concrete.self, from: data), "\(payload)")
            let array = Data("[\(payload), \(payload)]".utf8)
            #expect(try JSONDecoder().decode([Concrete].self, from: array) == JSON.Decoder().decode([Concrete].self, from: array), "\(payload)")
            let object = Data(#"{"foo": \#(payload)}"#.utf8)
            #expect(try JSONDecoder().decode([String: Concrete].self, from: object) == JSON.Decoder().decode([String: Concrete].self, from: object), "\(payload)")
        }
        let value = try JSON.Decoder().decode(Concrete.self, from: Data("7".utf8))
        #expect(value.values == ["false", nil, nil, "7.0", "7.0", "7", "7", "7", "7", "7", "7", "7", "7", "7", "7"])
    }

    @Test("Decode Single Value Array")
    func decodeSingleValueArray() throws {
        let value = SingleValue(value: [1, 2, 3])
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(SingleValue<[Int]>.self, from: data)
        let jbird = try JSON.Decoder().decode(SingleValue<[Int]>.self, from: data)
        #expect(foundation == jbird)
        do {
            _ = try JSON.Decoder().decode(SingleValue<[Int]>.self, from: Data(#"[1, 2, "three"]"#.utf8))
            Issue.record("A string decoded as a single value Int")
        } catch let DecodingError.typeMismatch(_, context) {
            #expect(context.codingPath.map(\.intValue) == [2])
        }
    }

}
