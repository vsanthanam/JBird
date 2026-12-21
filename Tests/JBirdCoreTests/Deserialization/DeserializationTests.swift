// JBird
// DeserializationTests.swift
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
@testable import JBirdCore
import Testing

@Suite("Deserialization Tests")
struct DeserializationTests {

    @Suite("Byte Order Mark Tests")
    struct BOMTests {

        @Test("Byte Order Mark Deserialization")
        func bom() throws {
            let data = Data([0xEF, 0xBB, 0xBF, 0x7B, 0x7D])
            let json = try JSON(data)
            #expect(json == [:])
        }

        @Test("Illegal Byte Order Mark Deserialization")
        func noBom() {
            let data = Data([0xEF, 0xBB, 0xBF, 0x7B, 0x7D])
            #expect(throws: JSON.DeserializationError.invalidCharacter) {
                _ = try JSON.value(for: data, options: .default.subtracting(.allowByteOrderMark))
            }
        }

    }

    @Suite("Whitespace Tests")
    struct WhitespaceTests {

        @Test("Without Whitespace")
        func withoutWhitespace() throws {
            let raw = #"""
            {"foo":true}
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON.value(for: data, options: .default.union(.requireMinified))
            #expect(json == ["foo": true])
        }

        @Test("With Whitespace")
        func testWithWhitespace() throws {
            let raw = #"""
            {
                "foo": true
            }
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.missingObjectKey) {
                _ = try JSON.value(for: data, options: .default.union(.requireMinified))
            }
        }

        @Test(
            "Whitespace Run Of Every Length Between Tokens",
            arguments: [" ", "\t", "\n", "\r"]
        )
        func runBetweenTokens(
            character: String
        ) throws {
            for length in 0..<40 {
                let run = String(repeating: character, count: length)
                let raw = "\(run)[\(run)1\(run),\(run)2\(run)]\(run)"
                #expect(try JSON(Data(raw.utf8)) == [1, 2], "length \(length)")
            }
        }

        @Test("Mixed Whitespace Run Of Every Length")
        func mixedRun() throws {
            let cycle: [Character] = [" ", "\t", "\n", "\r"]
            for length in 0..<40 {
                let run = String((0..<length).map { cycle[$0 % cycle.count] })
                let raw = "\(run){\(run)\"key\"\(run):\(run)true\(run),\(run)\"other\"\(run):\(run)[\(run)]\(run)}\(run)"
                #expect(try JSON(Data(raw.utf8)) == ["key": true, "other": []], "length \(length)")
            }
        }

        @Test("Whitespace Run Of Every Length Before A String")
        func runBeforeString() throws {
            for length in 0..<40 {
                let run = String(repeating: " ", count: length)
                let raw = "[\(run)\"padding-padding-padding\"]"
                #expect(try JSON(Data(raw.utf8)) == ["padding-padding-padding"], "length \(length)")
            }
        }

        @Test("Long Whitespace Run Of Every Length")
        func longRun() throws {
            for length in 0..<200 {
                let spaces = String(repeating: " ", count: length)
                for run in [spaces, "\n" + spaces, spaces + "\n", spaces + "\t" + spaces, "\r\n" + spaces + "\t"] {
                    let raw = "\(run)[\(run)1\(run),\(run)\"a\"\(run),\(run){\(run)\"key\"\(run):\(run)null\(run)}\(run)]\(run)"
                    #expect(try JSON(Data(raw.utf8)) == [1, "a", ["key": .null]], "length \(length)")
                }
            }
        }

        @Test("Whitespace Run Of Every Length Between Numbers")
        func runBetweenNumbers() throws {
            let cycle: [Character] = [" ", "\n", " ", " ", "\t", " ", " ", " ", "\r"]
            let literals = ["1", "-2.5", "3e2", "12345678901234567890", "0", "-0", "1234567890123456789012345", "0.000001"]
            let expected = try JSON.array(literals.map { try JSON(Data($0.utf8)) })
            for length in 0..<100 {
                let spaces = String(repeating: " ", count: length)
                let mixed = String((0..<length).map { cycle[$0 % cycle.count] })
                for run in [spaces, mixed, "\n" + spaces] {
                    let raw = "[" + run + literals.joined(separator: run + "," + run) + run + "]"
                    #expect(try JSON(Data(raw.utf8)) == expected, "length \(length)")
                }
            }
        }

        @Test("Whitespace Run Of Every Length Inside Empty Containers")
        func runInsideEmptyContainers() throws {
            for length in 0..<40 {
                let run = String(repeating: " ", count: length)
                #expect(try JSON(Data("[\(run)]".utf8)) == [], "length \(length)")
                #expect(try JSON(Data("{\(run)}".utf8)) == [:], "length \(length)")
            }
        }

        @Test(
            "Whitespace Is Rejected When Minified Input Is Required",
            arguments: [
                (" [1]", JSON.DeserializationError.invalidCharacter),
                ("[1] ", .invalidJSON),
                ("[ 1]", .invalidCharacter),
                ("[1 ]", .expectedCommaOrBracket),
                ("[1, 2]", .invalidCharacter),
                ("[\n]", .invalidCharacter),
                (#"{"a": 1}"#, .invalidCharacter),
                (#"{"a" :1}"#, .expectedColon),
                (#"{"a":1 }"#, .expectedCommaOrBrace),
                (#"{"a":1, "b":2}"#, .missingObjectKey)
            ]
        )
        func minifiedRejectsWhitespace(
            raw: String,
            error: JSON.DeserializationError
        ) {
            #expect(throws: error) {
                _ = try JSON.value(for: Data(raw.utf8), options: .default.union(.requireMinified))
            }
        }

        @Test("Tape Matches The Parser Around Whitespace")
        func tapeWhitespace() {
            for count in 0...40 {
                for character in [" ", "\n", "\t", "\r", "\u{0B}", "\u{00}", " \n", "\n  "] {
                    let gap = String(repeating: character, count: count)
                    DeserializationTests.expectTapeParity(Data("[\(gap)1\(gap),\(gap)\"a\"\(gap),\(gap){\(gap)\"k\"\(gap):\(gap)null\(gap)}\(gap),\(gap)[\(gap)]\(gap)]\(gap)".utf8))
                    DeserializationTests.expectTapeParity(Data("\(gap){\(gap)}\(gap)".utf8))
                    DeserializationTests.expectTapeParity(Data("\(gap)true\(gap)".utf8))
                    DeserializationTests.expectTapeParity(Data("\(gap)-12.5e3\(gap)".utf8))
                    DeserializationTests.expectTapeParity(Data("\(gap)\"a\"\(gap)".utf8))
                    DeserializationTests.expectTapeParity(Data("[1,2]\(gap)]".utf8))
                    DeserializationTests.expectTapeParity(Data("[[1,2\(gap)]".utf8))
                    DeserializationTests.expectTapeParity(Data("{\"a\":[\(gap)}".utf8))
                }
            }
        }

    }

    @Suite("Fragment Tests")
    struct FragmentTests {

        @Test("Object")
        func object() throws {
            let raw = #"""
            {"foo":true}
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON.value(for: data, options: [])
            #expect(json == ["foo": true])
        }

        @Test("Array")
        func array() throws {
            let raw = #"""
            [1,2,3]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON.value(for: data, options: [])
            #expect(json == [1, 2, 3])
        }

        @Test("Literal")
        func literal() throws {
            let raw = #"""
            true
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.illegalFragment) {
                _ = try JSON.value(for: data, options: [])
            }
        }

        @Test("Number")
        func number() throws {
            let raw = #"""
            123
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.illegalFragment) {
                _ = try JSON.value(for: data, options: [])
            }
        }

        @Test("String")
        func string() throws {
            let raw = #"""
            "hello"
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.illegalFragment) {
                _ = try JSON.value(for: data, options: [])
            }
        }

    }

    @Suite("Literal Value Deserialization Tests")
    struct LiteralTests {

        @Test("`true` Deserialization")
        func deserializeTrue() throws {
            let raw = #"""
            true    
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == true)
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("`false` Deserialization")
        func deserializeFalse() throws {
            let raw = #"""
            false    
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == false)
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("`null` Deserialization")
        func deserializeNull() throws {
            let raw = #"""
            null  
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == nil)
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
            #expect(throws: JSON.DeserializationError.illegalFragment) {
                try JSON.value(for: data, options: [.omitNullValues, .fragmentsAllowed])
            }
        }

    }

    @Suite("Number Value Deserialization Tests")
    struct NumberTests {

        @Suite("Integer Deserialization Tests")
        struct IntegerTests {

            @Test("Normal Integer Deserialization")
            func normal() throws {
                let raw = #"""
                1231
                """#
                let data = try #require(raw.data(using: .utf8))
                let json = try JSON(data)
                #expect(json == 1231)
                let fromString = try JSON(jsonString: raw)
                #expect(fromString == json)
            }

            @Test("Negative Integer Deserialization")
            func negative() throws {
                let raw = #"""
                -1231
                """#
                let data = try #require(raw.data(using: .utf8))
                let json = try JSON(data)
                #expect(json == -1231)
                let fromString = try JSON(jsonString: raw)
                #expect(fromString == json)
            }

            static let trailingElements = ", 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25]"

            @Test("Integer Of Every Length Deserialization")
            func everyLength() throws {
                for count in 1...19 {
                    let digits = String("1234567890123456789".prefix(count))
                    for literal in [digits, "-" + digits] {
                        let value = try JSON.number(.init(#require(Int64(literal))))
                        #expect(try JSON(Data(literal.utf8)) == value, "\(literal)")
                        #expect(try JSON(Data("[\(literal)]".utf8)) == [value], "\(literal)")
                        #expect(try JSON(Data("[7,\(literal)]".utf8)) == [7, value], "\(literal)")
                        #expect(try JSON(Data("[7, \(literal) , 8]".utf8)) == [7, value, 8], "\(literal)")
                        #expect(try JSON(Data("[\(literal),\(literal),\(literal)]".utf8)) == [value, value, value], "\(literal)")
                        let run = try JSON(Data("[\(literal),\(literal) ,  \(literal)\(Self.trailingElements)".utf8)).arrayValue
                        #expect(run.count == 28, "\(literal)")
                        #expect(run.prefix(3) == [value, value, value], "\(literal)")
                        #expect(try JSON(Data("{\"a\":\(literal),\"b\":[\(literal),\(literal)]}".utf8)) == ["a": value, "b": [value, value]], "\(literal)")
                    }
                }
            }

            @Test(
                "Integer Edge Case Deserialization",
                arguments: [("0", 0), ("-0", 0), ("7", 7), ("123", 123), ("-456", -456)]
            )
            func edgeCases(raw: String, expected: Int) throws {
                for document in [raw, "[\(raw)]", "[\(raw)" + Self.trailingElements] {
                    let json = try JSON(Data(document.utf8))
                    let number = try (json.isArray ? json.arrayValue[0] : json).numberValue
                    #expect(number.isInteger, "\(document)")
                    #expect(number.unboxed().base as? Int == expected, "\(document)")
                }
            }

            @Test(
                "Large Integer Deserialization",
                arguments: [
                    Int64(Int32.max),
                    Int64(Int32.max) + 1,
                    Int64(Int32.min),
                    Int64(Int32.min) - 1,
                    99_999_999_999_999_999,
                    999_999_999_999_999_999,
                    1_000_000_000_000_000_000,
                    1_234_567_890_123_456_789,
                    Int64.max - 1,
                    Int64.max,
                    -999_999_999_999_999_999,
                    -1_000_000_000_000_000_000,
                    -1_234_567_890_123_456_789,
                    Int64.min + 1,
                    Int64.min
                ]
            )
            func large(value: Int64) throws {
                for document in ["\(value)", "[\(value)]", "[\(value)" + Self.trailingElements] {
                    let json = try JSON(Data(document.utf8))
                    let number = try (json.isArray ? json.arrayValue[0] : json).numberValue
                    if let expected = Int(exactly: value) {
                        #expect(number.isInteger, "\(document)")
                        #expect(number.unboxed().base as? Int == expected, "\(document)")
                    } else {
                        #expect(number.isInteger, "\(document)")
                        #expect(number.unboxed().base as? Double == Double(value), "\(document)")
                    }
                    #expect(try number.convert(into: Int64.self) == value, "\(document)")
                    #expect(number.description == "\(value)", "\(document)")
                }
            }

            @Test(
                "Integer Outside Int64 Range Deserialization",
                arguments: [
                    "9223372036854775808",
                    "-9223372036854775809",
                    "9999999999999999999",
                    "12345678901234567890",
                    "18446744073709551615",
                    "18446744073709551616",
                    "100000000000000000000",
                    "73786976294838214656",
                    "999999999999999999999999999999",
                    "-999999999999999999999999999999"
                ]
            )
            func outsideInt64Range(literal: String) throws {
                let expected = try #require(Double(literal))
                for document in [literal, "[\(literal)]", "[\(literal)" + Self.trailingElements] {
                    let json = try JSON(Data(document.utf8))
                    let number = try (json.isArray ? json.arrayValue[0] : json).numberValue
                    #expect(number.isInteger, "\(document)")
                    #expect((number.unboxed().base as? Double)?.bitPattern == expected.bitPattern, "\(document)")
                    #expect(try number.convert(into: Double.self).bitPattern == expected.bitPattern, "\(document)")
                    #expect(number.description == literal, "\(document)")
                    #expect(throws: JSON.OperationError.illegalIntegerConversion) {
                        try number.convert(into: Int64.self)
                    }
                }
            }

            @Test(
                "Unsigned 64-Bit Integer Deserialization",
                arguments: [
                    UInt64(Int64.max) + 1,
                    9_999_999_999_999_999_999,
                    10_000_000_000_000_000_000,
                    12_345_678_901_234_567_890,
                    UInt64.max - 1,
                    UInt64.max
                ]
            )
            func unsigned(value: UInt64) throws {
                for document in ["\(value)", "[\(value)]", "[\(value)" + Self.trailingElements] {
                    let json = try JSON(Data(document.utf8))
                    let number = try (json.isArray ? json.arrayValue[0] : json).numberValue
                    #expect(number.isInteger, "\(document)")
                    #expect(try number.convert(into: UInt64.self) == value, "\(document)")
                    #expect(number == JSON.Number(value), "\(document)")
                    #expect(number.hashValue == JSON.Number(value).hashValue, "\(document)")
                    guard case .uint = number.storage else {
                        Issue.record("\(document) is not stored as an unsigned integer")
                        continue
                    }
                }
            }

            @Test(
                "Integer Beyond 64 Bits Deserialization",
                arguments: [
                    "18446744073709551616",
                    "-9223372036854775809",
                    "170141183460469231731687303715884105727",
                    "-170141183460469231731687303715884105728",
                    "340282366920938463463374607431768211455"
                ]
            )
            func wide(literal: String) throws {
                for document in [literal, "[\(literal)]", "[\(literal)" + Self.trailingElements] {
                    let json = try JSON(Data(document.utf8))
                    let number = try (json.isArray ? json.arrayValue[0] : json).numberValue
                    #expect(number.isInteger, "\(document)")
                    #expect(number == JSON.Number(literal), "\(document)")
                    #expect(number.hashValue == JSON.Number(literal)?.hashValue, "\(document)")
                    #expect(throws: JSON.OperationError.illegalIntegerConversion, "\(document)") {
                        try number.convert(into: Int64.self)
                    }
                    #expect(throws: JSON.OperationError.illegalIntegerConversion, "\(document)") {
                        try number.convert(into: UInt64.self)
                    }
                    if #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *) {
                        if let expected = Int128(literal) {
                            #expect(try number.convert(into: Int128.self) == expected, "\(document)")
                            #expect(number == JSON.Number(expected), "\(document)")
                        } else {
                            let expected = try #require(UInt128(literal))
                            #expect(try number.convert(into: UInt128.self) == expected, "\(document)")
                            #expect(number == JSON.Number(expected), "\(document)")
                            #expect(throws: JSON.OperationError.illegalIntegerConversion, "\(document)") {
                                try number.convert(into: Int128.self)
                            }
                        }
                    }
                    #expect(try JSON.string(from: .number(number)) == literal, "\(document)")
                }
            }

            @Test("Negative Zero Deserialization")
            func negativeZero() throws {
                let number = try JSON(jsonString: "-0").numberValue
                #expect(number.isInteger)
                #expect(number == 0)
                #expect(number.hashValue == JSON.Number(0).hashValue)
                #expect(try number.convert(into: Int.self) == 0)
                #expect(try number.convert(into: Double.self).bitPattern == (-Double.zero).bitPattern)
                #expect(try JSON.string(from: .number(number)) == "-0")
            }

            @Test("Runs Of Integers Deserialization")
            func runs() throws {
                var generator = DeserializationTests.SplitMix(seed: 0x5EED_0003)
                let literals = [
                    "0", "7", "42", "100", "9999", "12345", "1234567", "12345678", "99999999", "100000000", "123456789",
                    "9223372036854775807", "18446744073709551615", "-1", "-0", "-12345678", "1.5", "1e3", "25E-1"
                ]
                let separators = [",", ",", ",", ",", ", ", ",\n", " ,"]
                for count in [1, 2, 3, 9, 17, 63, 64, 65, 130, 400] {
                    for _ in 0..<40 {
                        let isDense = generator.next() % 3 == 0
                        let elements = (0..<count).map { _ in
                            if generator.next() % (isDense ? 40 : 6) == 0 {
                                literals[Int(generator.next() % UInt64(literals.count))]
                            } else {
                                String(generator.next() % (isDense ? 10 : 100_000_000))
                            }
                        }
                        let separator = separators[Int(generator.next() % UInt64(separators.count))]
                        let expected = try JSON.array(elements.map { try JSON(Data($0.utf8)) })
                        for padding in [0, 80] {
                            let document = "[" + elements.joined(separator: separator) + "]" + String(repeating: " ", count: padding)
                            let json = try JSON(Data(document.utf8))
                            #expect(json == expected, "\(document)")
                            #expect(try JSON.string(from: json) == JSON.string(from: expected), "\(document)")
                        }
                    }
                }
            }

            @Test("Malformed Runs Of Integers Deserialization")
            func malformedRuns() {
                func failure(
                    _ document: String
                ) -> JSON.DeserializationError? {
                    do {
                        _ = try JSON(Data(document.utf8))
                        return nil
                    } catch {
                        return error as? JSON.DeserializationError
                    }
                }
                for malformed in ["01", "00", "012345678", "1.", "-", "1e", "+1", "1a", "0x1", "7 8", "7:", "7?", "7<", "true7"] {
                    let expected = failure("[" + malformed + "]")
                    #expect(expected != nil, "\(malformed)")
                    for count in [2, 9, 70, 200] {
                        for position in [0, 1, count / 2, count - 1] {
                            var elements = (0..<count).map { String($0 * 37 % 10000) }
                            elements[position] = malformed
                            for padding in [0, 80] {
                                let document = "[" + elements.joined(separator: ",") + "]" + String(repeating: " ", count: padding)
                                #expect(failure(document) == expected, "\(document)")
                            }
                        }
                    }
                }
                for count in [2, 9, 70, 200] {
                    let elements = (0..<count).map { String($0 * 37 % 10000) }
                    for padding in [0, 80] {
                        let run = elements.joined(separator: ",")
                        let trailing = String(repeating: " ", count: padding)
                        #expect(failure("[" + run + trailing) == .unexpectedEndOfInput, "\(count)")
                        #expect(failure("[" + run + "," + trailing) == .unexpectedEndOfInput, "\(count)")
                        #expect(failure("[" + run + ",]" + trailing) != nil, "\(count)")
                        #expect(failure("[" + run + ",,1]" + trailing) != nil, "\(count)")
                    }
                }
            }

        }

        @Suite("Floating Point Deserialization Tests")
        struct DoubleTests {

            @Test("Normal Double Deserialization")
            func normal() throws {
                let raw = #"""
                123.12
                """#
                let data = try #require(raw.data(using: .utf8))
                let json = try JSON(data)
                #expect(json == 123.12)
                let fromString = try JSON(jsonString: raw)
                #expect(fromString == json)
            }

            @Test("Negative Double Deserialization")
            func negative() throws {
                let raw = #"""
                -123.12
                """#
                let data = try #require(raw.data(using: .utf8))
                let json = try JSON(data)
                #expect(json == -123.12)
                let fromString = try JSON(jsonString: raw)
                #expect(fromString == json)
            }

            @Test("Scientific Notation Deserialization")
            func exponent() throws {
                let raw = #"""
                1.3e4
                """#
                let data = try #require(raw.data(using: .utf8))
                let json = try JSON(data)
                #expect(json == 13000.0)
                let fromString = try JSON(jsonString: raw)
                #expect(fromString == json)
            }

            @Test("Negative Scientific Notation Deserialization")
            func negativeExponent() throws {
                let raw = #"""
                1.2e-2
                """#
                let data = try #require(raw.data(using: .utf8))
                let json = try JSON(data)
                #expect(json == 0.012)
                let fromString = try JSON(jsonString: raw)
                #expect(fromString == json)
            }

            static func doubles(_ literal: String) throws -> [Double] {
                try [literal, "[\(literal)]", "[\(literal)" + IntegerTests.trailingElements].map { document in
                    let json = try JSON(Data(document.utf8))
                    let number = try (json.isArray ? json.arrayValue[0] : json).numberValue
                    #expect(number.isFloatingPoint, "\(document)")
                    return try #require(number.unboxed().base as? Double, "\(document)")
                }
            }

            @Test("Fraction Of Every Length Deserialization")
            func everyFractionLength() throws {
                for count in 1...30 {
                    let digits = String("123456789012345678901234567890".prefix(count))
                    for literal in ["0." + digits, "-7." + digits, digits + "." + digits, "0." + digits + "e-5", digits + "e3", "0.000" + digits] {
                        let expected = try #require(Double(literal))
                        for value in try Self.doubles(literal) {
                            #expect(value.bitPattern == expected.bitPattern, "\(literal)")
                        }
                        let run = try JSON(Data("[1,\(literal), \(literal)\(IntegerTests.trailingElements)".utf8)).arrayValue
                        #expect(run.count == 28, "\(literal)")
                        for element in run.dropFirst().prefix(2) {
                            let value = try #require(element.numberValue.unboxed().base as? Double, "\(literal)")
                            #expect(value.bitPattern == expected.bitPattern, "\(literal)")
                        }
                    }
                }
            }

            @Test(
                "Correctly Rounded Double Deserialization",
                arguments: [
                    "0.0",
                    "-0.0",
                    "0e5",
                    "-0e0",
                    "0.1",
                    "-0.1234",
                    "3.14159",
                    "0.30000000000000004",
                    "65.613616999999977",
                    "1E5",
                    "1e+5",
                    "1E+5",
                    "1.5E-3",
                    "1e22",
                    "1e23",
                    "123e25",
                    "9007199254740991e30",
                    "7.2057594037927933e+16",
                    "9007199254740993e0",
                    "9007199254740995e0",
                    "18014398509481983e0",
                    "862772588057228450e-2",
                    "39204084016427526e-274",
                    "435169591471936e-339",
                    "686e-326",
                    "123456789012345678901234567890.123456789",
                    "1.2345678901234567890123",
                    "1.0000000000000000000000",
                    "1.00000000000000011102230246251565404236316680908203125",
                    "1.00000000000000011102230246251565404236316680908203124",
                    "1.00000000000000011102230246251565404236316680908203126",
                    "73786976294838214656.0",
                    "73786976294838214657e0",
                    "1.7976931348623157e308",
                    "8.988465674311579e307",
                    "2.2250738585072014e-308",
                    "2.2250738585072011e-308",
                    "2.2250738585072012e-308",
                    "2.2250738585072013e-308",
                    "4.9406564584124654e-324",
                    "2.4703282292062328e-324"
                ]
            )
            func correctlyRounded(literal: String) throws {
                let expected = try #require(Double(literal))
                for value in try Self.doubles(literal) {
                    #expect(value.bitPattern == expected.bitPattern)
                }
            }

            @Test(
                "Overflowing Double Deserialization",
                arguments: ["1e309", "1.8e308", "1e400", "1e999999999999", "123456789012345678901234567890e300"]
            )
            func overflow(literal: String) throws {
                for value in try Self.doubles(literal) {
                    #expect(value == .infinity)
                }
                for value in try Self.doubles("-" + literal) {
                    #expect(value == -.infinity)
                }
            }

            @Test(
                "Out Of Range Numbers Keep Their Value",
                arguments: ["1e309", "1e400", "1e-400", "-1e400", "1.5e-999999999", "1e999999999999", "1E-999999999999", "123456789012345678901234567890e300"]
            )
            func outOfRange(literal: String) throws {
                let number = try JSON(jsonString: literal).numberValue
                #expect(number.isFinite)
                #expect(number.isFloatingPoint)
                #expect(number != 0)
                #expect(throws: JSON.OperationError.illegalFloatConversion) {
                    try number.convert(into: Double.self)
                }
                #expect(throws: JSON.OperationError.illegalFloatConversion) {
                    try number.convert(into: Float.self)
                }
                #expect(throws: JSON.OperationError.illegalIntegerConversion) {
                    try number.convert(into: Int.self)
                }
                #expect(throws: JSON.OperationError.illegalIntegerConversion) {
                    try number.convert(into: UInt64.self)
                }
                let serialized = try JSON.string(from: .number(number))
                let reparsed = try JSON(jsonString: serialized).numberValue
                #expect(reparsed == number)
                #expect(reparsed.hashValue == number.hashValue)
                #expect(reparsed.description == number.description)
            }

            @Test(
                "Subnormal Results Convert",
                arguments: ["5e-324", "2.5e-324", "1e-310", "4.9406564584124654e-324", "1.7976931348623157e308"]
            )
            func subnormal(literal: String) throws {
                let expected = try #require(Double(literal))
                let number = try JSON(jsonString: literal).numberValue
                #expect(try number.convert(into: Double.self).bitPattern == expected.bitPattern)
            }

            @Test(
                "Values Too Small For A Double Throw",
                arguments: ["2.4e-324", "1e-324", "1e-400"]
            )
            func tooSmall(literal: String) throws {
                let number = try JSON(jsonString: literal).numberValue
                #expect(throws: JSON.OperationError.illegalFloatConversion) {
                    try number.convert(into: Double.self)
                }
            }

            @Test(
                "Digits Survive A Round Trip",
                arguments: [
                    "1.0",
                    "1.50",
                    "-0.0",
                    "0.000",
                    "100.0",
                    "0.1",
                    "0.0001",
                    "123456.789000",
                    "-65.613616999999977",
                    "1234567890.123456789",
                    "0.1234567890123456789012345678901234567890",
                    "3.14159265358979323846264338327950288419716939937510",
                    "1.0000000000000000000000000",
                    "123456789012345678901234567890.5",
                    "1e-07",
                    "1.2345e-05",
                    "1e+16",
                    "1e+400",
                    "1.50e+402",
                    "0e-25"
                ]
            )
            func digitsSurvive(literal: String) throws {
                for document in [literal, "[\(literal)]", "[\(literal)" + IntegerTests.trailingElements] {
                    let json = try JSON(Data(document.utf8))
                    let number = try (json.isArray ? json.arrayValue[0] : json).numberValue
                    #expect(number.isFloatingPoint, "\(document)")
                    #expect(number.description == literal, "\(document)")
                    #expect(try JSON.string(from: .number(number)) == literal, "\(document)")
                    #expect(try #require(JSON.Number(literal)) == number, "\(document)")
                }
            }

            @Test(
                "Exponent Spelling Is Normalized",
                arguments: [
                    ("1E2", "100.0"),
                    ("1e2", "100.0"),
                    ("1.5e3", "1500.0"),
                    ("1.50E+1", "15.0"),
                    ("12345e-9", "1.2345e-05"),
                    ("1e16", "1e+16"),
                    ("1e400", "1e+400"),
                    ("150e400", "1.50e+402"),
                    ("0e5", "0.0"),
                    ("0E-3", "0.000"),
                    ("-0e0", "-0.0"),
                    ("0.5e-3", "0.0005"),
                    ("0.5e-4", "5e-05"),
                    ("123456789012345.6e1", "1234567890123456.0"),
                    ("1234567890123456.7e1", "1.2345678901234567e+16")
                ]
            )
            func exponentSpelling(literal: String, expected: String) throws {
                let number = try JSON(jsonString: literal).numberValue
                #expect(number.description == expected)
                #expect(try JSON(jsonString: expected).numberValue == number)
                #expect(try JSON(jsonString: expected).numberValue.hashValue == number.hashValue)
                #expect(try JSON(jsonString: expected).numberValue.description == expected)
            }

            @Test(
                "Exponents Beyond 64 Bits Are Rejected",
                arguments: ["1e9223372036854775808", "1e-9223372036854775809", "0e99999999999999999999", "1.5e9223372036854775807", "10e9223372036854775807"]
            )
            func exponentOverflow(literal: String) throws {
                #expect(throws: JSON.DeserializationError.invalidNumber) {
                    try JSON(jsonString: literal)
                }
                #expect(JSON.Number(literal) == nil)
            }

            @Test("Leading Fraction Zeros Do Not Cancel A Large Exponent")
            func leadingZeros() throws {
                let literal = "0." + String(repeating: "0", count: 100_000) + "1e100001"
                let number = try JSON(jsonString: literal).numberValue
                #expect(number == 1)
                #expect(try number.convert(into: Int.self) == 1)
            }

            @Test(
                "Underflowing Double Deserialization",
                arguments: ["1e-342", "1e-343", "1e-400", "1e-999999999999", "0e999999999999", "1028579e-341"]
            )
            func underflow(literal: String) throws {
                for value in try Self.doubles(literal) {
                    #expect(value.bitPattern == Double.zero.bitPattern)
                }
                for value in try Self.doubles("-" + literal) {
                    #expect(value.bitPattern == (-Double.zero).bitPattern)
                }
            }

        }

        @Test("Tape Matches The Parser On Generated Numbers")
        func tapeNumbers() {
            var generator = DeserializationTests.SplitMix(seed: 0x5EED_0001)
            for _ in 0..<4000 {
                let number = Self.generated(from: &generator)
                DeserializationTests.expectTapeParity(Data(number.utf8))
                DeserializationTests.expectTapeParity(Data("[\(number)]".utf8))
                DeserializationTests.expectTapeParity(Data("[\(number), \(number),\(number)\n]".utf8))
                DeserializationTests.expectTapeParity(Data("{\"a\":\(number)}".utf8))
            }
        }

        private static func generated(
            from generator: inout DeserializationTests.SplitMix
        ) -> String {
            func digits(
                _ count: Int
            ) -> String {
                var result = ""
                for _ in 0..<count {
                    result.append(Character(UnicodeScalar(UInt8(0x30 + generator.next() % 10))))
                }
                return result
            }
            var result = generator.next() % 3 == 0 ? "-" : ""
            switch generator.next() % 8 {
            case 0:
                result += "0"
            case 1:
                result += "0" + digits(Int(generator.next() % 3))
            default:
                result += String(1 + generator.next() % 9) + digits(Int(generator.next() % 24))
            }
            if generator.next() % 2 == 0 {
                result += "." + digits(Int(generator.next() % 26))
            }
            if generator.next() % 3 == 0 {
                result += generator.next() % 2 == 0 ? "e" : "E"
                switch generator.next() % 3 {
                case 0:
                    result += "-"
                case 1:
                    result += "+"
                default:
                    break
                }
                switch generator.next() % 6 {
                case 0:
                    break
                case 1:
                    result += digits(12)
                default:
                    result += digits(Int(1 + generator.next() % 3))
                }
            }
            return result
        }

    }

    @Suite("String Value Deserialization Tests")
    struct StringTests {

        @Test("Normal String Deserialization")
        func normal() throws {
            let raw = #"""
            "abcdefghijklmnopqrstuvwxyz"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == "abcdefghijklmnopqrstuvwxyz")
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Escaped Quote Deserialization")
        func escapedQuote() throws {
            let raw = #"""
            "\""
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == #"""#)
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Escaped Backslash Deserialization")
        func reverseSolidus() throws {
            let raw = #"""
            "\\"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == #"\"#)
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Escaped Slash Deserialization")
        func solidus() throws {
            let raw = #"""
            "\/"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == "/")
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Escaped Backspace Deserialization")
        func backspace() throws {
            let raw = #"""
            "\b"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == "\u{0008}")
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Escaped Tab Deserialization")
        func tab() throws {
            let raw = #"""
            "\t"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == "\u{0009}")
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Escaped Formfeed Deserialization")
        func formfeed() throws {
            let raw = #"""
            "\f"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == "\u{000C}")
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Escaped Newline Deserialization")
        func newLine() throws {
            let raw = #"""
            "\n"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == "\n")
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Escaped Carriage Return Deserialization")
        func carriageReturn() throws {
            let raw = #"""
            "\r"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == "\u{000D}")
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Escaped Unicode Scalar Deserialization")
        func unicodeEscape() throws {
            let raw = #"""
            "\u00E9"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == "é")
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Basic Multi-lingual Plane External Escaped Unicode Scalar Deserialization")
        func bmpExternalEscape() throws {
            let raw = #"""
            "\uD83D\uDE97"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == "🚗")
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Ascii External Deserialization")
        func asciiExternalEscape() throws {
            let raw = #"""
            "café"
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == "café")
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Basic Multi-lingual Plane External Deserialization")
        func specialCharacter() throws {
            let raw = #"""
            {"key":"💨"}
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == ["key": "💨"])
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Empty String Deserialization")
        func empty() throws {
            #expect(try JSON(Data(#""""#.utf8)) == "")
            #expect(try JSON(Data(#"[""]"#.utf8)) == [""])
        }

        @Test("Every Escape Sequence Deserialization")
        func everyEscape() throws {
            let raw = #"{"\"\\\/\b\f\n\r\t\u0041":"\"\\\/\b\f\n\r\t\u0041"}"#
            let expected = "\"\\/\u{08}\u{0C}\n\r\tA"
            #expect(try JSON(Data(raw.utf8)) == [expected: .string(expected)])
        }

        @Test(
            "Escaped Unicode Scalar Of Every Encoded Length",
            arguments: [
                (#"\u0041"#, "A"),
                (#"\u007F"#, "\u{7F}"),
                (#"\u0080"#, "\u{80}"),
                (#"\u00e9"#, "é"),
                (#"\u07FF"#, "\u{7FF}"),
                (#"\u0800"#, "\u{800}"),
                (#"\u20AC"#, "€"),
                (#"\u20ac"#, "€"),
                (#"\uaBcD"#, "\u{ABCD}"),
                (#"\uFFFF"#, "\u{FFFF}"),
                (#"\uD800\uDC00"#, "\u{10000}"),
                (#"\ud83d\ude97"#, "🚗"),
                (#"\uDBFF\uDFFF"#, "\u{10FFFF}")
            ]
        )
        func escapedScalar(
            escape: String,
            expected: String
        ) throws {
            let raw = #"{"\#(escape)":"\#(escape)","a\#(escape)b":"a\#(escape)b"}"#
            let json = try JSON(Data(raw.utf8))
            #expect(json == [expected: .string(expected), "a\(expected)b": .string("a\(expected)b")])
        }

        @Test("Long String Deserialization")
        func long() throws {
            let plain = String(repeating: "abcdefghij", count: 1000)
            #expect(try JSON(Data(#"["\#(plain)"]"#.utf8)) == [.string(plain)])
            let escaped = String(repeating: #"abcdefghij\n"#, count: 1000)
            let expected = String(repeating: "abcdefghij\n", count: 1000)
            #expect(try JSON(Data(#"{"\#(escaped)":"\#(escaped)"}"#.utf8)) == [expected: .string(expected)])
        }

        @Test("Closing Quote At Every Lane Position")
        func closingQuoteLanePosition() throws {
            for length in 0..<40 {
                let content = String(repeating: "a", count: length)
                for raw in [#"["\#(content)","padding-padding-padding"]"#, #"["\#(content)"]"#, #""\#(content)""#] {
                    let json = try JSON(Data(raw.utf8))
                    let string = try (json.isArray ? json.arrayValue[0] : json).stringValue
                    #expect(string == content, "length \(length)")
                }
            }
        }

        @Test("Escape At Every Lane Position")
        func escapeLanePosition() throws {
            for length in 0..<40 {
                let prefix = String(repeating: "a", count: length)
                let raw = #"["\#(prefix)\n\#(prefix)","padding-padding-padding"]"#
                let json = try JSON(Data(raw.utf8))
                #expect(json == [.string(prefix + "\n" + prefix), "padding-padding-padding"], "length \(length)")
            }
        }

        @Test("Object Key Terminator At Every Lane Position")
        func keyTerminatorLanePosition() throws {
            for length in 0..<40 {
                let key = String(repeating: "k", count: length)
                for raw in [#"{"\#(key)":1,"padding-padding-padding":2}"#, #"{"\#(key)":1}"#] {
                    let object = try JSON(Data(raw.utf8)).objectValue
                    #expect(object[key] == 1, "length \(length)")
                }
                let escaped = #"{"\#(key)\t\#(key)":1,"padding-padding-padding":2}"#
                let json = try JSON(Data(escaped.utf8))
                #expect(json == [key + "\t" + key: 1, "padding-padding-padding": 2], "length \(length)")
            }
        }

        @Test("Tape Matches The Parser On Generated Strings")
        func tapeStrings() {
            let specials: [[UInt8]] = [
                Array("\\\"".utf8),
                Array("\\\\".utf8),
                Array("\\/".utf8),
                Array("\\n".utf8),
                Array("\\u00e9".utf8),
                Array("\\ud83d\\ude00".utf8),
                Array("\\ud83d".utf8),
                Array("\\ude00".utf8),
                Array("\\x".utf8),
                Array("\\u12".utf8),
                Array("\\".utf8),
                Array("é".utf8),
                Array("名".utf8),
                Array("名前田".utf8),
                Array("😀".utf8),
                [0x80],
                [0xC0, 0x80],
                [0xE0, 0x80, 0x80],
                [0xED, 0xA0, 0x80],
                [0xE3, 0x81],
                [0xF4, 0x90, 0x80, 0x80],
                [0xF0, 0x9F, 0x98],
                [0xFF],
                [0x1F],
                [0x00],
                [0x09],
                [0x22]
            ]
            for length in 0...36 {
                for position in stride(from: 0, through: length, by: length > 20 ? 3 : 1) {
                    for special in specials {
                        var content = [UInt8](repeating: 0x61, count: length)
                        content.insert(contentsOf: special, at: position)
                        let quoted = [0x22] + content + [0x22]
                        DeserializationTests.expectTapeParity(Data(quoted))
                        DeserializationTests.expectTapeParity(Data([0x5B] + quoted + [0x2C] + quoted + [0x5D]))
                        DeserializationTests.expectTapeParity(Data([0x7B] + quoted + [0x3A] + quoted + [0x7D]))
                    }
                }
            }
        }

    }

    @Suite("Array Deserialization Tests")
    struct ArrayTests {

        @Test("Empty Array Deserialization")
        func empty() throws {
            let raw = #"""
            []
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == [])
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Single Element Array Deserialization")
        func single() throws {
            let raw = #"""
            ["a"]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == ["a"])
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Multiple Element Array Deserialization")
        func multiple() throws {
            let raw = #"""
            ["a","b","c"]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == ["a", "b", "c"])
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Array With Whitespace Deserialization")
        func withWhitespace() throws {
            let raw = #"""
            [
                "a",
                "b",
                "c"
            ]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == ["a", "b", "c"])
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Mixed Element Array Deserialization")
        func mixed() throws {
            let raw = #"""
            [null, true, false, 42, -1.5, "text", [], {}, [1, [2]], {"a": {"b": null}}]
            """#
            let json = try JSON(Data(raw.utf8))
            #expect(json == [nil, true, false, 42, -1.5, "text", [], [:], [1, [2]], ["a": ["b": nil]]])
        }

        @Test("Array Of Every Length Deserialization")
        func everyLength() throws {
            for count in 0..<80 {
                let raw = "[" + (0..<count).map { "\($0)" }.joined(separator: ",") + "]"
                let json = try JSON(Data(raw.utf8))
                #expect(json == .array((0..<count).map { .number(.init($0)) }), "count \(count)")
            }
        }

        @Test("Nested Array Of Every Length Deserialization")
        func nestedEveryLength() throws {
            let element = #"["a long string that is not stored inline",{"k":[1,2,3]},[true],["x",null]]"#
            for count in 0..<40 {
                let raw = "[" + Array(repeating: element, count: count).joined(separator: ",") + "]"
                let expected = JSON.array(
                    Array(
                        repeating: ["a long string that is not stored inline", ["k": [1, 2, 3]], [true], ["x", .null]],
                        count: count
                    )
                )
                #expect(try JSON(Data(raw.utf8)) == expected, "count \(count)")
            }
        }

        @Test("Large Array Deserialization")
        func large() throws {
            let count = 5000
            let raw = "[" + (0..<count).map { #"[\#($0),"\#($0)"]"# }.joined(separator: ",") + "]"
            let json = try JSON(Data(raw.utf8))
            #expect(json == .array((0..<count).map { [.number(.init($0)), .string("\($0)")] }))
        }

        @Test("Deeply Nested Array Deserialization")
        func deeplyNested() throws {
            let depth = 200
            let raw = String(repeating: "[", count: depth) + String(repeating: "]", count: depth)
            let json = try JSON.withRecursionDepthLimit(depth) {
                try JSON(Data(raw.utf8))
            }
            var expected: JSON = []
            for _ in 1..<depth {
                expected = [expected]
            }
            #expect(json == expected)
        }

    }

    @Suite("Object Deserialization Tests")
    struct ObjectTests {

        @Test("Empty Object Deserialization")
        func empty() throws {
            let raw = #"""
            {}
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == [:])
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Single Field Object Deserialization")
        func single() throws {
            let raw = #"""
            {"foo":true}
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == ["foo": true])
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Multiple Field Object Deserialization")
        func multiple() throws {
            let raw = #"""
            {"foo":true,"bar":null}
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == ["foo": true, "bar": nil])
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Object Omit Null Keys")
        func omitNullKeys() throws {
            let raw = #"""
            {"foo":[1,null,2],"bar":null}
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON.value(for: data, options: .omitNullKeys)
            #expect(json == ["foo": [1, nil, 2]])
            let fromString = try JSON.value(for: raw, options: .omitNullKeys)
            #expect(fromString == json)
        }

        @Test("Object Omit Null Values")
        func omitNullValues() throws {
            let raw = #"""
            {"foo":[1,null,2],"bar":null}
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON.value(for: data, options: .omitNullValues)
            #expect(json == ["foo": [1, 2]])
            let fromString = try JSON.value(for: raw, options: .omitNullValues)
            #expect(fromString == json)
            let leading = #"{"a":null,"b":1,"c":null,"d":[null,2,null],"e":{"f":null,"g":3}}"#
            #expect(try JSON.value(for: Data(leading.utf8), options: .omitNullValues) == ["b": 1, "d": [2], "e": ["g": 3]])
            #expect(try JSON.value(for: leading, options: .omitNullValues) == ["b": 1, "d": [2], "e": ["g": 3]])
            let repeated = #"[{"a":null,"b":1},{"a":null,"b":2},{"a":3,"b":null}]"#
            #expect(try JSON.value(for: Data(repeated.utf8), options: .omitNullValues) == [["b": 1], ["b": 2], ["a": 3]])
        }

        @Test("Object With Whitespace Deserialization")
        func withWhitespace() throws {
            let raw = #"""
            {
                "foo": true,
                "bar": false
            }
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == ["foo": true, "bar": false])
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Large Object Deserialization")
        func large() throws {
            let count = 1000
            let raw = "{" + (0..<count).map { #""key_\#($0)":\#($0)"# }.joined(separator: ",") + "}"
            let json = try JSON(Data(raw.utf8))
            let expected = JSON.object(.init(uniqueKeysWithValues: (0..<count).map { ("key_\($0)", .number(.init($0))) }))
            #expect(json == expected)
        }

        @Test("Deeply Nested Object Deserialization")
        func deeplyNested() throws {
            let depth = 200
            let raw = String(repeating: #"{"a":1,"b":"#, count: depth) + "null" + String(repeating: "}", count: depth)
            let json = try JSON.withRecursionDepthLimit(depth + 1) {
                try JSON(Data(raw.utf8))
            }
            var expected: JSON = nil
            for _ in 0..<depth {
                expected = ["a": 1, "b": expected]
            }
            #expect(json == expected)
        }

    }

    @Test("Complex JSON Object Deserialization")
    func complexObject() throws {
        let raw = #"""
        {
            "foo": true,
            "bar": false,
            "garply": null,
            "baz": [
                1,
                2,
                null,
                {
                    "qux": "corge",
                    "grault": [{}]
                }
            ],
            "waldo": "fred",
            "fred": null,
            "plugh": [
                0.1
            ]
        }
        """#
        let data = try #require(raw.data(using: .utf8))
        let json = try JSON(data)
        #expect(json == [
            "foo": true,
            "bar": false,
            "baz": [
                1,
                2,
                nil,
                [
                    "qux": "corge",
                    "grault": [[:]]
                ]
            ],
            "garply": nil,
            "waldo": "fred",
            "fred": nil,
            "plugh": [0.1]
        ])
        let fromString = try JSON(jsonString: raw)
        #expect(fromString == json)
    }

    @Suite("Deserialization Errors")
    struct Errors {

        @Test("Unsupported byte order mark")
        func unsupportedBOM() throws {
            let data = Data([0xEF, 0xBB, 0xBF, 0x7B, 0x7D])
            #expect(throws: JSON.DeserializationError.invalidCharacter) {
                _ = try JSON.value(for: data, options: [])
            }
        }

        @Test("Empty JSON")
        func empty() throws {
            let raw = #"""

            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.unexpectedEndOfInput) {
                _ = try JSON(data)
            }
        }

        @Test("Unexpected end of input")
        func endOfInput() throws {
            let raw = #"""
            [1, 2, 3
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.unexpectedEndOfInput) {
                _ = try JSON(data)
            }
        }

        @Test("Unterminated array")
        func unterminatedList() throws {
            let raw = #"""
            {
                "foo": [1,2,3
            }
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.expectedCommaOrBracket) {
                _ = try JSON(data)
            }
        }

        @Test("Malformed array")
        func malformedArray() throws {
            let raw = #"""
            {
                "foo": [1,2 3]
            }
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.expectedCommaOrBracket) {
                _ = try JSON(data)
            }
            for raw in ["[1:2]", "[12:]", "[1234567:]", "[12345678:]", "[123456789012:3]", "[1.5:]", "[1.123456789012:]", "[12345678901234567890123<]", "[1, 2:]"] {
                for padding in [0, 80] {
                    #expect(throws: JSON.DeserializationError.expectedCommaOrBracket, "\(raw)") {
                        _ = try JSON(Data((raw + String(repeating: " ", count: padding)).utf8))
                    }
                }
            }
        }

        @Test("Leading zero")
        func leadingZero() throws {
            let raw = #"""
            {"foo": 0100}
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.invalidNumber) {
                _ = try JSON(data)
            }
        }

        @Test("Invalid string")
        func invalidString() throws {
            let raw = #"""
            {"key": "Hello
            World"}
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.invalidString) {
                _ = try JSON(data)
            }
        }

        @Test("Invalid string escape")
        func invalidStringEscape() throws {
            let raw = #"""
            {"foo\x": 100}
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.invalidEscape) {
                _ = try JSON(data)
            }
        }

        @Test("Invalid literal")
        func invalidLiteral() throws {
            let raw = #"""
            {"key": nul}
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.invalidLiteral) {
                _ = try JSON(data)
            }
        }

        @Test("Invalid unicode sequence")
        func invalidUnicodeSequence() throws {
            let raw = #"""
            {"key": "\uXYZ"}
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.invalidUnicode) {
                _ = try JSON(data)
            }
        }

        static let invalidUTF8Sequences: [[UInt8]] = [
            [0xFF], // invalid lead byte
            [0x80], // unexpected continuation byte
            [0xC0, 0xAF], // overlong 2-byte sequence
            [0xE0, 0x80, 0xAF], // overlong 3-byte sequence
            [0xED, 0xA0, 0x80], // encoded surrogate
            [0xF4, 0x90, 0x80, 0x80], // above U+10FFFF
            [0xC3], // truncated 2-byte sequence
            [0xE2, 0x82] // truncated 3-byte sequence
        ]

        static func document(key: [UInt8] = Array("key".utf8), value: [UInt8]) -> Data {
            Data(Array(#"{""#.utf8) + key + Array(#"": ""#.utf8) + value + Array(#""}"#.utf8))
        }

        @Test("Invalid UTF-8 in string value", arguments: invalidUTF8Sequences)
        func invalidUTF8Value(sequence: [UInt8]) throws {
            let values: [[UInt8]] = [
                sequence,
                Array("a long ascii prefix".utf8) + sequence + Array("and suffix".utf8),
                Array(#"escaped\n"#.utf8) + sequence
            ]
            for value in values {
                let data = Self.document(value: value)
                #expect(throws: JSON.DeserializationError.invalidUnicode) {
                    _ = try JSON(data)
                }
            }
        }

        @Test("Invalid UTF-8 in object key", arguments: invalidUTF8Sequences)
        func invalidUTF8Key(sequence: [UInt8]) throws {
            for key in [sequence, Array(#"escaped\n"#.utf8) + sequence] {
                let data = Self.document(key: key, value: Array("value".utf8))
                #expect(throws: JSON.DeserializationError.invalidUnicode) {
                    _ = try JSON(data)
                }
            }
        }

        @Test("Invalid UTF-8 at every lane position", arguments: invalidUTF8Sequences)
        func invalidUTF8LanePosition(sequence: [UInt8]) throws {
            for offset in 0 ..< 48 {
                let bytes = Array(repeating: UInt8(ascii: "a"), count: offset) + sequence + Array(repeating: UInt8(ascii: "b"), count: 64 - offset)
                #expect(throws: JSON.DeserializationError.invalidUnicode) {
                    _ = try JSON(Self.document(value: bytes))
                }
                #expect(throws: JSON.DeserializationError.invalidUnicode) {
                    _ = try JSON(Self.document(key: bytes, value: Array("value".utf8)))
                }
            }
        }

        @Test("Invalid UTF-8 in fragment")
        func invalidUTF8Fragment() throws {
            let data = Data([0x22, 0xFF, 0x22])
            #expect(throws: JSON.DeserializationError.invalidUnicode) {
                _ = try JSON(data)
            }
        }

        @Test(
            "Incomplete literal",
            arguments: ["t", "tru", "[tru]", "[trux]", "[tRue]", "f", "fals", "[fals]", "[falsy]", "[fAlse]", "n", "nul", "[nul]", "[nulx]", "[nUll]"]
        )
        func incompleteLiteral(raw: String) {
            #expect(throws: JSON.DeserializationError.invalidLiteral) {
                _ = try JSON(Data(raw.utf8))
            }
        }

        @Test(
            "Invalid number",
            arguments: [
                "-",
                "[-]",
                "[-a]",
                "-01",
                "[01]",
                "1.",
                "[1.]",
                "[1.e5]",
                "1e",
                "[1e]",
                "1e+",
                "[1e+]",
                "[1e-]",
                "[1.5e]",
                "[1eE]",
                "[1,-]",
                "[1, -a]",
                "[1,01]",
                "[1, 01]",
                "[1,-01]",
                "[1,2.]",
                "[1,2.e5]",
                "[1,2e]",
                "[1, 2e+]",
                "[1,2,3,4,5,6,7,8,00]",
                "[1,2,3,4,5,6,7,8,9.]",
                "[1,-",
                "[1,2."
            ]
        )
        func invalidNumber(raw: String) {
            #expect(throws: JSON.DeserializationError.invalidNumber) {
                _ = try JSON(Data(raw.utf8))
            }
            #expect(throws: JSON.DeserializationError.invalidNumber) {
                _ = try JSON(Data((raw + String(repeating: " ", count: 80)).utf8))
            }
        }

        @Test(
            "Invalid character",
            arguments: ["x", "[x]", "[1,x]", "[+1]", "[.5]", "[']", #"{"a":x}"#, "[True]", "[NaN]"]
        )
        func invalidCharacter(raw: String) {
            #expect(throws: JSON.DeserializationError.invalidCharacter) {
                _ = try JSON(Data(raw.utf8))
            }
        }

        @Test(
            "Trailing content",
            arguments: ["[1] 2", "[1]]", "{}{}", "{} x", "true false", "1 x", "1x", "nullnull", #""a""b""#, "[],"]
        )
        func trailingContent(raw: String) {
            #expect(throws: JSON.DeserializationError.invalidJSON) {
                _ = try JSON(Data(raw.utf8))
            }
        }

        @Test(
            "Missing object key",
            arguments: ["{", "{1:2}", "{,}", #"{"a":1,}"#, #"{"a":1,"#, #"{"a":1,2}"#, "{null:1}"]
        )
        func missingObjectKey(raw: String) {
            #expect(throws: JSON.DeserializationError.missingObjectKey) {
                _ = try JSON(Data(raw.utf8))
            }
        }

        @Test(
            "Missing colon",
            arguments: [#"{"a" 1}"#, #"{"a"}"#, #"{"a""#, #"{"a","b"}"#, #"{"a\n" 1}"#, #"{"a\n""#, #"{"a":1,"b"}"#]
        )
        func missingColon(raw: String) {
            #expect(throws: JSON.DeserializationError.expectedColon) {
                _ = try JSON(Data(raw.utf8))
            }
        }

        @Test(
            "Malformed object",
            arguments: [#"{"a":1 "b":2}"#, #"{"a":1]"#, #"{"a":1:2}"#, #"{"a":[1,2] "b":3}"#, #"[{"a":1 2}]"#]
        )
        func malformedObject(raw: String) {
            #expect(throws: JSON.DeserializationError.expectedCommaOrBrace) {
                _ = try JSON(Data(raw.utf8))
            }
            #expect(throws: JSON.DeserializationError.expectedCommaOrBrace) {
                _ = try JSON(Data((raw + String(repeating: " ", count: 80)).utf8))
            }
        }

        @Test(
            "Unterminated container",
            arguments: ["[", "[1", "[1,", "[[", #"{"a":"#, #"{"a":1"#, #"{"a":[1"#, #"[{"a":1}"#]
        )
        func unterminatedContainer(raw: String) {
            #expect(throws: JSON.DeserializationError.unexpectedEndOfInput) {
                _ = try JSON(Data(raw.utf8))
            }
        }

        @Test(
            "Unterminated string",
            arguments: [
                #"""#,
                #"["abc"#,
                #"["a long string that runs well beyond a single chunk of input"#,
                #"["abc\n"#,
                #"["abc\"#,
                #"["a long string that runs well beyond a single chunk of input\n"#,
                #"["a long string that runs well beyond a single chunk of input\"#,
                #"["\u"#,
                #"["\u12"#,
                #"["\uD83D\u12"#,
                #"{"abc"#,
                #"{"a long key that runs well beyond a single chunk of the input"#,
                #"{"abc\n"#,
                #"{"abc\"#,
                #"{"\u12"#
            ]
        )
        func unterminatedString(raw: String) {
            #expect(throws: JSON.DeserializationError.unexpectedEndOfInput) {
                _ = try JSON(Data(raw.utf8))
            }
        }

        @Test(
            "Invalid unicode escape",
            arguments: [
                #"\u12"#,
                #"\u12G4"#,
                #"\u 123"#,
                #"\uD83D"#,
                #"\uD83Dabc"#,
                #"\uD83D\n"#,
                #"\uD83D\u0041"#,
                #"\uD83D\uD83D"#,
                #"\uDBFF\uE000"#,
                #"\uDE97"#,
                #"\uDC00"#,
                #"\uDFFF\uD83D"#
            ]
        )
        func invalidUnicodeEscape(escape: String) {
            for raw in [#"["\#(escape)"]"#, #"["prefix\#(escape)suffix"]"#, #"{"\#(escape)":1}"#, #"{"a":"\#(escape)"}"#] {
                #expect(throws: JSON.DeserializationError.invalidUnicode, "\(raw)") {
                    _ = try JSON(Data(raw.utf8))
                }
            }
        }

        @Test("High surrogate at end of input")
        func highSurrogateAtEnd() {
            for raw in [#"["\uD83D"#, #"["\uD83D\"#, #"{"\uD83D"#] {
                #expect(throws: JSON.DeserializationError.invalidUnicode, "\(raw)") {
                    _ = try JSON(Data(raw.utf8))
                }
            }
        }

        @Test(
            "Invalid escape",
            arguments: [#"\x"#, #"\a"#, #"\U0041"#, #"\0"#, #"\'"#, #"\N"#, "\\\n"]
        )
        func invalidEscape(escape: String) {
            for raw in [#"["\#(escape)"]"#, #"["a long ascii prefix \#(escape)"]"#, #"{"\#(escape)":1}"#] {
                #expect(throws: JSON.DeserializationError.invalidEscape, "\(raw)") {
                    _ = try JSON(Data(raw.utf8))
                }
            }
        }

        @Test("Control byte at every lane position", arguments: [UInt8(0x00), 0x01, 0x09, 0x0A, 0x0D, 0x1F])
        func controlByteLanePosition(control: UInt8) {
            for length in 0..<40 {
                let prefix = Array(repeating: UInt8(ascii: "a"), count: length)
                let value = Data(Array(#"[""#.utf8) + prefix + [control] + Array(#"","padding-padding-padding"]"#.utf8))
                #expect(throws: JSON.DeserializationError.invalidString, "length \(length)") {
                    _ = try JSON(value)
                }
                let escaped = Data(Array(#"["\n"#.utf8) + prefix + [control] + Array(#"","padding-padding-padding"]"#.utf8))
                #expect(throws: JSON.DeserializationError.invalidString, "length \(length)") {
                    _ = try JSON(escaped)
                }
                let key = Data(Array(#"{""#.utf8) + prefix + [control] + Array(#"":"padding-padding-padding"}"#.utf8))
                #expect(throws: JSON.DeserializationError.invalidString, "length \(length)") {
                    _ = try JSON(key)
                }
            }
        }

        @Test("Invalid whitespace byte at every lane position", arguments: [UInt8(0x00), 0x0B, 0x0C, 0x1F, 0x85, 0xA0])
        func invalidWhitespaceByteLanePosition(invalid: UInt8) {
            for length in 0..<40 {
                let run = Array(repeating: UInt8(ascii: " "), count: length)
                let data = Data(Array("[".utf8) + run + [invalid] + Array(repeating: UInt8(ascii: " "), count: 20) + Array("1]".utf8))
                #expect(throws: JSON.DeserializationError.invalidCharacter, "length \(length)") {
                    _ = try JSON(data)
                }
            }
        }

        @Test("Invalid whitespace byte at every position of a long run", arguments: [UInt8(0x00), 0x0B, 0x1F, 0x21, 0xA0])
        func invalidWhitespaceByteInLongRun(invalid: UInt8) {
            for length in [8, 9, 15, 16, 17, 63, 64, 65, 72, 79, 80, 127, 128, 129, 150] {
                for position in 0..<length {
                    var run = Array(repeating: UInt8(ascii: " "), count: length)
                    run[position] = invalid
                    let data = Data(Array("[ ".utf8) + run + Array(" 1]".utf8))
                    #expect(throws: JSON.DeserializationError.invalidCharacter, "length \(length) position \(position)") {
                        _ = try JSON(data)
                    }
                }
            }
        }

        @Test("Whitespace longer than one chunk then end of input")
        func unterminatedWhitespace() {
            for length in 0..<200 {
                let raw = "[" + String(repeating: " ", count: length)
                #expect(throws: JSON.DeserializationError.unexpectedEndOfInput, "length \(length)") {
                    _ = try JSON(Data(raw.utf8))
                }
            }
        }

    }

    @Test("Valid multi-byte UTF-8")
    func validMultiByteUTF8() throws {
        let raw = #"{"clé": "héllo wörld — 日本語 🐦", "🐦 \n": "é é"}"#
        let json = try JSON(Data(raw.utf8))
        #expect(json == ["clé": "héllo wörld — 日本語 🐦", "🐦 \n": "é é"])
    }

    @Test("Valid multi-byte UTF-8 at every lane position")
    func validMultiByteUTF8LanePosition() throws {
        for scalar in ["é", "—", "🐦"] {
            for offset in 0 ..< 48 {
                let string = String(repeating: "a", count: offset) + scalar + String(repeating: "b", count: 64 - offset)
                let raw = #"{"\#(string)": "\#(string)"}"#
                #expect(try JSON(Data(raw.utf8)) == [string: .string(string)])
            }
        }
    }

    @Test("Allow invalid UTF-8")
    func allowInvalidUTF8() throws {
        let raw = Data(Array(#"{""#.utf8) + [0xFF] + Array(#"": "a"#.utf8) + [0xC3] + Array(#"\n"}"#.utf8))
        let options = JSON.DeserializationOptions.default.union(.allowInvalidUTF8)
        let expected: JSON = ["\u{FFFD}": "a\u{FFFD}\n"]
        #expect(try JSON.value(for: raw, options: options) == expected)
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            _ = try JSON.value(for: raw, options: .default)
        }
    }

    @Test("Deserialization Recursion Depth Limit")
    func depthLimit() async throws {
        let raw = #"""
        {
            "foo": [1, 2, 3],
            "bar": null
        }
        """#
        let data = try #require(raw.data(using: .utf8))
        let json = try JSON.withRecursionDepthLimit(3) {
            try JSON(data)
        }
        #expect(json == ["foo": [1, 2, 3], "bar": nil])
        #expect(throws: JSON.DeserializationError.depthLimitExceeded) {
            try JSON.withRecursionDepthLimit(2) {
                try JSON(data)
            }
        }
        await #expect(throws: JSON.DeserializationError.depthLimitExceeded) {
            try await JSON.withRecursionDepthLimit(2) {
                await Task.yield()
                return try JSON(data)
            }
        }
        _ = try JSON.withRecursionDepthLimit(2) {
            try JSON.value(for: data, options: .ignoreRecursionDepthLimit)
        }
        _ = try await JSON.withRecursionDepthLimit(2) {
            await Task.yield()
            return try JSON.value(for: data, options: .ignoreRecursionDepthLimit)
        }
    }

    @Test("Tape Respects The Recursion Depth Limit")
    func tapeDepthLimit() {
        for depth in 1...8 {
            for limit in 0...9 {
                for inner in ["1", "[]", "{}", "\"a\"", ""] {
                    let arrays = String(repeating: "[", count: depth) + inner + String(repeating: "]", count: depth)
                    let objects = String(repeating: "{\"a\":", count: depth) + (inner.isEmpty ? "null" : inner) + String(repeating: "}", count: depth)
                    JSON.withRecursionDepthLimit(limit) {
                        DeserializationTests.expectTapeParity(Data(arrays.utf8))
                        DeserializationTests.expectTapeParity(Data(objects.utf8))
                    }
                }
            }
        }
    }

    @Test("Deserialization Input Size Limit")
    func inputSizeLimit() async throws {
        let raw = #"""
        {
            "foo": [1, 2, 3],
            "bar": null
        }
        """#
        let data = try #require(raw.data(using: .utf8))
        let json = try JSON.withInputSizeLimit(50) {
            try JSON(data)
        }
        #expect(json == ["foo": [1, 2, 3], "bar": nil])
        #expect(throws: JSON.DeserializationError.inputSizeLimitExceeded) {
            try JSON.withInputSizeLimit(12) {
                try JSON(data)
            }
        }
        await #expect(throws: JSON.DeserializationError.inputSizeLimitExceeded) {
            try await JSON.withInputSizeLimit(12) {
                await Task.yield()
                return try JSON(data)
            }
        }
        _ = try JSON.withInputSizeLimit(12) {
            try JSON.value(for: data, options: .ignoreInputSizeLimit)
        }
        _ = try await JSON.withInputSizeLimit(12) {
            await Task.yield()
            return try JSON.value(for: data, options: .ignoreInputSizeLimit)
        }
    }

    @Test("Warm Limits")
    func warmLimits() {
        JSON.warmLimits()
        #expect(JSON.defaultRecursionDepthLimit >= 16)
        #expect(JSON.defaultRecursionDepthLimit <= 256)
        #expect(JSON.defaultInputSizeLimit >= 1024 * 1024)
        #expect(JSON.defaultInputSizeLimit <= 50 * 1024 * 1024)
    }

    @Test(
        "Input size limit for physical memory",
        arguments: [
            (0, 1_048_576),
            (67_108_864, 1_048_576),
            (104_857_600, 1_048_576),
            (1_073_741_824, 10_737_418),
            (5_242_880_000, 52_428_800),
            (17_179_869_184, 52_428_800),
            (274_877_906_944, 52_428_800),
            (UInt64.max, 52_428_800)
        ] as [(UInt64, Int)]
    )
    func inputSizeLimitForPhysicalMemory(physicalMemory: UInt64, expected: Int) {
        #expect(JSON.inputSizeLimit(forPhysicalMemory: physicalMemory) == expected)
    }

    @Suite("Duplicate Key Tests")
    struct DuplicateKeyTests {

        @Test("Duplicate Keys in Object")
        func duplicateKeys() throws {
            let raw = #"""
            {"foo": true, "foo": false}
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == ["foo": false]) // Last key wins
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Duplicate Keys Not Allowed")
        func duplicateKeysNotAllowed() throws {
            let raw = #"""
            {"foo": true, "foo": false}
            """#
            let data = try #require(raw.data(using: .utf8))
            #expect(throws: JSON.DeserializationError.duplicateKey) {
                _ = try JSON.value(for: data, options: .requireUniqueKeys)
            }
        }

        @Test("Unique Keys Are Accepted When Required")
        func uniqueKeysRequired() throws {
            let raw = #"""
            [{"a":1,"b":2},{"c":3,"d":4,"e":5},{"a":6,"b":7},{"f":{"a":8,"g":9},"a":10}]
            """#
            let json = try JSON.value(for: Data(raw.utf8), options: .requireUniqueKeys)
            #expect(json == [["a": 1, "b": 2], ["c": 3, "d": 4, "e": 5], ["a": 6, "b": 7], ["f": ["a": 8, "g": 9], "a": 10]])
        }

        @Test(
            "Duplicate Keys In Later Objects Not Allowed",
            arguments: [
                #"[{"a":1,"b":2},{"c":3,"d":4,"c":5}]"#,
                #"[{"a":1,"b":2},{"a":3,"b":4},{"a":5,"b":6,"a":7}]"#,
                #"{"a":{"b":1,"c":2,"b":3}}"#,
                #"{"a":1,"b":{"a":2},"a":3}"#,
                #"{"\u0061":1,"a":2}"#,
                #"{"a":null,"a":null}"#
            ]
        )
        func laterDuplicateKeys(raw: String) {
            #expect(throws: JSON.DeserializationError.duplicateKey) {
                _ = try JSON.value(for: Data(raw.utf8), options: .requireUniqueKeys)
            }
        }

        @Test("Duplicate Key In Large Object")
        func duplicateKeyInLargeObject() throws {
            let count = 500
            let members = (0..<count).map { #""key_\#($0)":\#($0)"# }
            let unique = "{" + members.joined(separator: ",") + "}"
            let duplicated = "{" + (members + [#""key_0":true"#]).joined(separator: ",") + "}"
            var expected = JSON.Object(uniqueKeysWithValues: (0..<count).map { ("key_\($0)", JSON.number(.init($0))) })
            #expect(try JSON.value(for: Data(unique.utf8), options: .requireUniqueKeys) == .object(expected))
            #expect(throws: JSON.DeserializationError.duplicateKey) {
                _ = try JSON.value(for: Data(duplicated.utf8), options: .requireUniqueKeys)
            }
            expected["key_0"] = true
            #expect(try JSON(Data(duplicated.utf8)) == .object(expected))
        }
    }

    @Suite("Repeated Object Shape Tests")
    struct RepeatedShapeTests {

        @Test("Objects With Repeated Keys")
        func repeatedShapes() throws {
            let raw = #"""
            [{"a":1,"b":"x"},{"a":2,"b":"y"},{"a":3,"b":"z"}]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == [["a": 1, "b": "x"], ["a": 2, "b": "y"], ["a": 3, "b": "z"]])
            let fromString = try JSON(jsonString: raw)
            #expect(fromString == json)
        }

        @Test("Nested Objects With Alternating Shapes")
        func nestedAlternatingShapes() throws {
            let raw = #"""
            [{"id":1,"user":{"name":"a","tag":"t"}},{"id":2,"user":{"name":"b","tag":"u"}},{"id":3,"user":{"name":"c","tag":"v"}}]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == [
                ["id": 1, "user": ["name": "a", "tag": "t"]],
                ["id": 2, "user": ["name": "b", "tag": "u"]],
                ["id": 3, "user": ["name": "c", "tag": "v"]]
            ])
        }

        @Test("Same Keys In Different Order")
        func differentKeyOrder() throws {
            let raw = #"""
            [{"a":1,"b":2},{"b":3,"a":4},{"a":5,"b":6}]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == [["a": 1, "b": 2], ["a": 4, "b": 3], ["a": 5, "b": 6]])
        }

        @Test("Duplicate Keys After A Repeated Shape")
        func duplicateKeysAfterShape() throws {
            let raw = #"""
            [{"a":1,"b":2},{"a":1,"b":2,"a":3},{"a":4,"b":5}]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == [["a": 1, "b": 2], ["a": 3, "b": 2], ["a": 4, "b": 5]])
        }

        @Test("Repeated Shapes With Omitted Null Keys")
        func omitNullKeys() throws {
            let raw = #"""
            [{"a":1,"b":null},{"a":2,"b":null},{"a":3,"b":4}]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON.value(for: data, options: .omitNullKeys)
            #expect(json == [["a": 1], ["a": 2], ["a": 3, "b": 4]])
            let withNulls = try JSON(data)
            #expect(withNulls == [["a": 1, "b": nil], ["a": 2, "b": nil], ["a": 3, "b": 4]])
        }

        @Test("Repeated Shapes With Omitted Null Values")
        func omitNullValues() throws {
            let raw = #"""
            [{"a":[1,null],"b":null},{"a":[null,2],"b":null},null]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON.value(for: data, options: .omitNullValues)
            #expect(json == [["a": [1]], ["a": [2]]])
        }

        @Test("Repeated Long And Escaped Keys")
        func longAndEscapedKeys() throws {
            let raw = #"""
            [{"a_very_long_key_name_indeed":1,"esc\"aped\nkey":2},{"a_very_long_key_name_indeed":3,"esc\"aped\nkey":4}]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == [
                ["a_very_long_key_name_indeed": 1, "esc\"aped\nkey": 2],
                ["a_very_long_key_name_indeed": 3, "esc\"aped\nkey": 4]
            ])
        }

        @Test("Many Distinct Shapes")
        func manyDistinctShapes() throws {
            let count = 600
            let raw = "[" + (0..<count).map { #"{"k\#($0)":\#($0),"shared":true}"# }.joined(separator: ",") + "]"
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            let expected = JSON.array((0..<count).map { .object(["k\($0)": .number(.init($0)), "shared": true]) })
            #expect(json == expected)
        }

        @Test("Empty Strings And Keys")
        func emptyStringsAndKeys() throws {
            let raw = #"""
            [{"":"","a":""},{"":"x","a":""}]
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == [["": "", "a": ""], ["": "x", "a": ""]])
        }

        @Test("Embedded NUL Character In String")
        func embeddedNul() throws {
            let raw = #"""
            {"a\u0000b":"c\u0000d"}
            """#
            let data = try #require(raw.data(using: .utf8))
            let json = try JSON(data)
            #expect(json == ["a\u{0}b": "c\u{0}d"])
        }
    }

    static func expectTapeParity(
        _ data: Data
    ) {
        let expected = try? JSON.value(
            for: data,
            options: [.fragmentsAllowed, .allowByteOrderMark]
        )
        let count = data.count
        let start = UnsafeMutablePointer<UInt8>.allocate(capacity: max(count, 1))
        defer {
            start.deallocate()
        }
        data.copyBytes(
            to: start,
            count: count
        )
        var actual: JSON?
        if let tape = Tape.read(
            start,
            count,
            maxDepth: JSON.recursionDepthLimit,
            allowByteOrderMark: true
        ) {
            actual = Tape.json(
                at: 0,
                tape.nodes,
                start
            )
            tape.nodes.deallocate()
        }
        #expect(actual == expected, "\(String(decoding: data, as: UTF8.self))")
        if let actual,
           let expected {
            let options: JSON.SerializationOptions = [.fragmentsAllowed, .sortedKeys]
            #expect((try? JSON.data(from: actual, options: options)) == (try? JSON.data(from: expected, options: options)))
        }
    }

    struct SplitMix {

        init(seed: UInt64) {
            state = seed
        }

        mutating func next() -> UInt64 {
            state &+= 0x9E37_79B9_7F4A_7C15
            var value = state
            value = (value ^ (value >> 30)) &* 0xBF58_476D_1CE4_E5B9
            value = (value ^ (value >> 27)) &* 0x94D0_49BB_1331_11EB
            return value ^ (value >> 31)
        }

        private var state: UInt64

    }

}
