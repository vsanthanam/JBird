// JBird
// SerializationTests.swift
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

    @Test("Byte Order Mark Precedes Containers Once")
    func byteOrderMarkWithContainers() throws {
        let json: JSON = [[1], ["a": [2]]]
        let data = try JSON.data(from: json, options: .includeByteOrderMark)
        #expect(data == Data([0xEF, 0xBB, 0xBF]) + Data(#"[[1],{"a":[2]}]"#.utf8))
        let pretty = try JSON.data(from: [1], options: [.includeByteOrderMark, .prettyPrinted])
        #expect(pretty == Data([0xEF, 0xBB, 0xBF]) + Data("[\n  1\n]".utf8))
    }

    @Test(
        "Fragments Require The Fragments Allowed Option",
        arguments: [true, false, nil, 1, -1.5, "fragment"] as [JSON]
    )
    func fragmentsRequireOption(
        fragment: JSON
    ) throws {
        #expect(throws: JSON.SerializationError.illegalFragment) {
            try JSON.data(from: fragment, options: [])
        }
        #expect(throws: JSON.SerializationError.illegalFragment) {
            try JSON.string(from: fragment, options: [.prettyPrinted, .sortedKeys])
        }
        let expected = try JSON.string(from: fragment, options: .fragmentsAllowed)
        #expect(try JSON.string(from: [fragment], options: []) == "[\(expected)]")
        #expect(try JSON.string(from: fragment, options: [.fragmentsAllowed, .prettyPrinted]) == expected)
    }

    @Test("Containers Do Not Require The Fragments Allowed Option")
    func containersWithoutFragmentsAllowed() throws {
        #expect(try JSON.string(from: [], options: []) == "[]")
        #expect(try JSON.string(from: [:], options: []) == "{}")
        #expect(try JSON.string(from: [1, [2]], options: []) == "[1,[2]]")
        #expect(try JSON.string(from: ["a": [:]], options: []) == #"{"a":{}}"#)
    }

    @Test("Document With Every Value Kind")
    func everyValueKind() throws {
        let json: JSON = [
            "array": [1, "two", [3]],
            "bool": true,
            "double": 1.5,
            "integer": -1,
            "null": nil,
            "object": ["key": "value"],
            "string": "text"
        ]
        let expected = #"{"array":[1,"two",[3]],"bool":true,"double":1.5,"integer":-1,"null":null,"object":{"key":"value"},"string":"text"}"#
        #expect(try JSON.string(from: json, options: .sortedKeys) == expected)
        #expect(try JSON(jsonString: JSON.string(from: json)) == json)
    }

    @Test("Deeply Nested Containers")
    func deeplyNested() throws {
        var array: JSON = []
        var object: JSON = [:]
        for _ in 1..<100 {
            array = [array]
            object = ["k": object]
        }
        let (arrayString, objectString) = try JSON.withRecursionDepthLimit(0) {
            try (JSON.string(from: array), JSON.string(from: object))
        }
        #expect(arrayString == String(repeating: "[", count: 100) + String(repeating: "]", count: 100))
        #expect(objectString == String(repeating: #"{"k":"#, count: 99) + "{}" + String(repeating: "}", count: 99))
    }

    @Test("Serialization Recursion Depth Limit")
    func depthLimit() async throws {
        let json: JSON = ["foo": [1, 2, 3], "bar": nil]
        let string = try JSON.withRecursionDepthLimit(3) {
            try JSON.string(from: json, options: .sortedKeys)
        }
        #expect(string == #"{"bar":null,"foo":[1,2,3]}"#)
        #expect(throws: JSON.SerializationError.depthLimitExceeded) {
            try JSON.withRecursionDepthLimit(2) {
                try JSON.string(from: json)
            }
        }
        await #expect(throws: JSON.SerializationError.depthLimitExceeded) {
            try await JSON.withRecursionDepthLimit(2) {
                await Task.yield()
                return try JSON.data(from: json)
            }
        }
        let ignored = try JSON.withRecursionDepthLimit(2) {
            try JSON.string(from: json, options: [.sortedKeys, .ignoreRecursionDepthLimit])
        }
        #expect(ignored == string)
        let unlimited = try JSON.withRecursionDepthLimit(0) {
            try JSON.string(from: json, options: .sortedKeys)
        }
        #expect(unlimited == string)
    }

    #if DEBUG && canImport(Darwin)
        @Test("Serialize Beyond Available Stack Space")
        func stackSpaceExhausted() async {
            var nested: JSON = [:]
            for _ in 1..<400 {
                nested = ["k": nested]
            }
            let error: (any Error)? = await withCheckedContinuation { [nested] continuation in
                Thread.detachNewThread {
                    do {
                        _ = try JSON.string(from: nested)
                        continuation.resume(returning: nil)
                    } catch {
                        continuation.resume(returning: error)
                    }
                }
            }
            #expect(error as? JSON.SerializationError == .depthLimitExceeded)
        }
    #endif

    static let nestedValues: [JSON] = [
        1,
        "a",
        [],
        [1],
        [[]],
        [[1]],
        [[[]]],
        [[[1]]],
        [:],
        ["a": 1],
        ["a": [:]],
        ["a": ["b": 1]],
        [["a": []]],
        [["a": [1]]],
        [1, [2, [3]]],
        ["a": 1, "b": ["c": [true]]]
    ]

    @Test("Recursion Depth Limit Matches Deserialization", arguments: 1...4, nestedValues)
    func depthLimitParity(limit: Int, json: JSON) throws {
        let text = try JSON.string(from: json, options: [.fragmentsAllowed, .sortedKeys, .ignoreRecursionDepthLimit])
        let deserializes: Bool
        do {
            _ = try JSON.withRecursionDepthLimit(limit) {
                try JSON.value(for: text, options: .fragmentsAllowed)
            }
            deserializes = true
        } catch JSON.DeserializationError.depthLimitExceeded {
            deserializes = false
        }
        let optionSets: [JSON.SerializationOptions] = [[.fragmentsAllowed, .sortedKeys], [.fragmentsAllowed, .sortedKeys, .prettyPrinted]]
        for options in optionSets {
            if deserializes {
                let serialized = try JSON.withRecursionDepthLimit(limit) {
                    try JSON.string(from: json, options: options)
                }
                #expect(try JSON.value(for: serialized, options: .fragmentsAllowed) == json)
            } else {
                #expect(throws: JSON.SerializationError.depthLimitExceeded) {
                    try JSON.withRecursionDepthLimit(limit) {
                        try JSON.string(from: json, options: options)
                    }
                }
            }
        }
    }

    @Test("Recursion Depth Limit Applies After Omitting Nulls")
    func depthLimitOmittedNulls() throws {
        let array: JSON = [nil, nil]
        let object: JSON = ["a": nil]
        let omitted = try JSON.withRecursionDepthLimit(1) {
            try [
                JSON.string(from: array, options: .omitNullValues),
                JSON.string(from: object, options: .omitNullKeys),
                JSON.string(from: object, options: .omitNullValues)
            ]
        }
        #expect(omitted == ["[]", "{}", "{}"])
        for json in [array, object] {
            #expect(throws: JSON.SerializationError.depthLimitExceeded) {
                try JSON.withRecursionDepthLimit(1) {
                    try JSON.string(from: json)
                }
            }
        }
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

            @Test(
                "Signed Integer Boundaries",
                arguments: [
                    (0, "0"),
                    (9, "9"),
                    (10, "10"),
                    (-9, "-9"),
                    (-10, "-10"),
                    (99, "99"),
                    (100, "100"),
                    (-100, "-100"),
                    (4_294_967_295, "4294967295"),
                    (4_294_967_296, "4294967296"),
                    (-2_147_483_648, "-2147483648"),
                    (.max, "9223372036854775807"),
                    (.min, "-9223372036854775808")
                ] as [(Int64, String)]
            )
            func signedBoundaries(
                value: Int64,
                expected: String
            ) throws {
                #expect(try JSON.string(from: JSON(value)) == expected)
            }

            @Test(
                "Unsigned Integer Boundaries",
                arguments: [
                    (0, "0"),
                    (9_223_372_036_854_775_807, "9223372036854775807"),
                    (9_223_372_036_854_775_808, "9223372036854775808"),
                    (9_999_999_999_999_999_999, "9999999999999999999"),
                    (10_000_000_000_000_000_000, "10000000000000000000"),
                    (.max, "18446744073709551615")
                ] as [(UInt64, String)]
            )
            func unsignedBoundaries(
                value: UInt64,
                expected: String
            ) throws {
                #expect(try JSON.string(from: JSON(value)) == expected)
            }

            @Test("Powers Of Ten")
            func powersOfTen() throws {
                for exponent in 0...18 {
                    let power = (0..<exponent).reduce(Int64(1)) { value, _ in value * 10 }
                    let zeros = String(repeating: "0", count: exponent)
                    let nines = String(repeating: "9", count: exponent)
                    #expect(try JSON.string(from: JSON(power)) == "1" + zeros)
                    #expect(try JSON.string(from: JSON(-power)) == "-1" + zeros)
                    #expect(try JSON.string(from: JSON(power - 1)) == (exponent == 0 ? "0" : nines))
                }
            }

            @Test("Every Bit Width")
            func everyBitWidth() throws {
                for shift in 0..<64 {
                    #expect(try JSON.string(from: JSON(Int64.max >> shift)) == (Int64.max >> shift).description)
                    #expect(try JSON.string(from: JSON(Int64.min >> shift)) == (Int64.min >> shift).description)
                    #expect(try JSON.string(from: JSON(UInt64.max >> shift)) == (UInt64.max >> shift).description)
                }
            }

            @Test("Integers In Containers")
            func containers() throws {
                let json: JSON = [0, -1, [JSON(Int64.min), JSON(UInt64.max)], ["a": 42]]
                #expect(try JSON.string(from: json) == #"[0,-1,[-9223372036854775808,18446744073709551615],{"a":42}]"#)
            }

            @Test("Integers Are Unaffected By Whole Number Truncation")
            func truncation() throws {
                let json: JSON = [0, 10, 100, -1000, JSON(UInt64.max)]
                #expect(try JSON.string(from: json, options: .truncateWholeFloatingPointValues) == "[0,10,100,-1000,18446744073709551615]")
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

            @Test(
                "Double Notation",
                arguments: [
                    (-0.0, "-0.0"),
                    (0.1, "0.1"),
                    (0.1 + 0.2, "0.30000000000000004"),
                    (100.0, "100.0"),
                    (0.0001, "0.0001"),
                    (0.00001, "1e-05"),
                    (1.5e-7, "1.5e-07"),
                    (1e15, "1000000000000000.0"),
                    (9_007_199_254_740_992.0, "9007199254740992.0"),
                    (1e16, "1e+16"),
                    (1.5e300, "1.5e+300"),
                    (.pi, "3.141592653589793"),
                    (.greatestFiniteMagnitude, "1.7976931348623157e+308"),
                    (.leastNormalMagnitude, "2.2250738585072014e-308"),
                    (.leastNonzeroMagnitude, "5e-324")
                ] as [(Double, String)]
            )
            func notation(
                double: Double,
                expected: String
            ) throws {
                let negated = expected.hasPrefix("-") ? String(expected.dropFirst()) : "-" + expected
                #expect(try JSON.string(from: JSON(double)) == expected)
                #expect(try JSON.string(from: JSON(-double)) == negated)
                #expect(try JSON(jsonString: expected) == JSON(double))
            }

            @Test("Doubles In Containers")
            func containers() throws {
                let json: JSON = [1.0, -2.5, [1e-7], ["a": 1e20]]
                #expect(try JSON.string(from: json) == #"[1.0,-2.5,[1e-07],{"a":1e+20}]"#)
            }

            @Test("Doubles Match Their Description")
            func matchesDescription() throws {
                var generator = SystemRandomNumberGenerator()
                var doubles: [Double] = [
                    0.1 + 0.2,
                    -65.613616999999977,
                    123_456_789.123_456_79,
                    .greatestFiniteMagnitude,
                    -.greatestFiniteMagnitude,
                    -.leastNormalMagnitude,
                    .leastNonzeroMagnitude,
                    1e21,
                    -1e-7,
                    100,
                    -0.0
                ]
                for _ in 0..<2000 {
                    let double = Double(bitPattern: generator.next())
                    if double.isFinite {
                        doubles.append(double)
                    }
                    doubles.append(Double.random(in: -1000...1000, using: &generator))
                    doubles.append(Double(Int.random(in: -1_000_000...1_000_000, using: &generator)))
                }
                for double in doubles {
                    let description = double.description
                    let truncated = description.hasSuffix(".0") ? String(description.dropLast(2)) : description
                    #expect(try JSON.string(from: JSON(double)) == description, "\(double)")
                    #expect(try JSON.string(from: JSON(double), options: [.fragmentsAllowed, .truncateWholeFloatingPointValues]) == truncated, "\(double)")
                }
                let joined = doubles.map(\.description).joined(separator: ",")
                #expect(try JSON.string(from: .array(doubles.map { double in JSON(double) })) == "[\(joined)]")
            }

            @Test("Longest Doubles")
            func longest() throws {
                let doubles: [Double] = [-.greatestFiniteMagnitude, -.leastNormalMagnitude]
                #expect(doubles.map(\.description.utf8.count) == [24, 24])
                #expect(try JSON.string(from: .array(doubles.map { double in JSON(double) })) == "[-1.7976931348623157e+308,-2.2250738585072014e-308]")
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
                        [.fragmentsAllowed, .nullifyNonConformingFloatingPointValues]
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
                        ("123456789012345678901234567890.000", "123456789012345678901234567890")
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

                @Test(
                    "Typed Doubles",
                    arguments: [
                        (-0.0, "-0"),
                        (10.0, "10"),
                        (100.0, "100"),
                        (1_000_000.0, "1000000"),
                        (1e15, "1000000000000000"),
                        (9_007_199_254_740_992.0, "9007199254740992"),
                        (1e16, "1e+16"),
                        (1e100, "1e+100"),
                        (0.5, "0.5"),
                        (1.5, "1.5"),
                        (10.01, "10.01"),
                        (100.25, "100.25"),
                        (0.00001, "1e-05"),
                        (.greatestFiniteMagnitude, "1.7976931348623157e+308"),
                        (.leastNonzeroMagnitude, "5e-324")
                    ] as [(Double, String)]
                )
                func typed(
                    double: Double,
                    expected: String
                ) throws {
                    #expect(try JSON.string(from: JSON(double), options: [.fragmentsAllowed, .truncateWholeFloatingPointValues]) == expected)
                    #expect(try JSON(jsonString: expected) == JSON(double))
                }

                @Test("Whole Powers Of Ten")
                func wholePowersOfTen() throws {
                    let options: JSON.SerializationOptions = [.fragmentsAllowed, .truncateWholeFloatingPointValues]
                    for exponent in 0...15 {
                        let double = try #require(Double("1e\(exponent)"))
                        let zeros = String(repeating: "0", count: exponent)
                        #expect(try JSON.string(from: JSON(double), options: options) == "1" + zeros)
                        #expect(try JSON.string(from: JSON(-double), options: options) == "-1" + zeros)
                    }
                    for exponent in 16...30 {
                        let double = try #require(Double("1e\(exponent)"))
                        #expect(try JSON.string(from: JSON(double), options: options) == "1e+\(exponent)")
                    }
                }

                @Test("Containers")
                func containers() throws {
                    let json: JSON = [1.0, 2.5, [3.0], ["a": 4.0, "b": 0.5]]
                    #expect(try JSON.string(from: json, options: [.sortedKeys, .truncateWholeFloatingPointValues]) == #"[1,2.5,[3],{"a":4,"b":0.5}]"#)
                    #expect(try JSON.string(from: json, options: .sortedKeys) == #"[1.0,2.5,[3.0],{"a":4.0,"b":0.5}]"#)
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

        @Test("Single Element Array")
        func singleElement() throws {
            #expect(try JSON.string(from: [1]) == "[1]")
            #expect(try JSON.string(from: [nil]) == "[null]")
            #expect(try JSON.string(from: [[]]) == "[[]]")
        }

        @Test("Mixed Element Array")
        func mixedElements() throws {
            let json: JSON = [1, -2.5, "three", true, false, nil, [], [:]]
            #expect(try JSON.string(from: json) == #"[1,-2.5,"three",true,false,null,[],{}]"#)
        }

        @Test("Nested Arrays")
        func nested() throws {
            let json: JSON = [[], [[]], [1, [2, [3, [4]]]], [[5], [6]]]
            #expect(try JSON.string(from: json) == "[[],[[]],[1,[2,[3,[4]]]],[[5],[6]]]")
        }

        @Test("Element Order Is Preserved")
        func elementOrder() throws {
            let json = JSON.array((0..<1000).map { index in JSON(index) })
            let expected = "[" + (0..<1000).map { index in "\(index)" }.joined(separator: ",") + "]"
            #expect(try JSON.string(from: json) == expected)
        }

        @Test("Pretty Printed Array Serialization")
        func prettyPrinted() throws {
            let json: JSON = [1, [2, 3], [], [:], [["a": 1]]]
            let expected = #"""
            [
              1,
              [
                2,
                3
              ],
              [],
              {},
              [
                {
                  "a" : 1
                }
              ]
            ]
            """#
            #expect(try JSON.string(from: json, options: .prettyPrinted) == expected)
            #expect(try JSON.string(from: [], options: .prettyPrinted) == "[]")
        }

        @Test("Array Serialization Without Null Values")
        func omitNullValues() throws {
            #expect(try JSON.string(from: [nil, 1, nil, 2, nil], options: .omitNullValues) == "[1,2]")
            #expect(try JSON.string(from: [nil, nil], options: .omitNullValues) == "[]")
            #expect(try JSON.string(from: [[nil], [nil, 1]], options: .omitNullValues) == "[[],[1]]")
            #expect(try JSON.string(from: [nil, 1, nil, 2, nil], options: [.omitNullValues, .prettyPrinted]) == "[\n  1,\n  2\n]")
            #expect(try JSON.string(from: [nil, nil], options: [.omitNullValues, .prettyPrinted]) == "[]")
        }

        @Test("Array Serialization Without Null Keys Keeps Null Elements")
        func omitNullKeys() throws {
            #expect(try JSON.string(from: [nil, 1, nil], options: .omitNullKeys) == "[null,1,null]")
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

        @Test("Object Serialization Without Null Keys Or Values")
        func omitNullKeysAndValues() throws {
            let json: JSON = ["a": nil, "b": [nil, 1], "c": ["d": nil]]
            #expect(try JSON.string(from: json, options: [.sortedKeys, .omitNullKeys, .omitNullValues]) == #"{"b":[1],"c":{}}"#)
        }

        @Test("Pretty Printed Object Serialization Without Null Keys")
        func prettyPrintedOmitNullKeys() throws {
            let json: JSON = ["a": 1, "b": nil, "c": ["d": nil, "e": 2], "f": nil]
            let expected = #"""
            {
              "a" : 1,
              "c" : {
                "e" : 2
              }
            }
            """#
            #expect(try JSON.string(from: json, options: [.sortedKeys, .prettyPrinted, .omitNullKeys]) == expected)
            #expect(try JSON.string(from: json, options: [.sortedKeys, .prettyPrinted, .omitNullValues]) == expected)
        }

        @Test("Pretty Printed Object Serialization With Every Member Omitted")
        func prettyPrintedEveryMemberOmitted() throws {
            let json: JSON = ["a": nil, "b": ["c": nil], "d": [["e": nil, "f": nil]]]
            let expected = #"""
            {
              "b" : {},
              "d" : [
                {}
              ]
            }
            """#
            #expect(try JSON.string(from: json, options: [.sortedKeys, .prettyPrinted, .omitNullKeys]) == expected)
            #expect(try JSON.string(from: json, options: [.sortedKeys, .prettyPrinted, .omitNullValues]) == expected)
            #expect(try JSON.string(from: ["a": nil, "b": nil], options: [.prettyPrinted, .omitNullKeys]) == "{}")
            #expect(try JSON.string(from: ["a": nil, "b": nil], options: [.prettyPrinted, .omitNullValues]) == "{}")
            #expect(try JSON.string(from: ["a": nil, "b": nil], options: [.omitNullKeys, .omitNullValues]) == "{}")
        }

        @Test("Pretty Printed Empty Containers")
        func prettyPrintedEmptyContainers() throws {
            let json: JSON = ["a": [], "b": [:]]
            let expected = #"""
            {
              "a" : [],
              "b" : {}
            }
            """#
            #expect(try JSON.string(from: json, options: [.sortedKeys, .prettyPrinted]) == expected)
            #expect(try JSON.string(from: [:], options: .prettyPrinted) == "{}")
        }

        @Test("Unsorted Members Are Each Written Once", arguments: [2, 3, 8, 64, 257])
        func unsortedMembers(
            count: Int
        ) throws {
            var object = JSON.Object()
            for index in 0..<count {
                object["key\(index)"] = JSON(index)
            }
            let json = JSON.object(object)
            let compact = try JSON.string(from: json)
            #expect(compact.hasPrefix(#"{"key"#))
            #expect(compact.hasSuffix("}"))
            #expect(compact.filter { character in character == "," }.count == count - 1)
            #expect(try JSON(jsonString: compact) == json)
            let pretty = try JSON.string(from: json, options: .prettyPrinted)
            #expect(pretty.split(separator: "\n").count == count + 2)
            #expect(try JSON(jsonString: pretty) == json)
        }

        @Test("Sorted Keys Order")
        func sortedKeysOrder() throws {
            let json: JSON = ["b": 1, "a": 2, "B": 3, "é": 4, "10": 5, "9": 6, "": 7, "aa": 8]
            #expect(try JSON.string(from: json, options: .sortedKeys) == #"{"":7,"10":5,"9":6,"B":3,"a":2,"aa":8,"b":1,"é":4}"#)
        }

        @Test("Sorted Keys In Nested Objects")
        func sortedKeysNested() throws {
            let json: JSON = ["b": ["d": 1, "c": 2], "a": [["f": 1, "e": 2]]]
            #expect(try JSON.string(from: json, options: .sortedKeys) == #"{"a":[{"e":2,"f":1}],"b":{"c":2,"d":1}}"#)
        }

        @Test("Keys Are Escaped Like Strings")
        func escapedKeys() throws {
            #expect(try JSON.string(from: ["a\"b\\c\nd": 1]) == #"{"a\"b\\c\nd":1}"#)
            #expect(try JSON.string(from: ["é/😀": 1], options: []) == #"{"é/😀":1}"#)
            #expect(try JSON.string(from: ["é/😀": 1], options: [.escapeNonASCII, .escapeForwardSlash]) == #"{"\u00E9\/\uD83D\uDE00":1}"#)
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

        @Test("Empty String Serialization")
        func empty() throws {
            #expect(try JSON.string(from: "") == #""""#)
        }

        @Test("Long String Serialization")
        func long() throws {
            let string = String(repeating: "The quick brown fox jumps over the lazy dog. ", count: 100)
            #expect(try JSON.string(from: JSON(string)) == "\"\(string)\"")
        }

        @Test(
            "Control Character Serialization",
            arguments: [
                (0x00, #"\u0000"#),
                (0x01, #"\u0001"#),
                (0x02, #"\u0002"#),
                (0x03, #"\u0003"#),
                (0x04, #"\u0004"#),
                (0x05, #"\u0005"#),
                (0x06, #"\u0006"#),
                (0x07, #"\u0007"#),
                (0x08, #"\b"#),
                (0x09, #"\t"#),
                (0x0A, #"\n"#),
                (0x0B, #"\u000B"#),
                (0x0C, #"\f"#),
                (0x0D, #"\r"#),
                (0x0E, #"\u000E"#),
                (0x0F, #"\u000F"#),
                (0x10, #"\u0010"#),
                (0x11, #"\u0011"#),
                (0x12, #"\u0012"#),
                (0x13, #"\u0013"#),
                (0x14, #"\u0014"#),
                (0x15, #"\u0015"#),
                (0x16, #"\u0016"#),
                (0x17, #"\u0017"#),
                (0x18, #"\u0018"#),
                (0x19, #"\u0019"#),
                (0x1A, #"\u001A"#),
                (0x1B, #"\u001B"#),
                (0x1C, #"\u001C"#),
                (0x1D, #"\u001D"#),
                (0x1E, #"\u001E"#),
                (0x1F, #"\u001F"#)
            ] as [(UInt8, String)]
        )
        func controlCharacters(
            byte: UInt8,
            expected: String
        ) throws {
            let string = String(Unicode.Scalar(byte))
            #expect(try JSON.string(from: JSON(string)) == "\"\(expected)\"")
            #expect(try JSON.string(from: JSON(string + string)) == "\"\(expected)\(expected)\"")
            #expect(try JSON.string(from: JSON("a\(string)b")) == "\"a\(expected)b\"")
            #expect(try JSON(jsonString: "\"a\(expected)b\"") == JSON("a\(string)b"))
        }

        @Test("Printable ASCII Serialization")
        func printableASCII() throws {
            let string = String(decoding: Array(UInt8(0x20)...0x7F), as: UTF8.self)
            let escaped = string
                .replacingOccurrences(of: "\\", with: "\\\\")
                .replacingOccurrences(of: "\"", with: "\\\"")
            #expect(try JSON.string(from: JSON(string)) == "\"\(escaped)\"")
            let escapedSlash = escaped.replacingOccurrences(of: "/", with: "\\/")
            #expect(try JSON.string(from: JSON(string), options: [.fragmentsAllowed, .escapeForwardSlash]) == "\"\(escapedSlash)\"")
        }

        @Test(
            "Escapes Within Longer Strings",
            arguments: [
                ("\"abc", #""\"abc""#),
                ("abc\"", #""abc\"""#),
                ("ab\"cd", #""ab\"cd""#),
                ("\"\"", #""\"\"""#),
                ("\\\"\\", #""\\\"\\""#),
                ("a\nb\tc\rd", #""a\nb\tc\rd""#),
                ("line one\r\nline two", #""line one\r\nline two""#),
                ("\u{1}\u{2}text\u{1F}", #""\u0001\u0002text\u001F""#),
                ("a/b", #""a/b""#),
                ("C:\\path\\file", #""C:\\path\\file""#)
            ]
        )
        func escapesWithinStrings(
            string: String,
            expected: String
        ) throws {
            #expect(try JSON.string(from: JSON(string)) == expected)
            #expect(try JSON(jsonString: expected) == JSON(string))
        }

        @Test("Escaped Slashes Within Longer Strings")
        func escapedSlashes() throws {
            let json: JSON = "https://example.com/a/b"
            #expect(try JSON.string(from: json, options: [.fragmentsAllowed, .escapeForwardSlash]) == #""https:\/\/example.com\/a\/b""#)
            #expect(try JSON.string(from: json, options: .fragmentsAllowed) == #""https://example.com/a/b""#)
        }

        @Test(
            "Unescaped Non-ASCII Serialization",
            arguments: [
                "é",
                "ß→€",
                "世界",
                "😀",
                "👨\u{200D}👩\u{200D}👧",
                "e\u{301}",
                "\u{7F}\u{80}\u{7FF}\u{800}\u{FFFF}\u{10000}\u{10FFFF}",
                "plain é / 世界 \"quoted\" 😀 text"
            ]
        )
        func unescapedNonASCII(
            string: String
        ) throws {
            let escaped = string.replacingOccurrences(of: "\"", with: "\\\"")
            #expect(try JSON.data(from: JSON(string), options: .fragmentsAllowed) == Data("\"\(escaped)\"".utf8))
        }

        @Test(
            "Escaped Non-ASCII Scalars",
            arguments: [
                ("\u{80}", #""\u0080""#),
                ("\u{7FF}", #""\u07FF""#),
                ("\u{800}", #""\u0800""#),
                ("€", #""\u20AC""#),
                ("世", #""\u4E16""#),
                ("\u{D7FF}", #""\uD7FF""#),
                ("\u{E000}", #""\uE000""#),
                ("\u{FFFF}", #""\uFFFF""#),
                ("\u{10000}", #""\uD800\uDC00""#),
                ("\u{10FFFF}", #""\uDBFF\uDFFF""#),
                ("e\u{301}", #""e\u0301""#),
                ("\u{7F}", "\"\u{7F}\""),
                ("aéb€c😀d", #""a\u00E9b\u20ACc\uD83D\uDE00d""#),
                ("é/\"\\\n", #""\u00E9/\"\\\n""#)
            ]
        )
        func escapedNonASCIIScalars(
            string: String,
            expected: String
        ) throws {
            let serialized = try JSON.string(from: JSON(string), options: [.fragmentsAllowed, .escapeNonASCII])
            #expect(serialized == expected)
            #expect(serialized.utf8.allSatisfy { byte in byte < 0x80 })
            #expect(try JSON(jsonString: serialized) == JSON(string))
        }

        @Test(
            "Escaped Supplementary Plane Scalars",
            arguments: [
                ("é", #""é""#),
                ("€", #""€""#),
                ("\u{FFFF}", "\"\u{FFFF}\""),
                ("\u{10000}", #""\uD800\uDC00""#),
                ("\u{10FFFF}", #""\uDBFF\uDFFF""#),
                ("😀😀", #""\uD83D\uDE00\uD83D\uDE00""#),
                ("é😀€", #""é\uD83D\uDE00€""#),
                ("a😀/\"", #""a\uD83D\uDE00/\"""#),
                ("👨\u{200D}👩", "\"\\uD83D\\uDC68\u{200D}\\uD83D\\uDC69\"")
            ]
        )
        func escapedSupplementaryScalars(
            string: String,
            expected: String
        ) throws {
            let serialized = try JSON.data(from: JSON(string), options: [.fragmentsAllowed, .escapeSpecialCharacters])
            #expect(serialized == Data(expected.utf8))
            #expect(try JSON.value(for: serialized) == JSON(string))
        }

        @Test("Default Options Escape Only Supplementary Plane Scalars")
        func defaultOptions() throws {
            let json: JSON = "é€😀/"
            #expect(try json.stringify() == #""é€\uD83D\uDE00/""#)
            #expect(try JSON.string(from: json) == #""é€\uD83D\uDE00/""#)
        }

        @Test("Every Escaping Option Combined")
        func everyEscapingOption() throws {
            let json: JSON = "é/\"\\\n\u{1}😀"
            let options: JSON.SerializationOptions = [.fragmentsAllowed, .escapeNonASCII, .escapeSpecialCharacters, .escapeForwardSlash]
            #expect(try JSON.string(from: json, options: options) == #""\u00E9\/\"\\\n\u0001\uD83D\uDE00""#)
        }

        @Test(
            "Strings Round Trip",
            arguments: [
                [.fragmentsAllowed],
                .default,
                [.fragmentsAllowed, .escapeForwardSlash],
                [.fragmentsAllowed, .escapeNonASCII],
                [.fragmentsAllowed, .escapeSpecialCharacters, .escapeForwardSlash],
                [.fragmentsAllowed, .escapeNonASCII, .escapeSpecialCharacters, .escapeForwardSlash, .prettyPrinted]
            ] as [JSON.SerializationOptions]
        )
        func roundTrip(
            options: JSON.SerializationOptions
        ) throws {
            let samples = [
                "",
                String(decoding: Array(UInt8(0x00)...0x7F), as: UTF8.self),
                String(String.UnicodeScalarView((UInt32(0x80)...0x24F).compactMap { value in Unicode.Scalar(value) })),
                "\u{7FF}\u{800}\u{D7FF}\u{E000}\u{FFFF}\u{10000}\u{10FFFF}",
                "e\u{301}",
                String(repeating: "abc/\"\\é\n😀", count: 200)
            ]
            for sample in samples {
                let serialized = try JSON.string(from: JSON(sample), options: options)
                let reparsed = try JSON(jsonString: serialized).stringValue
                #expect(Array(reparsed.utf8) == Array(sample.utf8))
            }
        }

        static let escapingOptions: [JSON.SerializationOptions] = [
            [.fragmentsAllowed],
            .default,
            [.fragmentsAllowed, .escapeForwardSlash],
            [.fragmentsAllowed, .escapeNonASCII],
            [.fragmentsAllowed, .escapeSpecialCharacters, .escapeForwardSlash],
            [.fragmentsAllowed, .escapeNonASCII, .escapeSpecialCharacters, .escapeForwardSlash]
        ]

        static func reference(
            _ string: String,
            options: JSON.SerializationOptions
        ) -> String {
            func escape(
                _ value: UInt32
            ) -> String {
                let digits = String(value, radix: 16, uppercase: true)
                return "\\u" + String(repeating: "0", count: 4 - digits.count) + digits
            }
            var result = "\""
            for scalar in string.unicodeScalars {
                switch scalar.value {
                case 0x22:
                    result += "\\\""
                case 0x5C:
                    result += "\\\\"
                case 0x2F where options.contains(.escapeForwardSlash):
                    result += "\\/"
                case 0x08:
                    result += "\\b"
                case 0x0C:
                    result += "\\f"
                case 0x0A:
                    result += "\\n"
                case 0x0D:
                    result += "\\r"
                case 0x09:
                    result += "\\t"
                case 0x00...0x1F:
                    result += escape(scalar.value)
                case 0x10000... where options.contains(.escapeNonASCII) || options.contains(.escapeSpecialCharacters):
                    let codepoint = scalar.value - 0x10000
                    result += escape(0xD800 + (codepoint >> 10)) + escape(0xDC00 + (codepoint & 0x3FF))
                case 0x80... where options.contains(.escapeNonASCII):
                    result += escape(scalar.value)
                default:
                    result.unicodeScalars.append(scalar)
                }
            }
            return result + "\""
        }

        @Test("Escapes At Every Offset", arguments: escapingOptions)
        func escapesAtEveryOffset(
            options: JSON.SerializationOptions
        ) throws {
            let specials = [
                "\"",
                "\\",
                "/",
                "\n",
                "\u{0}",
                "\u{1F}",
                " ",
                "!",
                "#",
                "[",
                "]",
                ".",
                "0",
                "~",
                "\u{7F}",
                "\u{80}",
                "é",
                "\u{7FF}",
                "\u{800}",
                "世",
                "\u{FFFF}",
                "\u{10000}",
                "😀",
                "\u{10FFFF}"
            ]
            for length in [1, 15, 16, 17, 31, 32, 33, 48, 50] {
                for special in specials {
                    for offset in 0..<length {
                        let string = String(repeating: "a", count: offset) + special + String(repeating: "b", count: length - offset - 1)
                        let expected = StringTests.reference(string, options: options)
                        #expect(try JSON.string(from: JSON(string), options: options) == expected, "\(special.unicodeScalars.map(\.value)) at \(offset) of \(length)")
                    }
                }
            }
        }

        @Test("Escapes Spread Through Longer Strings", arguments: escapingOptions)
        func escapesSpreadThroughStrings(
            options: JSON.SerializationOptions
        ) throws {
            let specials: [Character] = ["\"", "\\", "/", "\n", "\u{1}", "é", "世", "😀"]
            for stride in 1...40 {
                var string = ""
                for index in 0..<200 {
                    string.append(index % stride == 0 ? specials[(index / stride) % specials.count] : "a")
                }
                let expected = StringTests.reference(string, options: options)
                let serialized = try JSON.string(from: JSON(string), options: options)
                #expect(serialized == expected, "every \(stride)")
                #expect(try Array(JSON(jsonString: serialized).stringValue.utf8) == Array(string.utf8), "every \(stride)")
                #expect(try JSON.string(from: .object([string: .string(string)]), options: options) == "{\(expected):\(expected)}", "every \(stride)")
                #expect(try JSON.string(from: .array([.string(string), .string(string)]), options: options) == "[\(expected),\(expected)]", "every \(stride)")
            }
        }

        @Test("Strings Without Escapes At Every Length", arguments: escapingOptions)
        func stringsWithoutEscapes(
            options: JSON.SerializationOptions
        ) throws {
            for length in 0...100 {
                let string = String(repeating: "The quick brown fox jumps over the lazy dog. ", count: 3).prefix(length)
                #expect(try JSON.string(from: JSON(String(string)), options: options) == "\"\(string)\"", "\(length)")
            }
        }

        #if canImport(ObjectiveC)
            @Test("Bridged String Serialization")
            func bridged() throws {
                let string = NSString(characters: [0x68, 0xE9, 0x4E16, 0xD83D, 0xDE00, 0x2F, 0x22], length: 7) as String
                #expect(try JSON.string(from: JSON(string), options: .fragmentsAllowed) == #""hé世😀/\"""#)
                #expect(try JSON.string(from: JSON(string), options: [.fragmentsAllowed, .escapeNonASCII, .escapeForwardSlash]) == #""h\u00E9\u4E16\uD83D\uDE00\/\"""#)
            }

            @Test("Bridged String With Unpaired Surrogate Serialization")
            func bridgedUnpairedSurrogate() throws {
                let string = NSString(characters: [0x61, 0xD800, 0x62], length: 3) as String
                #expect(try JSON.string(from: JSON(string), options: .fragmentsAllowed) == "\"a\u{FFFD}b\"")
                #expect(try JSON.string(from: JSON(string), options: [.fragmentsAllowed, .escapeNonASCII]) == #""a\uFFFDb""#)
            }
        #endif

    }

}
