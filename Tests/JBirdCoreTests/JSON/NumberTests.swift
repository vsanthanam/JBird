// JBird
// NumberTests.swift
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
@testable import JBirdCore
import Testing

@Suite("Number Tests")
struct NumberTests {

    @Test("Convertible Initializers")
    func convertibleInitializers() {
        let rawInt = 42
        let int = JSON.Number(rawInt)
        #expect(int == .init(.int(42)))

        let rawDouble = 4.2
        let double = JSON.Number(rawDouble)
        #expect(double == .init(.double(4.2)))
    }

    @Test("Noncopyable Convertible Initializer")
    func noncopyableConvertibleInitializer() throws {
        let value = NoncopyableNumber(raw: 42)
        let number = JSON.Number(value)
        #expect(number == .init(.int(42)))

        let converted = try number.convert(into: NoncopyableNumber.self)
        #expect(converted.raw == 42)
    }

    #if compiler(>=6.4)
        @available(anyAppleOS 26.0, *)
        @Test("Nonescapable Convertible Initializer")
        func nonescapableConvertibleInitializer() {
            let bytes: [UInt8] = [1, 2, 3]
            let span = bytes.span.bytes
            let number = JSON.Number(span)
            let json = JSON(span)
            #expect(number == .init(.int(3)))
            #expect(json == 3)
        }
    #else
        @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
        @Test("Nonescapable Convertible Initializer")
        func nonescapableConvertibleInitializer() {
            let bytes: [UInt8] = [1, 2, 3]
            #if compiler(>=6.3)
                let span = unsafe bytes.span.bytes
            #else
                let span = bytes.span.bytes
            #endif
            let number = JSON.Number(span)
            let json = JSON(span)
            #expect(number == .init(.int(3)))
            #expect(json == 3)
        }
    #endif

    @Test("Mismatched Equivalence")
    func mismatchedEquivalence() {
        #expect(JSON.Number(42) == JSON.Number(42.0))
        #expect(JSON.Number(42.0) == JSON.Number(42))
        #expect(JSON.Number(42) != JSON.Number(42.1))
        #expect(JSON.Number(42.1) != JSON.Number(42))
        #expect(JSON.Number(42) == JSON.Number(42))
        #expect(JSON.Number(42) != JSON.Number(43))
        #expect(JSON.Number(42.1) == JSON.Number(42.1))
        #expect(JSON.Number(42.1) != JSON.Number(42.2))

    }

    @Test(
        "Integer Is Not Equal To Unrepresentable Double",
        arguments: [
            0,
            1,
            -1,
            Int.max,
            Int.min
        ],
        [
            0.5,
            -0.5,
            9_223_372_036_854_775_808.0,
            -9_223_372_036_854_777_856.0,
            1e300,
            -1e300,
            Double.greatestFiniteMagnitude,
            Double.infinity,
            -Double.infinity,
            Double.nan
        ]
    )
    func integerIsNotEqualToUnrepresentableDouble(integer: Int, double: Double) {
        #expect(JSON.Number(integer) != JSON.Number(double))
        #expect(JSON.Number(double) != JSON.Number(integer))
    }

    @Test("Integer Boundary Equivalence")
    func integerBoundaryEquivalence() {
        #expect(JSON.Number(Int64.min) != JSON.Number(Double(Int64.min)))
        #expect(JSON.Number(Double(Int64.min)) != JSON.Number(Int64.min))
        #expect(JSON.Number(0) == JSON.Number(-0.0))
        #expect(JSON.Number(-0.0) == JSON.Number(0))
        #expect(JSON.Number(Int64(9_007_199_254_740_991)) == JSON.Number(9_007_199_254_740_991.0))
        #expect(JSON.Number(-9_007_199_254_740_991.0) == JSON.Number(Int64(-9_007_199_254_740_991)))
    }

    @Test("Double Equals The Number Its Text Denotes")
    func doubleEqualsItsText() throws {
        let double = Double(sign: .plus, exponent: 60, significand: 1)
        #expect(double.description == "1.152921504606847e+18")
        #expect(JSON.Number(double) == JSON.Number(1_152_921_504_606_847_000 as Int64))
        #expect(JSON.Number(double) != JSON.Number(1_152_921_504_606_846_976 as Int64))
        #expect(try JSON.Number(double) == #require(JSON.Number("1.152921504606847e+18")))
        #expect(try JSON.Number(double).convert(into: Int64.self) == 1_152_921_504_606_847_000)
        #expect(throws: JSON.OperationError.illegalIntegerConversion) {
            try JSON.Number(Double(Int64.min)).convert(into: Int64.self)
        }
        #expect(try JSON.Number(0.1) == #require(JSON.Number("0.1")))
        #expect(try JSON.Number(0.1) != #require(JSON.Number("0.1000000000000000055511151231257827")))
        #expect(try JSON.Number(5e-324) == #require(JSON.Number("5e-324")))
        #expect(try JSON.Number(5e-324) != #require(JSON.Number("4.9406564584124654e-324")))
        #expect(try JSON.Number(1e23) == #require(JSON.Number("100000000000000000000000")))
    }

    @Test("Documents With Out Of Range Numbers Compare Without Trapping")
    func documentsWithOutOfRangeNumbersCompare() throws {
        let small = try JSON.value(for: Data("[1]".utf8))
        #expect(try small != JSON.value(for: Data("[1e300]".utf8)))
        #expect(try JSON.value(for: Data("[9223372036854775808]".utf8)) != small)
    }

    @Test("Literal Expressions")
    func literalExpressions() {
        let int: JSON.Number = 42
        #expect(int == .init(.int(42)))

        let double: JSON.Number = 4.2
        #expect(double == .init(.double(4.2)))
    }

    @Test("Unboxed Number")
    func unboxedNumber() throws {
        let int: JSON.Number = 12
        let untypedInt = try #require(int.unboxed().base as? Int)
        #expect(untypedInt == 12)

        let double: JSON.Number = 12.34
        let untypedDouble = try #require(double.unboxed().base as? Double)
        #expect(untypedDouble == 12.34)
    }

    @Test("Number Description")
    func numberDescription() {
        let int: JSON.Number = 12
        let intDescription = 12.description
        #expect(int.description == intDescription)

        let double: JSON.Number = 12.34
        let doubledescription = 12.34.description
        #expect(double.description == doubledescription)
    }

    @Test("Number isInteger")
    func isInteger() {
        let int: JSON.Number = 12
        #expect(int.isInteger)

        let double: JSON.Number = 12.34
        #expect(!double.isInteger)
    }

    @Test("Number isFloatingPoint")
    func isFloatingPoint() {
        let int: JSON.Number = 12
        #expect(!int.isFloatingPoint)

        let double: JSON.Number = 12.34
        #expect(double.isFloatingPoint)
    }

    @Test("Number Is Finite")
    func isFinite() {
        let finite = JSON.Number(1.2)
        let inf = JSON.Number(Double.infinity)
        let negInf = JSON.Number(-Double.infinity)
        let int = JSON.Number(42)
        #expect(finite.isFinite)
        #expect(!inf.isFinite)
        #expect(!negInf.isInteger)
        #expect(int.isFinite)
    }

    @Test("Number Is Infinite")
    func isInfinite() {
        let finite = JSON.Number(1.2)
        let inf = JSON.Number(Double.infinity)
        let negInf = JSON.Number(-Double.infinity)
        let int = JSON.Number(42)
        #expect(!finite.isInfinite)
        #expect(inf.isInfinite)
        #expect(negInf.isInfinite)
        #expect(!int.isInfinite)
    }

    @Test("Number Is NaN")
    func isNaN() {
        let nan = JSON.Number(Double.nan)
        let finite = JSON.Number(1.2)
        let int = JSON.Number(42)
        #expect(nan.isNaN)
        #expect(!finite.isNaN)
        #expect(!int.isNaN)
    }

    @Test("Number Zero")
    func zero() {
        let zero = JSON.Number.zero
        #expect(zero == JSON.Number(0))
        #expect(zero.isInteger)
        #expect(!zero.isNaN)
        #expect(zero.isFinite)
        #expect(!zero.isInfinite)
        #expect(!zero.isNonConformingFloatingPointValue)
    }

    @Test("Number NaN Constant")
    func nanConstant() {
        let nan = JSON.Number.nan
        #expect(nan.isNaN)
        #expect(nan.isFloatingPoint)
        #expect(!nan.isFinite)
        #expect(!nan.isInfinite)
        #expect(nan.isNonConformingFloatingPointValue)
    }

    @Test("Number Infinity Constant")
    func infinityConstant() {
        let inf = JSON.Number.infinity
        #expect(inf.isInfinite)
        #expect(inf.isFloatingPoint)
        #expect(!inf.isFinite)
        #expect(!inf.isNaN)
        #expect(inf.isNonConformingFloatingPointValue)
    }

    @Test("Is Non-Conforming Floating Point Value")
    func isNonConformingFloatingPointValue() {
        #expect(JSON.Number(Double.nan).isNonConformingFloatingPointValue)
        #expect(JSON.Number(Double.infinity).isNonConformingFloatingPointValue)
        #expect(JSON.Number(-Double.infinity).isNonConformingFloatingPointValue)
        #expect(!JSON.Number(1.5).isNonConformingFloatingPointValue)
        #expect(!JSON.Number(0).isNonConformingFloatingPointValue)
        #expect(!JSON.Number(42).isNonConformingFloatingPointValue)
    }

    @Test("Prefix Negation Operator")
    func prefixNegation() {
        let int: JSON.Number = 42
        let negatedInt = -int
        #expect(negatedInt == JSON.Number(-42))
        #expect(negatedInt.isInteger)

        let double: JSON.Number = 3.14
        let negatedDouble = -double
        #expect(negatedDouble == JSON.Number(-3.14))
        #expect(negatedDouble.isFloatingPoint)

        let zero: JSON.Number = 0
        let negatedZero = -zero
        #expect(negatedZero == JSON.Number(0))

        let inf = JSON.Number.infinity
        let negatedInf = -inf
        #expect(negatedInf == JSON.Number(-Double.infinity))
        #expect(negatedInf.isInfinite)
    }

    @Suite("Codable Tests")
    struct CodableTests {

        private let encoder = JSONEncoder()

        private let decoder = JSONDecoder()

        private func roundTrip(_ number: JSON.Number) throws -> JSON.Number {
            let data = try encoder.encode(number)
            return try decoder.decode(JSON.Number.self, from: data)
        }

        @Test("Encode Integer")
        func encodeInteger() throws {
            let data = try encoder.encode(JSON.Number(42))
            #expect(String(data: data, encoding: .utf8) == "42")
        }

        @Test("Encode Negative Integer")
        func encodeNegativeInteger() throws {
            let data = try encoder.encode(JSON.Number(-42))
            #expect(String(data: data, encoding: .utf8) == "-42")
        }

        @Test("Encode Double")
        func encodeDouble() throws {
            let data = try encoder.encode(JSON.Number(4.5))
            #expect(String(data: data, encoding: .utf8) == "4.5")
        }

        @Test("Encode Unsigned 64-Bit Integer")
        func encodeUnsigned() throws {
            let data = try encoder.encode(JSON.Number(UInt64.max))
            #expect(String(data: data, encoding: .utf8) == "18446744073709551615")
            let decoded = try decoder.decode(JSON.Number.self, from: data)
            #expect(decoded == JSON.Number(UInt64.max))
            #expect(decoded.isInteger)
        }

        @Test("Encode 128-Bit Integer")
        @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
        func encodeWide() throws {
            for value in [Int128.max, Int128.min] {
                let data = try encoder.encode(JSON.Number(value))
                #expect(String(data: data, encoding: .utf8) == value.description)
                let decoded = try decoder.decode(JSON.Number.self, from: data)
                #expect(decoded == JSON.Number(value))
                #expect(decoded.isInteger)
            }
            let data = try encoder.encode(JSON.Number(UInt128.max))
            #expect(String(data: data, encoding: .utf8) == UInt128.max.description)
            let decoded = try decoder.decode(JSON.Number.self, from: data)
            #expect(decoded == JSON.Number(UInt128.max))
            #expect(decoded.isInteger)
        }

        @Test("Encode Parsed Fraction")
        func encodeParsedFraction() throws {
            let number = try JSON(jsonString: "4.50").numberValue
            #expect(try String(data: encoder.encode(number), encoding: .utf8) == "4.5")
            let long = try JSON(jsonString: "0.1234567890123456789012345678901234567890").numberValue
            #expect(try String(data: encoder.encode(long), encoding: .utf8) == "0.12345678901234568")
        }

        @Test("Encode Out Of Range Number Throws")
        func encodeOutOfRangeThrows() throws {
            for literal in ["1e400", "1e-400", "340282366920938463463374607431768211456e300"] {
                let number = try #require(JSON.Number(literal))
                #expect(throws: EncodingError.self) {
                    try encoder.encode(number)
                }
            }
        }

        @Test("Document Round Trip Through Foundation")
        func documentRoundTrip() throws {
            let json = try JSON(jsonString: #"{"a": [1, 1.5, 18446744073709551615, -9223372036854775808], "b": 1e2}"#)
            let decoded = try decoder.decode(JSON.self, from: encoder.encode(json))
            #expect(decoded == json)
            #expect(decoded.hashValue == json.hashValue)
        }

        @Test("Encode Zero")
        func encodeZero() throws {
            let data = try encoder.encode(JSON.Number.zero)
            #expect(String(data: data, encoding: .utf8) == "0")
        }

        @Test("Decode Integer")
        func decodeInteger() throws {
            let number = try decoder.decode(JSON.Number.self, from: Data("42".utf8))
            #expect(number == JSON.Number(42))
            #expect(number.isInteger)
        }

        @Test("Decode Negative Integer")
        func decodeNegativeInteger() throws {
            let number = try decoder.decode(JSON.Number.self, from: Data("-42".utf8))
            #expect(number == JSON.Number(-42))
            #expect(number.isInteger)
        }

        @Test("Decode Double")
        func decodeDouble() throws {
            let number = try decoder.decode(JSON.Number.self, from: Data("4.5".utf8))
            #expect(number == JSON.Number(4.5))
            #expect(number.isFloatingPoint)
        }

        @Test("Decode Double With Exponent")
        func decodeDoubleWithExponent() throws {
            // `1.5e3` is the integral value 1500. Because the decoder tries `Int`
            // first and Foundation happily decodes the integral exponent form as an
            // `Int`, the result is stored as an integer.
            let number = try decoder.decode(JSON.Number.self, from: Data("1.5e3".utf8))
            #expect(number == JSON.Number(1500))
            #expect(number.isInteger)
        }

        @Test("Decode Non-Integral Double With Exponent")
        func decodeNonIntegralDoubleWithExponent() throws {
            let number = try decoder.decode(JSON.Number.self, from: Data("1.25e2".utf8))
            #expect(number == JSON.Number(125.0))
        }

        @Test("Decode Malformed Number Throws")
        func decodeMalformedThrows() {
            #expect(throws: DecodingError.self) {
                _ = try decoder.decode(JSON.Number.self, from: Data("\"not a number\"".utf8))
            }
        }

        @Test("Round Trip Integer")
        func roundTripInteger() throws {
            let number = JSON.Number(123_456)
            #expect(try roundTrip(number) == number)
            #expect(try roundTrip(number).isInteger)
        }

        @Test("Round Trip Double")
        func roundTripDouble() throws {
            let number = JSON.Number(3.14159)
            #expect(try roundTrip(number) == number)
            #expect(try roundTrip(number).isFloatingPoint)
        }

        @Test("Round Trip Preserves Integer")
        func roundTripPreservesInteger() throws {
            // An integer stays an integer through a round trip.
            let integer = try roundTrip(JSON.Number(42))
            #expect(integer.isInteger)
        }

        @Test("Round Trip Preserves Fractional Double")
        func roundTripPreservesFractionalDouble() throws {
            // A double with a fractional component stays a double.
            let double = try roundTrip(JSON.Number(42.5))
            #expect(double.isFloatingPoint)
        }

        @Test("Integral Double Round Trips To Integer")
        func integralDoubleRoundTripsToInteger() throws {
            // JSON has no notion of "42.0" vs "42"; an integral double serializes
            // as `42` and therefore decodes back as an integer. The values remain
            // equal, but the backing storage collapses to the integer form.
            let double = try roundTrip(JSON.Number(42.0))
            #expect(double == JSON.Number(42))
            #expect(double.isInteger)
        }

    }

    @Suite("Exact Value Tests")
    struct ExactValueTests {

        static func tier(_ number: JSON.Number) -> String {
            switch number.storage {
            case .int:
                "int"
            case .uint:
                "uint"
            case .double:
                "double"
            case .decimal:
                "decimal"
            case .text:
                "text"
            }
        }

        @Test("Layout")
        func layout() {
            #expect(MemoryLayout<JSON.Number>.size <= 16)
            if MemoryLayout<Int>.size == 8 {
                #expect(MemoryLayout<JSON>.stride == 24)
            }
        }

        @Test(
            "Text Is Stored In Its Smallest Tier",
            arguments: [
                ("0", "int"),
                ("-1", "int"),
                ("9223372036854775807", "int"),
                ("-9223372036854775808", "int"),
                ("9223372036854775808", "uint"),
                ("18446744073709551615", "uint"),
                ("18446744073709551616", "text"),
                ("-9223372036854775809", "text"),
                ("-0", "text"),
                ("1.0", "decimal"),
                ("1e5", "decimal"),
                ("0.000000000000000000000000000001", "decimal"),
                ("1234567890.123456789", "decimal"),
                ("1.0000000000000000000", "text"),
                ("1234567890123456789", "int"),
                ("-1234567890123456789", "int"),
                ("9999999999999999999", "uint"),
                ("12345678901234567890", "uint"),
                ("99999999999999999999", "text"),
                ("-9999999999999999999", "text"),
                ("0.1234567890123456789", "decimal"),
                ("9.999999999999999999", "decimal"),
                ("-999999999.9999999999", "decimal"),
                ("1.2345678901234567890", "text"),
                ("12345678901234567890.5", "text"),
                ("0.00000000000000000001", "decimal"),
                ("0.000000000000000000001234567890123456789", "decimal"),
                ("0.0000000000000000000012345678901234567890", "text"),
                ("1e2147483647", "decimal"),
                ("1e2147483648", "text"),
                ("1.5e-2147483647", "decimal"),
                ("1.5e-2147483648", "text")
            ]
        )
        func tiers(literal: String, tier: String) throws {
            let built = try #require(JSON.Number(literal))
            let parsed = try JSON(jsonString: literal).numberValue
            #expect(Self.tier(built) == tier)
            #expect(Self.tier(parsed) == tier)
            #expect(built == parsed)
            #expect(built.hashValue == parsed.hashValue)
            #expect(built.description == parsed.description)
        }

        @Test("Typed Values Share Storage With Parsed Values")
        func typedTiers() {
            #expect(Self.tier(JSON.Number(UInt64(Int64.max))) == "int")
            #expect(Self.tier(JSON.Number(UInt64(Int64.max) + 1)) == "uint")
            #expect(Self.tier(JSON.Number(UInt64.max)) == "uint")
            #expect(Self.tier(JSON.Number(UInt8.max)) == "int")
            #expect(Self.tier(JSON.Number(Int64.min)) == "int")
            #expect(Self.tier(JSON.Number(1.5)) == "double")
            #expect(Self.tier(JSON.Number(Float(1.5))) == "text")
            #expect(Self.tier(JSON.Number(Float.infinity)) == "double")
            #expect(JSON.Number(Float(1e10)).description == "1e+10")
            #expect(JSON.Number(Float(1e10)) == JSON.Number(1e10))
            #expect(JSON.Number(Float(0.1)) == JSON.Number(0.1))
            #expect(JSON.Number(Float(0.1)).hashValue == JSON.Number(0.1).hashValue)
            #expect(JSON.Number(Float(3)).isFloatingPoint)
        }

        static let groups: [[String]] = [
            ["0", "-0", "0.0", "-0.0", "0e5", "0.000", "0e-999999999999", "0.00000000000000000000000000"],
            ["1", "1.0", "1.00", "1e0", "10e-1", "0.1e1", "1.0000000000000000000000000", "100000000000000000000000000000e-29"],
            ["-1", "-1.0", "-10e-1", "-1.0000000000000000000000000"],
            ["100", "100.0", "1e2", "1E2", "1.00e+2", "0.01e4"],
            ["0.1", "0.10", "1e-1", "10e-2", "0.10000000000000000000000"],
            ["0.1000000000000000055511151231257827"],
            ["1.5", "15e-1", "1.50"],
            ["9007199254740992", "9007199254740992.0", "9.007199254740992e15"],
            ["9007199254740993", "9007199254740993.0"],
            ["1152921504606846976"],
            ["1152921504606847000", "1.152921504606847e+18", "1152921504606847e3"],
            ["9223372036854775807"],
            ["9223372036854775808", "9223372036854775808.0", "9.223372036854775808e18"],
            ["-9223372036854775808", "-9223372036854775808.0"],
            ["-9223372036854776000", "-9.223372036854776e+18"],
            ["18446744073709551615", "18446744073709551615.0", "1844674407370955161.5e1"],
            ["18446744073709551616", "18446744073709551616.00", "1.8446744073709551616e19"],
            ["340282366920938463463374607431768211455", "340282366920938463463374607431768211455.0"],
            ["100000000000000000000000", "1e23", "1e+23", "10e22"],
            ["99999999999999991611392"],
            ["5e-324", "0.5e-323", "50e-325"],
            ["4.9406564584124654e-324"],
            ["1e-400", "10e-401", "0.1e-399"],
            ["1e400", "10e399", "1.0e+400"],
            ["1e999999999999", "10e999999999998", "0.1e1000000000000"],
            ["1.7976931348623157e308", "1.7976931348623157e+308", "17976931348623157e292"],
            ["0.3", "0.30"],
            ["0.30000000000000004"]
        ]

        static let doubles: [Double] = [
            0,
            -0.0,
            1,
            -1,
            100,
            0.1,
            1.5,
            9_007_199_254_740_992,
            1_152_921_504_606_846_976,
            -9_223_372_036_854_775_808,
            1e23,
            5e-324,
            .greatestFiniteMagnitude,
            0.3,
            0.1 + 0.2,
            .infinity,
            -.infinity
        ]

        static func members(_ index: Int) throws -> [JSON.Number] {
            var members = try groups[index].map { literal in
                try #require(JSON.Number(literal), "\(literal)")
            }
            for double in doubles where JSON.Number(double).description == groups[index][0] || groups[index].contains(double.description) {
                members.append(JSON.Number(double))
            }
            return members
        }

        @Test("Equal Values Are Equal And Hash Equally", arguments: groups.indices)
        func equalValues(index: Int) throws {
            let members = try Self.members(index)
            for lhs in members {
                for rhs in members {
                    #expect(lhs == rhs, "\(lhs) == \(rhs)")
                    #expect(lhs.hashValue == rhs.hashValue, "\(lhs) hashes like \(rhs)")
                    #expect(JSON.number(lhs) == JSON.number(rhs))
                    #expect(JSON.number(lhs).hashValue == JSON.number(rhs).hashValue)
                }
            }
            #expect(Set(members).count == 1)
        }

        @Test("Different Values Are Not Equal", arguments: groups.indices)
        func differentValues(index: Int) throws {
            let members = try Self.members(index)
            for other in Self.groups.indices where other != index {
                for lhs in members {
                    for rhs in try Self.members(other) {
                        #expect(lhs != rhs, "\(lhs) != \(rhs)")
                        #expect(rhs != lhs, "\(rhs) != \(lhs)")
                    }
                }
            }
        }

        @Test("Every Double Belongs To A Group")
        func doublesAreCovered() throws {
            for double in Self.doubles where double.isFinite {
                let number = JSON.Number(double)
                let matches = try Self.groups.indices.filter { index in
                    try Self.members(index).contains { $0.description == number.description && $0 == number }
                }
                #expect(matches.count == 1, "\(double)")
            }
        }

        @Test("Non-Finite Values")
        func nonFinite() throws {
            #expect(JSON.Number.nan != JSON.Number.nan)
            #expect(JSON.Number.infinity == JSON.Number.infinity)
            #expect(JSON.Number.infinity != -JSON.Number.infinity)
            for literal in ["0", "1", "1.5", "1e400", "1e999999999999", "18446744073709551616"] {
                let number = try #require(JSON.Number(literal))
                #expect(number != .infinity)
                #expect(number != .infinity)
                #expect(number != .nan)
                #expect(number != -.infinity)
            }
        }

        @Test("Doubles Are Stable Through Serialization", arguments: doubles)
        func doubleRoundTrip(double: Double) throws {
            guard double.isFinite else {
                return
            }
            let number = JSON.Number(double)
            let reparsed = try JSON(jsonString: JSON.string(from: .number(number))).numberValue
            #expect(reparsed == number)
            #expect(reparsed.hashValue == number.hashValue)
            #expect(try reparsed.convert(into: Double.self).bitPattern == double.bitPattern)
            #expect(try number.convert(into: Double.self).bitPattern == double.bitPattern)
            #expect((try? reparsed.convert(into: Int64.self)) == (try? number.convert(into: Int64.self)))
            #expect((try? reparsed.convert(into: UInt64.self)) == (try? number.convert(into: UInt64.self)))
        }

        @Test("Random Doubles Are Stable Through Serialization")
        func randomDoubleRoundTrip() throws {
            var generator = SystemRandomNumberGenerator()
            for _ in 0..<2000 {
                let double = Double(bitPattern: generator.next())
                guard double.isFinite else {
                    continue
                }
                let number = JSON.Number(double)
                let reparsed = try JSON(jsonString: JSON.string(from: .number(number))).numberValue
                #expect(reparsed == number, "\(double)")
                #expect(number == reparsed, "\(double)")
                #expect(reparsed.hashValue == number.hashValue, "\(double)")
                #expect(try reparsed.convert(into: Double.self).bitPattern == double.bitPattern, "\(double)")
            }
        }

        @Test("Negation")
        func negation() throws {
            #expect(-JSON.Number(Int64.min) == JSON.Number(UInt64(Int64.max) + 1))
            #expect(Self.tier(-JSON.Number(Int64.min)) == "uint")
            #expect(Self.tier(-JSON.Number(UInt64(Int64.max) + 1)) == "int")
            #expect(-JSON.Number(UInt64(Int64.max) + 1) == JSON.Number(Int64.min))
            #expect((-JSON.Number(UInt64.max)).description == "-18446744073709551615")
            #expect(Self.tier(-(-JSON.Number(UInt64.max))) == "uint")
            #expect(-(-JSON.Number(UInt64.max)) == JSON.Number(UInt64.max))
            #expect(try (-#require(JSON.Number("1.50"))).description == "-1.50")
            #expect(try (-#require(JSON.Number("-0"))).description == "0")
            #expect(try Self.tier(-#require(JSON.Number("-0"))) == "int")
            #expect(try (-#require(JSON.Number("1e999999999999"))).description == "-1e999999999999")
            #expect(try (-#require(JSON.Number("-340282366920938463463374607431768211455"))).description == "340282366920938463463374607431768211455")
            #expect(try -(-#require(JSON.Number("0.1234567890123456789012345678901234567890"))) == #require(JSON.Number("0.1234567890123456789012345678901234567890")))
        }

        @Test("Notation")
        func notation() throws {
            for literal in ["0", "-0", "42", "18446744073709551615", "340282366920938463463374607431768211455", "-999999999999999999999999999999"] {
                #expect(try #require(JSON.Number(literal)).isInteger, "\(literal)")
                #expect(try !#require(JSON.Number(literal)).isFloatingPoint, "\(literal)")
            }
            for literal in ["0.0", "1.0", "1e2", "1E400", "1.0000000000000000000000000", "1e999999999999"] {
                #expect(try #require(JSON.Number(literal)).isFloatingPoint, "\(literal)")
                #expect(try !#require(JSON.Number(literal)).isInteger, "\(literal)")
                #expect(try #require(JSON.Number(literal)).isFinite, "\(literal)")
            }
        }

        @Test("Unboxed Values Saturate")
        func unboxedSaturates() throws {
            #expect(try #require(JSON.Number("1e400")).unboxed().base as? Double == .infinity)
            #expect(try #require(JSON.Number("-1e400")).unboxed().base as? Double == -.infinity)
            #expect(try (#require(JSON.Number("-1e-400")).unboxed().base as? Double)?.bitPattern == (-Double.zero).bitPattern)
            #expect(try #require(JSON.Number("18446744073709551615")).unboxed().base as? Double == 18_446_744_073_709_551_616)
            #expect(try #require(JSON.Number("-0")).unboxed().base as? Int == 0)
            #expect(try #require(JSON.Number("1.0")).unboxed().base as? Double == 1)
            #expect(JSON.Number(7).unboxed().base as? Int == 7)
        }

        @Test(
            "Lossless String Initializer Rejects Malformed Text",
            arguments: ["", "-", "+1", "01", "1.", ".5", "1e", "1e+", "1 ", " 1", "0x10", "1_000", "Infinity", "NaN", "1.5f", "--1", "1e1.5", "١"]
        )
        func malformed(text: String) {
            #expect(JSON.Number(text) == nil)
        }

        @Test("Lossless String Initializer Round Trips Descriptions")
        func descriptions() throws {
            for literal in ["0", "-7", "1.50", "1e+400", "18446744073709551616", "0.1234567890123456789012345678901234567890"] {
                let number = try #require(JSON.Number(literal))
                #expect(number.description == literal)
                #expect(try #require(JSON.Number(number.description)) == number)
            }
            #expect(try #require(JSON.Number("nan")).isNaN)
            #expect(JSON.Number("inf") == .infinity)
            #expect(JSON.Number("-inf") == -.infinity)
            #expect(JSON.Number.nan.description == "nan")
            #expect((-JSON.Number.nan).description == "nan")
            #expect(JSON.Number(JSON.Number(2.5).description) == JSON.Number(2.5))
        }

    }

    @Suite("Conversion Tests")
    struct ConversionTests {

        static func converts<T>(
            _ literal: String,
            to type: T.Type
        ) -> T? where T: JSONNumberInitializable {
            guard let number = JSON.Number(literal) else {
                Issue.record("\(literal) is not a number")
                return nil
            }
            return try? number.convert(into: T.self)
        }

        @Test("Integers Convert At Their Limits")
        func limits() {
            #expect(Self.converts("127", to: Int8.self) == .max)
            #expect(Self.converts("-128", to: Int8.self) == .min)
            #expect(Self.converts("128", to: Int8.self) == nil)
            #expect(Self.converts("-129", to: Int8.self) == nil)
            #expect(Self.converts("255", to: UInt8.self) == .max)
            #expect(Self.converts("256", to: UInt8.self) == nil)
            #expect(Self.converts("-1", to: UInt8.self) == nil)
            #expect(Self.converts("-0", to: UInt8.self) == 0)
            #expect(Self.converts("32767", to: Int16.self) == .max)
            #expect(Self.converts("32768", to: Int16.self) == nil)
            #expect(Self.converts("65535", to: UInt16.self) == .max)
            #expect(Self.converts("65536", to: UInt16.self) == nil)
            #expect(Self.converts("2147483647", to: Int32.self) == .max)
            #expect(Self.converts("-2147483648", to: Int32.self) == .min)
            #expect(Self.converts("2147483648", to: Int32.self) == nil)
            #expect(Self.converts("4294967295", to: UInt32.self) == .max)
            #expect(Self.converts("4294967296", to: UInt32.self) == nil)
            #expect(Self.converts("9223372036854775807", to: Int64.self) == .max)
            #expect(Self.converts("-9223372036854775808", to: Int64.self) == .min)
            #expect(Self.converts("9223372036854775808", to: Int64.self) == nil)
            #expect(Self.converts("-9223372036854775809", to: Int64.self) == nil)
            #expect(Self.converts("18446744073709551615", to: UInt64.self) == .max)
            #expect(Self.converts("18446744073709551616", to: UInt64.self) == nil)
            #expect(Self.converts("-1", to: UInt64.self) == nil)
            #expect(Self.converts("-1", to: UInt.self) == nil)
            #expect(Self.converts("\(Int.max)", to: Int.self) == .max)
            #expect(Self.converts("\(Int.min)", to: Int.self) == .min)
            #expect(Self.converts("\(UInt.max)", to: UInt.self) == .max)
        }

        @Test("Whole Values Written With A Fraction Or Exponent Convert To Integers")
        func wholeValues() {
            #expect(Self.converts("1.0", to: Int.self) == 1)
            #expect(Self.converts("1e2", to: Int.self) == 100)
            #expect(Self.converts("1.5e3", to: Int.self) == 1500)
            #expect(Self.converts("10000000000000000000000e-10", to: Int64.self) == 1_000_000_000_000)
            #expect(Self.converts("-9.223372036854775808e18", to: Int64.self) == .min)
            #expect(Self.converts("9.223372036854775807e18", to: Int64.self) == .max)
            #expect(Self.converts("1.8446744073709551615e19", to: UInt64.self) == .max)
            #expect(Self.converts("-12.80e1", to: Int8.self) == .min)
            #expect(Self.converts("0.0", to: UInt8.self) == 0)
            #expect(Self.converts("0e999999999999", to: Int.self) == 0)
            #expect(Self.converts("1.5", to: Int.self) == nil)
            #expect(Self.converts("1e-2", to: Int.self) == nil)
            #expect(Self.converts("0.000000000000000000000000000001", to: Int.self) == nil)
            #expect(Self.converts("1e19", to: Int64.self) == nil)
            #expect(Self.converts("1e19", to: UInt64.self) == 10_000_000_000_000_000_000)
            #expect(Self.converts("1e20", to: UInt64.self) == nil)
        }

        @Test("Double Backed Numbers Convert To Integers")
        func doubleBacked() throws {
            #expect(try JSON.Number(4.0).convert(into: Int.self) == 4)
            #expect(try JSON.Number(-4.0).convert(into: Int8.self) == -4)
            #expect(try JSON.Number(-0.0).convert(into: UInt8.self) == 0)
            #expect(try JSON.Number(1e18).convert(into: Int64.self) == 1_000_000_000_000_000_000)
            #expect(try JSON.Number(9_007_199_254_740_993.0).convert(into: Int64.self) == 9_007_199_254_740_992)
            for double in [4.5, -0.5, 1e300, .infinity, -.infinity, .nan, 300.0] {
                #expect(throws: JSON.OperationError.illegalIntegerConversion) {
                    try JSON.Number(double).convert(into: Int8.self)
                }
            }
            #expect(throws: JSON.OperationError.illegalIntegerConversion) {
                try JSON.Number(-1.0).convert(into: UInt.self)
            }
        }

        @Test(
            "Huge Exponents Fail Promptly",
            arguments: ["1e999999999999", "1e-999999999999", "123456789012345678901234567890e999999999999", "1e2147483647", "9e9223372036854775806"]
        )
        func hugeExponents(literal: String) {
            #expect(Self.converts(literal, to: Int8.self) == nil)
            #expect(Self.converts(literal, to: Int.self) == nil)
            #expect(Self.converts(literal, to: UInt64.self) == nil)
            #expect(Self.converts(literal, to: Double.self) == nil)
            #expect(Self.converts(literal, to: Float.self) == nil)
            #expect(Self.converts(literal, to: Decimal.self) == nil)
            if #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *) {
                #expect(Self.converts(literal, to: Int128.self) == nil)
                #expect(Self.converts(literal, to: UInt128.self) == nil)
            }
        }

        @Test("Unsigned 64-Bit Integers")
        func unsigned() throws {
            let number = JSON.Number(UInt64.max)
            #expect(number.isInteger)
            #expect(number.description == "18446744073709551615")
            #expect(try number.convert(into: UInt64.self) == .max)
            #expect(try number.convert(into: Double.self) == 18_446_744_073_709_551_616)
            #expect(try JSON.string(from: JSON(UInt64.max)) == "18446744073709551615")
            #expect(try JSON(jsonString: "18446744073709551615").convert(into: UInt64.self) == .max)
        }

        @Test("Integers Beyond 64 Bits")
        func wide() throws {
            let maximum = try #require(JSON.Number("340282366920938463463374607431768211455"))
            let minimum = try #require(JSON.Number("-170141183460469231731687303715884105728"))
            #expect(maximum.isInteger)
            #expect(minimum.isInteger)
            #expect(maximum.description == "340282366920938463463374607431768211455")
            #expect(minimum.description == "-170141183460469231731687303715884105728")
            #expect(try JSON.string(from: .number(maximum)) == "340282366920938463463374607431768211455")
            #expect(try JSON.string(from: .number(minimum)) == "-170141183460469231731687303715884105728")
            #expect(Self.converts("340282366920938463463374607431768211455", to: UInt64.self) == nil)
            #expect(Self.converts("-170141183460469231731687303715884105728", to: Int64.self) == nil)
            #expect(Self.converts("170141183460469231731687303715884105727", to: Double.self) == 1.7014118346046923e38)
            #expect(JSON.Number("1e30") == JSON.Number("1000000000000000000000000000000"))
            #expect(JSON.Number("3.40282366920938463463374607431768211455e38") == maximum)
            #expect(JSON.Number("340282366920938463463374607431768211456") != maximum)
            #expect(-minimum == JSON.Number("170141183460469231731687303715884105728"))
        }

        @Test("128-Bit Integers")
        @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
        func typedWide() throws {
            #expect(JSON.Number(Int128.max).description == "170141183460469231731687303715884105727")
            #expect(JSON.Number(Int128.min).description == "-170141183460469231731687303715884105728")
            #expect(JSON.Number(UInt128.max).description == "340282366920938463463374607431768211455")
            #expect(JSON.Number(Int128.max).isInteger)
            #expect(try JSON.Number(Int128.max).convert(into: Int128.self) == .max)
            #expect(try JSON.Number(Int128.min).convert(into: Int128.self) == .min)
            #expect(try JSON.Number(UInt128.max).convert(into: UInt128.self) == .max)
            #expect(try JSON.Number(Int128(42)).convert(into: Int.self) == 42)
            #expect(JSON.Number(Int128(42)) == JSON.Number(42))
            #expect(JSON.Number(Int128(42)).hashValue == JSON.Number(42).hashValue)
            #expect(JSON.Number(UInt128(UInt64.max)) == JSON.Number(UInt64.max))
            #expect(JSON.Number(Int128.max) == JSON.Number("170141183460469231731687303715884105727"))
            #expect(try JSON(Int128.min).convert(into: Int128.self) == .min)
            #expect(try JSON.string(from: JSON(UInt128.max)) == "340282366920938463463374607431768211455")
            #expect(Self.converts("170141183460469231731687303715884105728", to: Int128.self) == nil)
            #expect(Self.converts("-170141183460469231731687303715884105729", to: Int128.self) == nil)
            #expect(Self.converts("340282366920938463463374607431768211456", to: UInt128.self) == nil)
            #expect(Self.converts("-1", to: UInt128.self) == nil)
            #expect(Self.converts("1.5", to: Int128.self) == nil)
            #expect(Self.converts("1e30", to: Int128.self) == 1_000_000_000_000_000_000_000_000_000_000)
            #expect(Self.converts("1.0", to: Int128.self) == 1)
            #expect(Self.converts("3.40282366920938463463374607431768211455e38", to: UInt128.self) == .max)
            #expect(Self.converts("-1.70141183460469231731687303715884105728e38", to: Int128.self) == .min)
            #expect(try JSON.Number(1e30).convert(into: Int128.self) == 1_000_000_000_000_000_000_000_000_000_000)
            #expect(try JSON.Number(Int128.max).convert(into: Double.self) == 1.7014118346046923e38)
            #expect(-JSON.Number(Int128.min) == JSON.Number(UInt128(Int128.max) + 1))
            #expect(throws: JSON.OperationError.illegalIntegerConversion) {
                try JSON.Number(UInt128.max).convert(into: Int128.self)
            }
        }

        @Test("Doubles Outside The Representable Range Throw")
        func doubleRange() {
            #expect(Self.converts("1.7976931348623157e308", to: Double.self) == .greatestFiniteMagnitude)
            #expect(Self.converts("1.7976931348623159e308", to: Double.self) == nil)
            #expect(Self.converts("-1.7976931348623159e308", to: Double.self) == nil)
            #expect(Self.converts("2.5e-324", to: Double.self) == 5e-324)
            #expect(Self.converts("2.4e-324", to: Double.self) == nil)
            #expect(Self.converts("0e-999999999999", to: Double.self) == 0)
            #expect(Self.converts("0.0000", to: Double.self) == 0)
            #expect(Self.converts("-0.0", to: Double.self)?.sign == .minus)
            #expect(Self.converts("9223372036854775807", to: Double.self) == 9_223_372_036_854_775_808)
            #expect(Self.converts("340282366920938463463374607431768211455", to: Double.self) == Double(sign: .plus, exponent: 128, significand: 1))
            #expect(Self.converts("0.1234567890123456789012345678901234567890", to: Double.self) == 0.12345678901234568)
        }

        @Test("Floats Outside The Representable Range Throw")
        func floatRange() throws {
            #expect(Self.converts("0.1", to: Float.self) == 0.1)
            #expect(Self.converts("3.4028235e38", to: Float.self) == .greatestFiniteMagnitude)
            #expect(Self.converts("3.5e38", to: Float.self) == nil)
            #expect(Self.converts("1e300", to: Float.self) == nil)
            #expect(Self.converts("1e-40", to: Float.self) == Float("1e-40"))
            #expect(Self.converts("1e-46", to: Float.self) == nil)
            #expect(Self.converts("1e-300", to: Float.self) == nil)
            #expect(Self.converts("0.0", to: Float.self) == 0)
            #expect(try JSON.Number(Double.infinity).convert(into: Float.self) == .infinity)
            #expect(try JSON.Number(Double.nan).convert(into: Float.self).isNaN)
            #expect(throws: JSON.OperationError.illegalFloatConversion) {
                try JSON.Number(1e300).convert(into: Float.self)
            }
        }

        @Test(
            "Floats Are Rounded Once",
            arguments: [
                "1.00000017881393432617187499",
                "1.00000017881393432617187500",
                "1.00000017881393432617187501",
                "16777217.0000000000000000001",
                "16777217",
                "0.500000089406967163085937500000001",
                "7.038531e-26",
                "1.1754942807573643e-38"
            ]
        )
        func floatRounding(literal: String) throws {
            let expected = try #require(Float(literal))
            #expect(Self.converts(literal, to: Float.self)?.bitPattern == expected.bitPattern)
        }

        @Test("Random Floats Round Trip")
        func randomFloats() throws {
            var generator = SystemRandomNumberGenerator()
            for _ in 0..<2000 {
                let float = Float(bitPattern: UInt32(truncatingIfNeeded: generator.next()))
                guard float.isFinite else {
                    continue
                }
                let number = JSON.Number(float)
                #expect(number.description == float.description, "\(float)")
                let rt = try #require(Double(float.description))
                #expect(number == JSON.Number(rt), "\(float)")
                #expect(try number.convert(into: Float.self).bitPattern == float.bitPattern, "\(float)")
                let reparsed = try JSON(jsonString: JSON.string(from: .number(number))).numberValue
                #expect(try reparsed.convert(into: Float.self).bitPattern == float.bitPattern, "\(float)")
            }
        }

        @Test("Decimals Convert Exactly")
        func decimals() throws {
            let fraction = try #require(Decimal(string: "0.12345678901234567890123456789012345678"))
            #expect(JSON.Number(fraction).description == "0.12345678901234567890123456789012345678")
            #expect(try JSON.Number(fraction).convert(into: Decimal.self) == fraction)
            let whole = try #require(Decimal(string: "12345678901234567890123456789012345678"))
            #expect(JSON.Number(whole).description == "12345678901234567890123456789012345678")
            #expect(JSON.Number(whole).isInteger)
            #expect(try JSON.Number(whole).convert(into: Decimal.self) == whole)
            #expect(JSON.Number(Decimal(42)).description == "42")
            #expect(JSON.Number(Decimal(42)).isInteger)
            let positive = try #require(Decimal(string: "3.5"))
            #expect(JSON.Number(positive).description == "3.5")
            let negative = try #require(Decimal(string: "-1.50"))
            #expect(JSON.Number(negative) == JSON.Number(-1.5))
            #expect(JSON.Number(Decimal.nan).isNaN)
            #expect(try JSON.Number.nan.convert(into: Decimal.self).isNaN)
            #expect(try JSON.Number(0.1).convert(into: Decimal.self) == #require(Decimal(string: "0.1")))
            #expect(try JSON.Number(3.133).convert(into: Decimal.self) == #require(Decimal(string: "3.133")))
            #expect(Self.converts("0.1234567890123456789012345678901234567890", to: Decimal.self) == Decimal(string: "0.1234567890123456789012345678901234567890"))
            #expect(Self.converts("123456789012345678901234567890123456789012345", to: Decimal.self) == Decimal(string: "123456789012345678901234567890123456789012345"))
            #expect(Self.converts("1e127", to: Decimal.self) == Decimal(string: "1e127"))
            #expect(Self.converts("10e127", to: Decimal.self) == Decimal(string: "10e127"))
            #expect(Self.converts("10e127", to: Decimal.self) != nil)
            #expect(Self.converts("1e-128", to: Decimal.self) == Decimal(string: "1e-128"))
            #expect(Self.converts("-0", to: Decimal.self) == 0)
            #expect(Self.converts("1e200", to: Decimal.self) == nil)
            #expect(Self.converts("1e-200", to: Decimal.self) == nil)
            #expect(Self.converts("18446744073709551615", to: Decimal.self) == Decimal(UInt64.max))
            #expect(Self.converts(String(repeating: "9", count: 5000), to: Decimal.self) == nil)
            #expect(Self.converts("0." + String(repeating: "3", count: 5000), to: Decimal.self) == Decimal(string: "0." + String(repeating: "3", count: 60)))
            for double in [Double.infinity, -.infinity] {
                #expect(throws: JSON.OperationError.illegalFloatConversion) {
                    try JSON.Number(double).convert(into: Decimal.self)
                }
            }
        }

    }
}

struct NoncopyableNumber: ~Copyable, JSONNumberConvertible, JSONNumberInitializable, JSONConvertible, JSONInitializable {

    init(raw: Int) {
        self.raw = raw
    }

    init(jsonNumber: JSON.Number) throws {
        raw = try jsonNumber.convert()
    }

    let raw: Int

    var jsonNumber: JSON.Number {
        JSON.Number(raw)
    }

}

#if compiler(>=6.4)
    @available(anyAppleOS 26.0, *)
    extension RawSpan: JSONNumberConvertible, JSONConvertible {

        public var jsonNumber: JSON.Number {
            JSON.Number(byteCount)
        }

    }
#else
    @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
    extension RawSpan: JSONNumberConvertible, JSONConvertible {

        public var jsonNumber: JSON.Number {
            JSON.Number(byteCount)
        }

    }
#endif
