// JBird
// NumberParityTests.swift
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

@Suite("Number Parity Tests")
struct NumberParityTests {

    struct Keyed<T>: Codable where T: Codable {
        let value: T
    }

    struct Single<T>: Codable where T: Codable {

        let value: T

        init(value: T) {
            self.value = value
        }

        init(from decoder: any Decoder) throws {
            value = try decoder.singleValueContainer().decode(T.self)
        }

        func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        }

    }

    static func expectParity<T>(
        _ type: T.Type,
        _ literal: String,
        sourceLocation: SourceLocation = #_sourceLocation
    ) where T: Codable & Equatable {
        let foundation = JSONDecoder()
        let jbird = JSON.Decoder()
        let attempts: [(String, Result<T, any Error>, Result<T, any Error>)] = [
            (
                "root",
                Result { try foundation.decode(T.self, from: Data(literal.utf8)) },
                Result { try jbird.decode(T.self, from: Data(literal.utf8)) }
            ),
            (
                "unkeyed",
                Result { try foundation.decode([T].self, from: Data("[\(literal)]".utf8))[0] },
                Result { try jbird.decode([T].self, from: Data("[\(literal)]".utf8))[0] }
            ),
            (
                "keyed",
                Result { try foundation.decode(Keyed<T>.self, from: Data(#"{"value":\#(literal)}"#.utf8)).value },
                Result { try jbird.decode(Keyed<T>.self, from: Data(#"{"value":\#(literal)}"#.utf8)).value }
            ),
            (
                "single",
                Result { try foundation.decode(Single<T>.self, from: Data(literal.utf8)).value },
                Result { try jbird.decode(Single<T>.self, from: Data(literal.utf8)).value }
            ),
        ]
        for (position, expected, actual) in attempts {
            switch (expected, actual) {
            case let (.success(expected), .success(actual)):
                #expect(actual == expected, "\(T.self) from \(literal) (\(position))", sourceLocation: sourceLocation)
            case (.failure, .failure(DecodingError.dataCorrupted)):
                break
            case let (.failure, .failure(error)):
                Issue.record("\(T.self) from \(literal) (\(position)) threw \(error) rather than dataCorrupted", sourceLocation: sourceLocation)
            case let (.success(expected), .failure(error)):
                Issue.record("\(T.self) from \(literal) (\(position)) threw \(error) but Foundation decoded \(expected)", sourceLocation: sourceLocation)
            case let (.failure(error), .success(actual)):
                Issue.record("\(T.self) from \(literal) (\(position)) decoded \(actual) but Foundation threw \(error)", sourceLocation: sourceLocation)
            }
        }
    }

    static func expectEncodingParity(
        _ value: some Codable,
        sourceLocation: SourceLocation = #_sourceLocation
    ) throws {
        let foundation = JSONEncoder()
        let jbird = JSON.Encoder()
        #expect(try String(decoding: jbird.encode(value), as: UTF8.self) == String(decoding: foundation.encode(value), as: UTF8.self), sourceLocation: sourceLocation)
        #expect(try String(decoding: jbird.encode([value]), as: UTF8.self) == String(decoding: foundation.encode([value]), as: UTF8.self), sourceLocation: sourceLocation)
        #expect(try String(decoding: jbird.encode(Keyed(value: value)), as: UTF8.self) == String(decoding: foundation.encode(Keyed(value: value)), as: UTF8.self), sourceLocation: sourceLocation)
        #expect(try String(decoding: jbird.encode(Single(value: value)), as: UTF8.self) == String(decoding: foundation.encode(Single(value: value)), as: UTF8.self), sourceLocation: sourceLocation)
    }

    static let integerLiterals = [
        "0",
        "-0",
        "-0.0",
        "1",
        "-1",
        "1.0",
        "1e2",
        "1.5",
        "1e-2",
        "127",
        "128",
        "-128",
        "-129",
        "255",
        "256",
        "300",
        "32767",
        "32768",
        "-32768",
        "-32769",
        "65535",
        "65536",
        "2147483647",
        "2147483648",
        "-2147483648",
        "-2147483649",
        "4294967295",
        "4294967296",
        "9223372036854775807",
        "9223372036854775808",
        "-9223372036854775808",
        "-9223372036854775809",
        "18446744073709551615",
        "18446744073709551616",
        "10000000000000000000000e-10",
        "1.152921504606847e+18",
        "1e400",
        "123456789012345678901234567890",
    ]

    @Test("Integers Decode Like Foundation", arguments: integerLiterals)
    func integers(literal: String) {
        Self.expectParity(Int.self, literal)
        Self.expectParity(Int8.self, literal)
        Self.expectParity(Int16.self, literal)
        Self.expectParity(Int32.self, literal)
        Self.expectParity(Int64.self, literal)
        Self.expectParity(UInt.self, literal)
        Self.expectParity(UInt8.self, literal)
        Self.expectParity(UInt16.self, literal)
        Self.expectParity(UInt32.self, literal)
        Self.expectParity(UInt64.self, literal)
    }

    @Test(
        "128-Bit Integers Decode Like Foundation",
        arguments: integerLiterals + [
            "170141183460469231731687303715884105727",
            "170141183460469231731687303715884105728",
            "-170141183460469231731687303715884105728",
            "-170141183460469231731687303715884105729",
            "340282366920938463463374607431768211455",
            "340282366920938463463374607431768211456",
        ]
    )
    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
    func wideIntegers(literal: String) {
        Self.expectParity(Int128.self, literal)
        Self.expectParity(UInt128.self, literal)
    }

    @Test(
        "Floating Point Values Decode Like Foundation",
        arguments: [
            "0",
            "1",
            "0.1",
            "-4.1",
            "1e400",
            "-1e400",
            "1e-400",
            "2.4e-324",
            "2.5e-324",
            "5e-324",
            "1e-310",
            "1.7976931348623157e308",
            "1.7976931348623159e308",
            "9223372036854775807",
            "18446744073709551615",
            "18446744073709551616",
            "123456789012345678901234567890",
            "0.1234567890123456789012345678901234567890",
            "0e999999",
            "0.0e-999999",
            "1e300",
            "1e-300",
            "1e-46",
            "1e-40",
            "3.5e38",
            "3.4028235e38",
            "16777217",
            "16777217.0000000000000000001",
            "1.00000017881393432617187499",
            "1.00000017881393432617187500",
            "1.00000017881393432617187501",
        ]
    )
    func floatingPoint(literal: String) {
        Self.expectParity(Double.self, literal)
        Self.expectParity(Float.self, literal)
    }

    @Test("Negative Zero Decodes Like Foundation", arguments: ["-0", "-0.0", "-0e0"])
    func negativeZero(literal: String) throws {
        let data = Data(literal.utf8)
        #expect(try JSON.Decoder().decode(Double.self, from: data).bitPattern == JSONDecoder().decode(Double.self, from: data).bitPattern)
        #expect(try JSON.Decoder().decode(Float.self, from: data).bitPattern == JSONDecoder().decode(Float.self, from: data).bitPattern)
    }

    @Test(
        "Decimals Decode Like Foundation",
        arguments: [
            "0",
            "-0",
            "42",
            "3.5",
            "0.1",
            "3.133",
            "0.1234567890123456789012345678901234567890",
            "12345678901234567890123456789012345678",
            "123456789012345678901234567890123456789012345",
            "18446744073709551615.5",
            "-1234567890123456789.0123456789012345678",
            "1e100",
            "1e200",
            "1e-200",
            "1e400",
        ]
    )
    func decimals(literal: String) {
        Self.expectParity(Decimal.self, literal)
    }

    @Test("Whole Values Written With Exponents Decode Exactly")
    func exponents() throws {
        #expect(try JSON.Decoder().decode(Int64.self, from: Data("9.223372036854775807e18".utf8)) == .max)
        #expect(try JSON.Decoder().decode(UInt64.self, from: Data("1.8446744073709551615e19".utf8)) == .max)
        if #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *) {
            #expect(try JSON.Decoder().decode(Int128.self, from: Data("1e30".utf8)) == 1_000_000_000_000_000_000_000_000_000_000)
        }
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(Int.self, from: Data("1e-400".utf8))
        }
    }

    @Test("Wrong JSON Kinds Are Type Mismatches", arguments: [#""1""#, "true", "null", "[1]", #"{"a":1}"#])
    func wrongKind(literal: String) {
        func expectMismatch<T>(
            _ type: T.Type
        ) where T: Decodable {
            do {
                _ = try JSON.Decoder().decode([T].self, from: Data("[\(literal)]".utf8))
                Issue.record("\(T.self) decoded from \(literal)")
            } catch DecodingError.typeMismatch {
            } catch {
                Issue.record("\(T.self) from \(literal) threw \(error) rather than typeMismatch")
            }
        }
        expectMismatch(Int.self)
        expectMismatch(UInt8.self)
        expectMismatch(Double.self)
        expectMismatch(Float.self)
        expectMismatch(Decimal.self)
    }

    @Test("Errors Describe The Number And Its Path")
    func errorDescription() throws {
        do {
            _ = try JSON.Decoder().decode(Keyed<[Int8]>.self, from: Data(#"{"value":[1,300]}"#.utf8))
            Issue.record("300 decoded as Int8")
        } catch let DecodingError.dataCorrupted(context) {
            #expect(context.debugDescription == "Parsed JSON number <300> does not fit in Int8.")
            #expect(context.codingPath.count == 2)
            #expect(context.codingPath.first?.stringValue == "value")
            #expect(context.codingPath.last?.intValue == 1)
            #expect(context.underlyingError as? JSON.OperationError == .illegalIntegerConversion)
        }
        do {
            _ = try JSON.Decoder().decode(Double.self, from: Data("1e400".utf8))
            Issue.record("1e400 decoded as Double")
        } catch let DecodingError.dataCorrupted(context) {
            #expect(context.debugDescription == "Parsed JSON number <1e+400> does not fit in Double.")
            #expect(context.underlyingError as? JSON.OperationError == .illegalFloatConversion)
        }
    }

    @Test("Out Of Range Values Throw With String Conversion Enabled")
    func outOfRangeWithStringConversion() throws {
        let decoder = JSON.Decoder()
        decoder.nonConformingFloatDecodingStrategy = .convertFromString(positiveInfinity: "Infinity", negativeInfinity: "-Infinity", nan: "NaN")
        for literal in ["1e400", "[1e400]", #"{"value":1e400}"#] {
            do {
                if literal.hasPrefix("[") {
                    _ = try decoder.decode([Double].self, from: Data(literal.utf8))
                } else if literal.hasPrefix("{") {
                    _ = try decoder.decode(Keyed<Float>.self, from: Data(literal.utf8))
                } else {
                    _ = try decoder.decode(Double.self, from: Data(literal.utf8))
                }
                Issue.record("\(literal) decoded")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.underlyingError as? JSON.OperationError == .illegalFloatConversion)
            }
        }
        #expect(try decoder.decode(Double.self, from: Data(#""Infinity""#.utf8)) == .infinity)
        #expect(try decoder.decode(Decimal.self, from: Data(#""NaN""#.utf8)).isNaN)
        #expect(throws: DecodingError.self) {
            try decoder.decode(Decimal.self, from: Data(#""Infinity""#.utf8))
        }
    }

    @Test("Integers Encode Like Foundation")
    func encodeIntegers() throws {
        try Self.expectEncodingParity(UInt64.max)
        try Self.expectEncodingParity(UInt.max)
        try Self.expectEncodingParity(Int64.min)
        try Self.expectEncodingParity(Int64.max)
        try Self.expectEncodingParity(UInt64(Int64.max) + 1)
        try Self.expectEncodingParity(Int8.min)
        #expect(try String(decoding: JSON.Encoder().encode(UInt64.max), as: UTF8.self) == "18446744073709551615")
    }

    @Test("128-Bit Integers Encode Like Foundation")
    @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
    func encodeWideIntegers() throws {
        try Self.expectEncodingParity(Int128.max)
        try Self.expectEncodingParity(Int128.min)
        try Self.expectEncodingParity(UInt128.max)
        try Self.expectEncodingParity(Int128(42))
        #expect(try String(decoding: JSON.Encoder().encode(UInt128.max), as: UTF8.self) == "340282366920938463463374607431768211455")
        #expect(try JSON.Decoder().decode(UInt128.self, from: JSON.Encoder().encode(UInt128.max)) == .max)
        #expect(try JSON.Decoder().decode([Int128].self, from: JSON.Encoder().encode([Int128.min, .max])) == [.min, .max])
    }

    @Test(
        "Doubles Encode Like Foundation",
        arguments: [
            0,
            -0.0,
            1,
            1.5,
            0.1,
            0.1 + 0.2,
            1e15,
            1e16,
            1e-7,
            5e-324,
            123_456.789,
            9_007_199_254_740_992,
            1_152_921_504_606_846_976,
            -9_223_372_036_854_775_808,
            1e23,
            .greatestFiniteMagnitude,
            .leastNormalMagnitude,
        ] as [Double]
    )
    func encodeDoubles(value: Double) throws {
        try Self.expectEncodingParity(value)
        #expect(try JSON.Decoder().decode(Double.self, from: JSON.Encoder().encode(value)).bitPattern == value.bitPattern)
    }

    @Test(
        "Floats Encode Like Foundation",
        arguments: [0, 1, 3.14, 0.1, 1e10, 16_777_216, Float("1e-40")!, .greatestFiniteMagnitude, .leastNonzeroMagnitude] as [Float]
    )
    func encodeFloats(value: Float) throws {
        try Self.expectEncodingParity(value)
        #expect(try JSON.Decoder().decode(Float.self, from: JSON.Encoder().encode(value)).bitPattern == value.bitPattern)
    }

    @Test(
        "Decimals Encode Like Foundation",
        arguments: [
            "0",
            "42",
            "-3.5",
            "0.12345678901234567890123456789012345678",
            "12345678901234567890123456789012345678",
            "12345678901234567890.5",
            "1e100",
            "1e-100",
            "-0.000000000000000000000000000000000001",
        ]
    )
    func encodeDecimals(literal: String) throws {
        let value = try #require(Decimal(string: literal))
        try Self.expectEncodingParity(value)
        #expect(try JSON.Decoder().decode(Decimal.self, from: JSON.Encoder().encode(value)) == value)
        #expect(try JSONDecoder().decode(Decimal.self, from: JSON.Encoder().encode(value)) == value)
        #expect(try JSON.Decoder().decode(Decimal.self, from: JSONEncoder().encode(value)) == value)
    }

    @Suite("Exact Numbers")
    struct ExactNumbers {

        static let literals = [
            "1.50",
            "-0",
            "18446744073709551615",
            "340282366920938463463374607431768211456",
            "0.1234567890123456789012345678901234567890",
            "1e+400",
            "100",
        ]

        @Test("Root Number Round Trips", arguments: literals)
        func root(literal: String) throws {
            let number = try JSON.Decoder().decode(JSON.Number.self, from: Data(literal.utf8))
            #expect(number.description == literal)
            #expect(try String(decoding: JSON.Encoder().encode(number), as: UTF8.self) == literal)
        }

        @Test("Numbers Round Trip In Every Container")
        func containers() throws {
            let payload = "[" + Self.literals.joined(separator: ",") + "]"
            let numbers = try JSON.Decoder().decode([JSON.Number].self, from: Data(payload.utf8))
            #expect(numbers.map(\.description) == Self.literals)
            #expect(try String(decoding: JSON.Encoder().encode(numbers), as: UTF8.self) == payload)

            let keyed = try JSON.Decoder().decode([String: JSON.Number].self, from: Data(#"{"value":0.1234567890123456789012345678901234567890}"#.utf8))
            #expect(keyed["value"]?.description == "0.1234567890123456789012345678901234567890")
            #expect(try String(decoding: JSON.Encoder().encode(keyed), as: UTF8.self) == #"{"value":0.1234567890123456789012345678901234567890}"#)

            let single = try JSON.Decoder().decode(Single<JSON.Number>.self, from: Data("340282366920938463463374607431768211456".utf8))
            #expect(single.value.description == "340282366920938463463374607431768211456")
            #expect(try String(decoding: JSON.Encoder().encode(single), as: UTF8.self) == "340282366920938463463374607431768211456")

            let optional = try JSON.Decoder().decode(Keyed<JSON.Number?>.self, from: Data(#"{"value":1.50}"#.utf8))
            #expect(optional.value?.description == "1.50")
        }

        @Test("Documents Round Trip")
        func documents() throws {
            let payload = #"{"a":[18446744073709551616,0.1234567890123456789012345678901234567890,1.50,-0],"b":{"c":1e+400}}"#
            let json = try JSON.Decoder().decode(JSON.self, from: Data(payload.utf8))
            #expect(try json == JSON(jsonString: payload))
            let encoder = JSON.Encoder()
            encoder.outputFormatting = .sortedKeys
            #expect(try String(decoding: encoder.encode(json), as: UTF8.self) == payload)
            #expect(try String(decoding: encoder.encode(Keyed(value: json)), as: UTF8.self) == #"{"value":\#(payload)}"#)
        }

        @Test("Whole Fractions Are Truncated Like Foundation")
        func wholeFractions() throws {
            let number = try JSON.Decoder().decode(JSON.Number.self, from: Data("1.0".utf8))
            #expect(number.description == "1.0")
            #expect(try String(decoding: JSON.Encoder().encode(number), as: UTF8.self) == "1")
            #expect(try String(decoding: JSONEncoder().encode(1.0), as: UTF8.self) == "1")
        }

        @Test("Non-Conforming Numbers Follow The Encoding Strategy")
        func nonConforming() throws {
            let encoder = JSON.Encoder()
            #expect(throws: EncodingError.self) {
                try encoder.encode(JSON.Number.nan)
            }
            #expect(throws: EncodingError.self) {
                try encoder.encode([JSON.Number.infinity])
            }
            encoder.nonConformingFloatEncodingStrategy = .convertToString(positiveInfinity: "Infinity", negativeInfinity: "-Infinity", nan: "NaN")
            #expect(try String(decoding: encoder.encode([JSON.Number.nan, .infinity, -.infinity, 1.5]), as: UTF8.self) == #"["NaN","Infinity","-Infinity",1.5]"#)
            #expect(try String(decoding: encoder.encode(Keyed(value: JSON.Number.infinity)), as: UTF8.self) == #"{"value":"Infinity"}"#)

            let decoder = JSON.Decoder()
            decoder.nonConformingFloatDecodingStrategy = .convertFromString(positiveInfinity: "Infinity", negativeInfinity: "-Infinity", nan: "NaN")
            let numbers = try decoder.decode([JSON.Number].self, from: Data(#"["NaN","Infinity",1.50]"#.utf8))
            #expect(numbers[0].isNaN)
            #expect(numbers[1] == .infinity)
            #expect(numbers[2].description == "1.50")
        }

    }

}
