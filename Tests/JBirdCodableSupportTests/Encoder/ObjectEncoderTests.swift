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
        let unsorted = try JSON.Encoder().encode(value)
        #expect(try JSON(unsorted) == JSON(foundation))
        #expect(unsorted.sorted() == foundation.sorted())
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
        let unsorted = try JSON.Encoder().encode(value)
        #expect(try JSON(unsorted) == JSON(foundation))
        #expect(unsorted.sorted() == foundation.sorted())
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
        let unsorted = try JSON.Encoder().encode(value)
        #expect(try JSON(unsorted) == JSON(foundation))
        #expect(unsorted.sorted() == foundation.sorted())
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
        let unsorted = try JSON.Encoder().encode(value)
        #expect(try JSON(unsorted) == JSON(foundation))
        #expect(unsorted.sorted() == foundation.sorted())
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
        let unsorted = try JSON.Encoder().encode(value)
        #expect(try JSON(unsorted) == JSON(foundation))
        #expect(unsorted.sorted() == foundation.sorted())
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
        let unsorted = try JSON.Encoder().encode(value)
        #expect(try JSON(unsorted) == JSON(foundation))
        #expect(unsorted.sorted() == foundation.sorted())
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
            let unsorted = try JSON.Encoder().encode(value)
            #expect(try JSON(unsorted) == JSON(foundation))
            #expect(unsorted.sorted() == foundation.sorted())
        }
    }

    @Test("Flattened keyed payload round-trips")
    func keyedFlattenRoundTrips() throws {
        let value = TaggedGeometry.coordinate(Coordinate(x: 3, y: 4))
        let data = try JSON.Encoder().encode(value)
        let decoded = try JSON.Decoder().decode(TaggedGeometry.self, from: data)
        #expect(decoded == value)
    }

    @Test("Keyed Scalars Around Nested Containers", arguments: [false, true])
    func encodeKeyedScalarsAroundNestedContainers(nestsFirst: Bool) throws {
        struct Mixed: Encodable {
            enum CodingKeys: String, CodingKey {
                case null, bool, string, double, float, int, int8, int16, int32, int64, uint, uint8, uint16, uint32, uint64, array, object, nested, list, parent
            }

            let nestsFirst: Bool

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                if nestsFirst {
                    try nest(&container)
                }
                try container.encodeNil(forKey: .null)
                try container.encode(true, forKey: .bool)
                try container.encode("foo", forKey: .string)
                try container.encode(1.5, forKey: .double)
                try container.encode(Float(2.5), forKey: .float)
                try container.encode(Int(-1), forKey: .int)
                try container.encode(Int8(-2), forKey: .int8)
                try container.encode(Int16(-3), forKey: .int16)
                try container.encode(Int32(-4), forKey: .int32)
                try container.encode(Int64(-5), forKey: .int64)
                try container.encode(UInt(1), forKey: .uint)
                try container.encode(UInt8(2), forKey: .uint8)
                try container.encode(UInt16(3), forKey: .uint16)
                try container.encode(UInt32(4), forKey: .uint32)
                try container.encode(UInt64(5), forKey: .uint64)
                try container.encode([1, 2, 3], forKey: .array)
                try container.encode(KeyedValue(value: "bar"), forKey: .object)
                if !nestsFirst {
                    try nest(&container)
                }
            }

            func nest(_ container: inout KeyedEncodingContainer<CodingKeys>) throws {
                do {
                    var nested = container.nestedContainer(keyedBy: CodingKeys.self, forKey: .nested)
                    try nested.encode("baz", forKey: .string)
                }
                do {
                    var list = container.nestedUnkeyedContainer(forKey: .list)
                    try list.encode(1)
                    try list.encode("qux")
                }
                try "quux".encode(to: container.superEncoder(forKey: .parent))
                try [1.5].encode(to: container.superEncoder())
            }
        }
        try EncodeKeyedGenericValues.expectParity(Mixed(nestsFirst: nestsFirst))
        try EncodeKeyedGenericValues.expectParity([Mixed(nestsFirst: nestsFirst), Mixed(nestsFirst: !nestsFirst)])
        try EncodeKeyedGenericValues.expectParity(["foo": Mixed(nestsFirst: nestsFirst)])
    }

    @Test("Keyed Duplicate Keys Keep The Last Value", arguments: [false, true])
    func encodeKeyedDuplicateKeys(nests: Bool) throws {
        struct Repeated: Encodable {
            enum CodingKeys: String, CodingKey {
                case foo, bar, baz, qux
            }

            let nests: Bool

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encode(1, forKey: .foo)
                try container.encode("bar", forKey: .bar)
                try container.encode(2.5, forKey: .foo)
                if nests {
                    var nested = container.nestedUnkeyedContainer(forKey: .qux)
                    try nested.encode("qux")
                }
                try container.encode([1, 2], forKey: .bar)
                try container.encode(false, forKey: .baz)
                try container.encodeNil(forKey: .foo)
                try container.encode(KeyedValue(value: 3), forKey: .foo)
                try container.encode("baz", forKey: .baz)
            }
        }
        try EncodeKeyedGenericValues.expectParity(Repeated(nests: nests))
        try EncodeKeyedGenericValues.expectParity([Repeated(nests: nests), Repeated(nests: !nests)])
        let jbird = try JSON(JSON.Encoder().encode(Repeated(nests: false)))
        #expect(jbird == ["foo": ["value": 3], "bar": [1, 2], "baz": "baz"])
    }

    @Test("Keyed Keys Requiring Escapes")
    func encodeKeyedEscapedKeys() throws {
        struct Escaped: Encodable {
            enum CodingKeys: String, CodingKey {
                case accented = "é"
                case quoted = "a\"b"
                case slashed = "a/b"
                case empty = ""
                case plain
            }

            var accented = 1
            var quoted = "foo"
            var slashed = [1.5]
            var empty = true
            var plain: Int?
        }
        let value = ["": 1, "é": 2, "a\"b": 3, "a\\b": 4, "a/b": 5, "\n": 6, "🐦": 7, "\u{1}": 8, "plain": 9]
        try EncodeKeyedGenericValues.expectParity(value)
        try EncodeKeyedGenericValues.expectParity(KeyedValue(value: value))
        try EncodeKeyedGenericValues.expectParity([value, [:], value])
        try EncodeKeyedGenericValues.expectParity(Escaped())
        try EncodeKeyedGenericValues.expectParity([Escaped(), Escaped(plain: 2)])
    }

    @Test("Keyed Dictionaries")
    func encodeKeyedDictionaries() throws {
        let strings = Dictionary(uniqueKeysWithValues: (0..<40).map { ("key\($0)", "value\($0)") })
        try EncodeKeyedGenericValues.expectParity(strings)
        try EncodeKeyedGenericValues.expectParity(KeyedValue(value: strings))
        let integers = Dictionary(uniqueKeysWithValues: (0..<40).map { ($0, Double($0) / 4) })
        try EncodeKeyedGenericValues.expectParity(integers)
        try EncodeKeyedGenericValues.expectParity([integers, [:]])
        try EncodeKeyedGenericValues.expectParity(["foo": ["bar": ["baz": [1, 2, 3]]]])
        try EncodeKeyedGenericValues.expectParity([String: Int]())
        try EncodeKeyedGenericValues.expectParity(["foo": Int?.none, "bar": 1])
    }

    @Test("Keyed Wide Key Enum", arguments: [false, true])
    func encodeKeyedWideKeyEnum(isReversed: Bool) throws {
        struct Wide: Encodable {
            enum CodingKeys: String, CodingKey, CaseIterable {
                case wideKeyName00, wideKeyName01, wideKeyName02, wideKeyName03, wideKeyName04, wideKeyName05, wideKeyName06, wideKeyName07, wideKeyName08, wideKeyName09
                case wideKeyName10, wideKeyName11, wideKeyName12, wideKeyName13, wideKeyName14, wideKeyName15, wideKeyName16, wideKeyName17, wideKeyName18, wideKeyName19
                case wideKeyName20, wideKeyName21, wideKeyName22, wideKeyName23, wideKeyName24, wideKeyName25, wideKeyName26, wideKeyName27, wideKeyName28, wideKeyName29
                case wideKeyName30, wideKeyName31, wideKeyName32, wideKeyName33, wideKeyName34, wideKeyName35, wideKeyName36, wideKeyName37, wideKeyName38, wideKeyName39
                case wideKeyName40, wideKeyName41, wideKeyName42, wideKeyName43, wideKeyName44, wideKeyName45, wideKeyName46, wideKeyName47, wideKeyName48, wideKeyName49
                case wideKeyName50, wideKeyName51, wideKeyName52, wideKeyName53, wideKeyName54, wideKeyName55, wideKeyName56, wideKeyName57, wideKeyName58, wideKeyName59
                case wideKeyName60, wideKeyName61, wideKeyName62, wideKeyName63, wideKeyName64, wideKeyName65, wideKeyName66, wideKeyName67, wideKeyName68, wideKeyName69
            }

            let isReversed: Bool

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                let keys = isReversed ? CodingKeys.allCases.reversed() : CodingKeys.allCases
                for (offset, key) in keys.enumerated() {
                    try container.encode(offset, forKey: key)
                }
                try container.encode("early", forKey: .wideKeyName03)
                try container.encode("late", forKey: .wideKeyName68)
            }
        }
        try EncodeKeyedGenericValues.expectParity(Wide(isReversed: isReversed))
        try EncodeKeyedGenericValues.expectParity([Wide(isReversed: isReversed), Wide(isReversed: !isReversed)])
    }

    @Test("Keyed Failure Leaves No Partial Value")
    func encodeKeyedFailureLeavesNoPartialValue() throws {
        struct Failing: Encodable {
            enum CodingKeys: String, CodingKey {
                case partial, invalid
            }

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encode("partial", forKey: .partial)
                try container.encode([1.5, .nan], forKey: .invalid)
            }
        }
        struct Recovering: Encodable {
            enum CodingKeys: String, CodingKey {
                case before, failed, invalid, list, after
            }

            let retries: Bool

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encode(1, forKey: .before)
                try? container.encode(Failing(), forKey: .failed)
                try? container.encode(Double.nan, forKey: .invalid)
                try? container.encode([Failing()], forKey: .list)
                try container.encode(2, forKey: .after)
                if retries {
                    try container.encode("failed", forKey: .failed)
                    try container.encode(2.5, forKey: .invalid)
                    try container.encode(["list"], forKey: .list)
                }
            }
        }
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        for value in [[Recovering(retries: false)], [Recovering(retries: true)], [Recovering(retries: false), Recovering(retries: true)]] {
            let foundation = try foundationEncoder.encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(try JSON(jbird) == JSON(foundation))
            #expect(jbird.sorted() == foundation.sorted())
        }
        #expect(try JSON(JSON.Encoder().encode(Recovering(retries: false))) == ["before": 1, "after": 2])
    }

    @Test("Keyed Coding Path")
    func encodeKeyedCodingPath() throws {
        struct Probe: Encodable {
            enum CodingKeys: String, CodingKey {
                case container, encoder
            }

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encode(container.codingPath.map { $0.intValue.map(String.init) ?? $0.stringValue }, forKey: .container)
                try container.encode(encoder.codingPath.map { $0.intValue.map(String.init) ?? $0.stringValue }, forKey: .encoder)
            }
        }
        try EncodeKeyedGenericValues.expectParity(Probe())
        try EncodeKeyedGenericValues.expectParity(["foo": [Probe(), Probe()]])
        try EncodeKeyedGenericValues.expectParity([["foo": Probe()], ["bar": Probe()]])
    }

    @Test("Keyed Escaped Keys Survive Merging")
    func encodeKeyedEscapedKeysSurviveMerging() throws {
        struct Key: CodingKey {
            var stringValue: String

            var intValue: Int? {
                nil
            }

            init(_ stringValue: String) {
                self.stringValue = stringValue
            }

            init?(stringValue: String) {
                self.stringValue = stringValue
            }

            init?(intValue: Int) {
                nil
            }
        }
        struct Merged: Encodable {
            let names: [String]

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: Key.self)
                for (offset, name) in names.enumerated() {
                    try container.encode(offset, forKey: Key(name))
                }
                var nested = container.nestedUnkeyedContainer(forKey: Key("nested"))
                try nested.encode(names.count)
                try container.encode("replaced", forKey: Key(names[0]))
                try container.encode(["after"], forKey: Key(names[1]))
            }
        }
        let names = ["quote\"", "back\\slash", "sl/ash", "\u{8}", "\u{C}", "\n", "\r", "\t", "\u{1}", "\u{1F}", "\u{7F}", "plain", ""]
        let value = Merged(names: names)
        let foundationEncoder = JSONEncoder()
        foundationEncoder.outputFormatting = [.sortedKeys]
        let jbirdEncoder = JSON.Encoder()
        jbirdEncoder.outputFormatting = [.sortedKeys]
        let foundation = try foundationEncoder.encode(value)
        let sorted = try jbirdEncoder.encode(value)
        let unsorted = try JSON.Encoder().encode(value)
        #expect(try JSON(sorted) == JSON(foundation))
        #expect(try JSON(unsorted) == JSON(foundation))
        #expect(unsorted.sorted() == sorted.sorted())
    }

    @Test("Keyed Keys Sharing A Name")
    func encodeKeyedKeysSharingAName() throws {
        struct Shared: Encodable {
            enum CodingKeys: CodingKey {
                case first, second, third

                var stringValue: String {
                    self == .third ? "third" : "shared"
                }

                var intValue: Int? {
                    nil
                }

                init?(stringValue: String) {
                    nil
                }

                init?(intValue: Int) {
                    nil
                }
            }

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                try container.encode(1, forKey: .first)
                try container.encode("third", forKey: .third)
                try container.encode([2], forKey: .second)
            }
        }
        try EncodeKeyedGenericValues.expectParity(Shared())
        try EncodeKeyedGenericValues.expectParity([Shared(), Shared()])
        #expect(try JSON(JSON.Encoder().encode(Shared())) == ["shared": [2], "third": "third"])
    }

    @Test("Keyed Nested Objects With Many Keys")
    func encodeKeyedNestedObjectsWithManyKeys() throws {
        struct Level: Encodable {
            struct Key: CodingKey {
                var stringValue: String

                var intValue: Int? {
                    nil
                }

                init(_ stringValue: String) {
                    self.stringValue = stringValue
                }

                init?(stringValue: String) {
                    self.stringValue = stringValue
                }

                init?(intValue: Int) {
                    nil
                }
            }

            let depth: Int
            let repeats: Bool

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: Key.self)
                for index in 0..<20 {
                    try container.encode("value \"\(index)\" {[,]}", forKey: Key("key\(index)"))
                }
                if depth > 0 {
                    try container.encode(Level(depth: depth - 1, repeats: repeats), forKey: Key("nested"))
                }
                if repeats {
                    try container.encode(depth, forKey: Key("key0"))
                }
            }
        }
        try EncodeKeyedGenericValues.expectParity(Level(depth: 6, repeats: false))
        try EncodeKeyedGenericValues.expectParity(Level(depth: 6, repeats: true))
        try EncodeKeyedGenericValues.expectParity([Level(depth: 2, repeats: true), Level(depth: 2, repeats: false)])
    }

    @Test("Keyed Container Used While A Nested Value Encodes", arguments: 0..<3)
    func encodeKeyedContainerUsedDuringNestedValue(mode: Int) throws {
        enum CodingKeys: String, CodingKey {
            case first, child, sibling, list, last
        }
        final class Box {
            var container: KeyedEncodingContainer<CodingKeys>?
        }
        struct Child: Encodable {
            let box: Box
            let mode: Int

            func encode(to encoder: any Encoder) throws {
                var own = encoder.singleValueContainer()
                try own.encode("child")
                switch mode {
                case 0:
                    try box.container?.encode("sibling", forKey: .sibling)
                case 1:
                    var nested = box.container?.nestedUnkeyedContainer(forKey: .list)
                    try nested?.encode(1)
                default:
                    try box.container?.encode("replaced", forKey: .child)
                }
            }
        }
        struct Parent: Encodable {
            let mode: Int

            func encode(to encoder: any Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                let box = Box()
                box.container = container
                try container.encode(1, forKey: .first)
                try container.encode(Child(box: box, mode: mode), forKey: .child)
                try container.encode(2, forKey: .last)
            }
        }
        try EncodeKeyedGenericValues.expectParity(Parent(mode: mode))
        try EncodeKeyedGenericValues.expectParity([Parent(mode: mode), Parent(mode: mode)])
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
            let unsorted = try JSON.Encoder().encode(value)
            #expect(try JSON(unsorted) == JSON(foundation), sourceLocation: sourceLocation)
            #expect(unsorted.sorted() == foundation.sorted(), sourceLocation: sourceLocation)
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
