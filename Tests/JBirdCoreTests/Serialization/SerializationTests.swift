// JBird
// SerializationTests.swift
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

@Suite("Serialization Tests")
struct SerializationTests {

    @Test("Fragment Serialization Rules")
    func fragmentSerializationRules() throws {
        let fragment: JSON = true
        let data = try fragment.serialize()
        let str = try #require(String(data: data, encoding: .utf8))
        let expected = #"""
        true
        """#
        #expect(str == expected)
        #expect(throws: JSON.SerializationError.illegalFragment) {
            try JSON.data(from: fragment, options: [])
        }
    }

    @Test("Byte Order Mark Serialization")
    func byteOrderMarkSerialization() throws {
        let json: JSON = true
        let data = try JSON.data(from: json, options: .default)
        #expect(data == Data([0x74, 0x72, 0x75, 0x65]))
        let withBom = try JSON.data(from: json, options: .default.union(.includeByteOrderMark))
        #expect(withBom == Data([0xEF, 0xBB, 0xBF, 0x74, 0x72, 0x75, 0x65]))
    }

    @Test("Omit Single Null Key")
    func omitSingleNullKey() throws {
        let json: JSON = ["a": nil]
        let data = try JSON.data(from: json, options: .omitNullKeys)
        let str = try #require(String(data: data, encoding: .utf8))
        let expected = #"""
        {}
        """#
        #expect(str == expected)
        let stringified = try JSON.string(from: json, options: .omitNullKeys)
        #expect(stringified == expected)
    }

    @Test("Omit Multiple Null Keys")
    func omitNullKeys() throws {
        let json: JSON = ["a": nil, "b": 1]
        let data = try JSON.data(from: json, options: .omitNullKeys)
        let str = try #require(String(data: data, encoding: .utf8))
        let expected = #"""
        {"b":1}
        """#
        #expect(str == expected)
        let stringified = try JSON.string(from: json, options: .omitNullKeys)
        #expect(stringified == expected)
    }

    @Suite("Literal Value Serialization Tests")
    struct LiteralTests {

        @Test("`true` Serialization")
        func serializeTrue() throws {
            let json: JSON = true
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            true
            """#
            #expect(str == expected)
            let stringified = try json.stringify()
            #expect(stringified == expected)
        }

        @Test("`false` Serialization")
        func serializeFalse() throws {
            let json: JSON = false
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            false
            """#
            #expect(str == expected)
            let stringified = try json.stringify()
            #expect(stringified == expected)
        }

        @Test("`null` Serialization")
        func serializeNull() throws {
            let json: JSON = nil
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            null
            """#
            #expect(str == expected)
            let stringified = try json.stringify()
            #expect(stringified == expected)
            #expect(throws: JSON.SerializationError.illegalFragment) {
                try JSON.data(from: json, options: [.omitNullValues, .fragmentsAllowed])
            }
        }

    }

    @Suite("Number Value Serialization Tests")
    struct NumberTests {

        @Suite("Integer Serialization Tests")
        struct IntegerTests {

            @Test("Normal Integer Serialization")
            func normal() throws {
                let json: JSON = 1_231_421
                let data = try json.serialize()
                let str = try #require(String(data: data, encoding: .utf8))
                let expected = #"""
                1231421
                """#
                #expect(str == expected)
                let stringified = try json.stringify()
                #expect(stringified == expected)
            }

            @Test("Negative Integer Serialization")
            func negative() throws {
                let json: JSON = -1_231_421
                let data = try json.serialize()
                let str = try #require(String(data: data, encoding: .utf8))
                let expected = #"""
                -1231421
                """#
                #expect(str == expected)
                let stringified = try json.stringify()
                #expect(stringified == expected)
            }

        }

        @Suite("Floating Point Serialization Tests")
        struct DoubleTests {

            @Test("Normal Double Serialization")
            func normal() throws {
                let json: JSON = 123.12
                let data = try json.serialize()
                let str = try #require(String(data: data, encoding: .utf8))
                let expected = #"""
                123.12
                """#
                #expect(str == expected)
                let stringified = try json.stringify()
                #expect(stringified == expected)
            }

            @Test("Negative Double Serialization")
            func negative() throws {
                let json: JSON = -123.12
                let data = try json.serialize()
                let str = try #require(String(data: data, encoding: .utf8))
                let expected = #"""
                -123.12
                """#
                #expect(str == expected)
                let stringified = try json.stringify()
                #expect(stringified == expected)
            }

            @Test("Zero Double Serialization")
            func zero() throws {
                let json: JSON = 0.0
                let data = try json.serialize()
                let str = try #require(String(data: data, encoding: .utf8))
                let expected = #"""
                0.0
                """#
                #expect(str == expected)
                let stringified = try json.stringify()
                #expect(stringified == expected)
            }

            @Test("Whole Double Serialization")
            func whole() throws {
                let json: JSON = 31.0
                let data = try json.serialize()
                let str = try #require(String(data: data, encoding: .utf8))
                let expected = #"""
                31.0
                """#
                #expect(str == expected)
                let stringified = try json.stringify()
                #expect(stringified == expected)
            }

            @Test("Scientific Double Small Serialization")
            func scientificSmall() throws {
                let json: JSON = 0.00000000123
                let data = try json.serialize()
                let str = try #require(String(data: data, encoding: .utf8))
                let expected = #"""
                1.23e-09
                """#
                #expect(str == expected)
                let stringified = try json.stringify()
                #expect(stringified == expected)
            }

            @Test("Scientific Double Large Serialization")
            func scientificLarge() throws {
                let json = JSON(Double(90_000_234_123_441_234_123))
                let data = try json.serialize()
                let str = try #require(String(data: data, encoding: .utf8))
                let expected = #"""
                9.000023412344124e+19
                """#
                #expect(str == expected)
                let stringified = try json.stringify()
                #expect(stringified == expected)
            }

            @Suite("Non Conforming Floating Point Serialization")
            struct NonConforming {

                @Test("Standard Behavior")
                func standard() throws {
                    let nan = JSON(Double.nan)
                    let inf = JSON(Double.infinity)
                    let negInf = JSON(-Double.infinity)
                    #expect(throws: JSON.SerializationError.invalidFloat) {
                        try nan.serialize()
                    }
                    #expect(throws: JSON.SerializationError.invalidFloat) {
                        try inf.serialize()
                    }
                    #expect(throws: JSON.SerializationError.invalidFloat) {
                        try negInf.serialize()
                    }
                }

                @Suite("Allow Non Conforming Behavior")
                struct AllowNonConforming {

                    @Test("Allowed NaN")
                    func nan() throws {
                        let json = JSON(Double.nan)
                        let data = try JSON.data(from: json, options: [.fragmentsAllowed, .allowNonConformingFloatingPointValues])
                        let str = try #require(String(data: data, encoding: .utf8))
                        let expected = #"""
                        "NaN"
                        """#
                        #expect(str == expected)
                    }

                    @Test("Allowed Positive Infinity")
                    func positiveInfinity() throws {
                        let json = JSON(Double.infinity)
                        let data = try JSON.data(from: json, options: [.fragmentsAllowed, .allowNonConformingFloatingPointValues])
                        let str = try #require(String(data: data, encoding: .utf8))
                        let expected = #"""
                        "Infinity"
                        """#
                        #expect(str == expected)
                    }

                    @Test("Allowed Negative Infinity")
                    func negativeInfinity() throws {
                        let json = JSON(-Double.infinity)
                        let data = try JSON.data(from: json, options: [.fragmentsAllowed, .allowNonConformingFloatingPointValues])
                        let str = try #require(String(data: data, encoding: .utf8))
                        let expected = #"""
                        "-Infinity"
                        """#
                        #expect(str == expected)
                    }

                }

                @Suite("Nullify Non Conforming Behavior")
                struct NullifyNonConformingStandard {

                    @Test("Allowed NaN")
                    func nan() throws {
                        let json = JSON(Double.nan)
                        let data = try JSON.data(
                            from: json,
                            options: [
                                .fragmentsAllowed,
                                .allowNonConformingFloatingPointValues,
                                .nullifyNonConformingFloatingPointValues
                            ]
                        )
                        let str = try #require(String(data: data, encoding: .utf8))
                        let expected = #"""
                        null
                        """#
                        #expect(str == expected)
                    }

                    @Test("Allowed Positive Infinity")
                    func positiveInfinity() throws {
                        let json = JSON(Double.infinity)
                        let data = try JSON.data(
                            from: json,
                            options: [
                                .fragmentsAllowed,
                                .allowNonConformingFloatingPointValues,
                                .nullifyNonConformingFloatingPointValues
                            ]
                        )
                        let str = try #require(String(data: data, encoding: .utf8))
                        let expected = #"""
                        null
                        """#
                        #expect(str == expected)
                    }

                    @Test("Allowed Negative Infinity")
                    func negativeInfinity() throws {
                        let json = JSON(-Double.infinity)
                        let data = try JSON.data(
                            from: json,
                            options: [
                                .fragmentsAllowed,
                                .allowNonConformingFloatingPointValues,
                                .nullifyNonConformingFloatingPointValues
                            ]
                        )
                        let str = try #require(String(data: data, encoding: .utf8))
                        let expected = #"""
                        null
                        """#
                        #expect(str == expected)
                    }

                }

                @Test(
                    "Conforming Values Are Unaffected",
                    arguments: [
                        [.fragmentsAllowed, .allowNonConformingFloatingPointValues],
                        [.fragmentsAllowed, .allowNonConformingFloatingPointValues, .nullifyNonConformingFloatingPointValues],
                        [.fragmentsAllowed, .nullifyNonConformingFloatingPointValues],
                    ] as [JSON.SerializationOptions]
                )
                func conformingValues(options: JSON.SerializationOptions) throws {
                    for double in [0, -0.0, 1, 31, 3.14, -102_094.1239, 1e-7, 1e16, Double.greatestFiniteMagnitude, .leastNonzeroMagnitude] {
                        let expected = try JSON.string(from: JSON(double), options: .fragmentsAllowed)
                        #expect(expected != "null", "\(double)")
                        #expect(try JSON.string(from: JSON(double), options: options) == expected, "\(double)")
                        #expect(try JSON.string(from: [JSON(double)], options: options) == "[\(expected)]", "\(double)")
                        #expect(try JSON.string(from: ["value": JSON(double)], options: options) == #"{"value":\#(expected)}"#, "\(double)")
                    }
                }

                @Test("Exceptional Values In Containers")
                func exceptionalValuesInContainers() throws {
                    let json: JSON = [1.5, JSON(Double.nan), JSON(Double.infinity), JSON(-Double.infinity), 2.5]
                    #expect(throws: JSON.SerializationError.invalidFloat) {
                        try JSON.string(from: json)
                    }
                    #expect(try JSON.string(from: json, options: [.allowNonConformingFloatingPointValues]) == #"[1.5,"NaN","Infinity","-Infinity",2.5]"#)
                    #expect(try JSON.string(from: json, options: [.allowNonConformingFloatingPointValues, .nullifyNonConformingFloatingPointValues]) == "[1.5,null,null,null,2.5]")
                }

            }

            @Suite("Truncating Whole Numbers")
            struct TruncatingWholeNumbers {

                @Test("Zero")
                func zero() throws {
                    let json: JSON = 0.0
                    let data = try JSON.data(from: json, options: [.fragmentsAllowed, .truncateWholeFloatingPointValues])
                    let str = try #require(String(data: data, encoding: .utf8))
                    let expected = #"""
                    0
                    """#
                    #expect(str == expected)
                }

                @Test("Positive")
                func positive() throws {
                    let json: JSON = 5.0
                    let data = try JSON.data(from: json, options: [.fragmentsAllowed, .truncateWholeFloatingPointValues])
                    let str = try #require(String(data: data, encoding: .utf8))
                    let expected = #"""
                    5
                    """#
                    #expect(str == expected)
                }

                @Test("Negative")
                func negative() throws {
                    let json: JSON = -75.0
                    let data = try JSON.data(from: json, options: [.fragmentsAllowed, .truncateWholeFloatingPointValues])
                    let str = try #require(String(data: data, encoding: .utf8))
                    let expected = #"""
                    -75
                    """#
                    #expect(str == expected)
                }

                @Test(
                    "Parsed Numbers",
                    arguments: [
                        ("1.0", "1"),
                        ("1.00", "1"),
                        ("-0.0", "-0"),
                        ("0.000", "0"),
                        ("1e2", "100"),
                        ("1.50", "1.50"),
                        ("100.25", "100.25"),
                        ("1e+16", "1e+16"),
                        ("1e400", "1e+400"),
                        ("0e-25", "0e-25"),
                        ("7", "7"),
                        ("18446744073709551616", "18446744073709551616"),
                        ("1.0000000000000000000000000", "1"),
                        ("1.0000000000000000000000001", "1.0000000000000000000000001"),
                        ("1.0000000000000000000000000e5", "1.0000000000000000000000000e5"),
                        ("123456789012345678901234567890.000", "123456789012345678901234567890"),
                    ]
                )
                func parsed(
                    literal: String,
                    expected: String
                ) throws {
                    let json = try JSON(jsonString: literal)
                    #expect(try JSON.string(from: json, options: [.fragmentsAllowed, .truncateWholeFloatingPointValues]) == expected)
                    #expect(try JSON(jsonString: expected) == json)
                }

            }

        }

    }

    @Suite("Array Serialization Tests")
    struct ArrayTests {

        @Test("Empty Array")
        func empty() throws {
            let json: JSON = []
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            []
            """#
            #expect(str == expected)
            let stringified = try json.stringify()
            #expect(stringified == expected)
        }

    }

    @Suite("Object Serialization Tests")
    struct ObjectTests {

        @Test("Empty Object Serialization")
        func empty() throws {
            let json: JSON = [:]
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            {}
            """#
            #expect(str == expected)
            let stringified = try json.stringify()
            #expect(stringified == expected)
        }

        @Test("Single Field Object Serialization")
        func singleField() throws {
            let json: JSON = ["hello": "world"]
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            {"hello":"world"}
            """#
            #expect(str == expected)
            let stringified = try json.stringify()
            #expect(stringified == expected)
        }

        @Test("Multiple Field Object Serialization")
        func multipleFields() throws {
            let json: JSON = [
                "foo": true,
                "bar": false,
                "baz": nil
            ]
            let data = try JSON.data(from: json, options: .sortedKeys)
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            {"bar":false,"baz":null,"foo":true}
            """#
            #expect(str == expected)
            let stringified = try JSON.string(from: json, options: .sortedKeys)
            #expect(stringified == expected)
        }

        @Test("Pretty Printed Object Serialization")
        func prettyPrinted() throws {
            let json: JSON = [
                "foo": true,
                "bar": false,
                "baz": nil,
                "qux": [
                    "a": nil,
                    "b": [1, 2, 3]
                ]
            ]
            let data = try JSON.data(from: json, options: [.sortedKeys, .prettyPrinted])
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            {
              "bar" : false,
              "baz" : null,
              "foo" : true,
              "qux" : {
                "a" : null,
                "b" : [
                  1,
                  2,
                  3
                ]
              }
            }
            """#
            #expect(str == expected)
            let stringified = try JSON.string(from: json, options: [.sortedKeys, .prettyPrinted])
            #expect(stringified == expected)
        }

        @Test("Object Serialization Without Null Keys")
        func omitNullKeys() throws {
            let json: JSON = [
                "foo": true,
                "bar": false,
                "baz": nil,
                "qux": [
                    "a": nil,
                    "b": [1, nil, 3]
                ]
            ]
            let data = try JSON.data(from: json, options: [.sortedKeys, .omitNullKeys])
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            {"bar":false,"foo":true,"qux":{"b":[1,null,3]}}
            """#
            #expect(str == expected)
            let stringified = try JSON.string(from: json, options: [.sortedKeys, .omitNullKeys])
            #expect(stringified == expected)
        }

        @Test("Object Serialization Without Null Values")
        func omitNullValues() throws {
            let json: JSON = [
                "foo": true,
                "bar": false,
                "baz": nil,
                "qux": [
                    "a": nil,
                    "b": [1, nil, 3]
                ]
            ]
            let data = try JSON.data(from: json, options: [.sortedKeys, .omitNullValues])
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            {"bar":false,"foo":true,"qux":{"b":[1,3]}}
            """#
            #expect(str == expected)
            let stringified = try JSON.string(from: json, options: [.sortedKeys, .omitNullValues])
            #expect(stringified == expected)
        }

    }

    @Suite("String Serialization Tests")
    struct StringTests {

        @Test("Normal String Serialization")
        func normal() throws {
            let json: JSON = "abcdefghijklmnopqrstuvwxyz"
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "abcdefghijklmnopqrstuvwxyz"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Quite Serialization")
        func escapedQuote() throws {
            let json: JSON = "\""
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\""
            """#
            #expect(str == expected)
        }

        @Test("Escaped Backslash Serialization")
        func reverseSolidus() throws {
            let json: JSON = "\\"
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\\"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Backslash Serialization")
        func backslash() throws {
            let json: JSON = "\u{0008}"
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\b"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Slash Serialization")
        func escapedSlash() throws {
            let json: JSON = "/"
            let data = try JSON.data(from: json, options: [.escapeForwardSlash, .fragmentsAllowed])
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\/"
            """#
            #expect(str == expected)
        }

        @Test("Regular Slash Serialization")
        func slash() throws {
            let json: JSON = "/"
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "/"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Tab Serialization")
        func tab() throws {
            let json: JSON = "\u{0009}"
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\t"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Formfeed Serialization")
        func formfeed() throws {
            let json: JSON = "\u{000C}"
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\f"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Newline Serialization")
        func newLine() throws {
            let json: JSON = "\n"
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\n"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Carriage Return Serialization")
        func carriageReturn() throws {
            let json: JSON = "\u{000D}"
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\r"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Control Character Serialization")
        func controlCharacter() throws {
            let json: JSON = "\u{001F}"
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\u001F"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Non-ASCII Character Serialization")
        func escapedNonASCII() throws {
            let json: JSON = "é"
            let data = try JSON.data(from: json, options: [.escapeNonASCII, .fragmentsAllowed])
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\u00E9"
            """#
            #expect(str == expected)
        }

        @Test("Regular Non-ASCII Character Serialization")
        func nonASCII() throws {
            let json: JSON = "é"
            let data = try json.serialize()
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "é"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Basic Multilingual Plane External Character Serialization")
        func escapedBMP() throws {
            let json: JSON = "😀"
            let data = try JSON.data(from: json, options: [.escapeSpecialCharacters, .fragmentsAllowed])
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\uD83D\uDE00"
            """#
            #expect(str == expected)
        }

        @Test("Escaped Basic Multilingual Plane External Character Serialization due to ASCII")
        func escapedBMPFromASCII() throws {
            let json: JSON = "😀"
            let data = try JSON.data(from: json, options: [.escapeNonASCII, .fragmentsAllowed])
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "\uD83D\uDE00"
            """#
            #expect(str == expected)
        }

        @Test("Regular Basic Multilingual Plane External Character Serialization")
        func bmp() throws {
            let json: JSON = "😀"
            let data = try JSON.data(from: json, options: [.fragmentsAllowed])
            let str = try #require(String(data: data, encoding: .utf8))
            let expected = #"""
            "😀"
            """#
            #expect(str == expected)
        }
    }

}
