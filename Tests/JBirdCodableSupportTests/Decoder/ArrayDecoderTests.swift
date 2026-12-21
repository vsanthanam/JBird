// JBird
// ArrayDecoderTests.swift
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

@Suite("Array Decoder Tests")
struct ArrayDecoderTests {

    struct SomeCodable: Codable, Equatable {
        let foo: String
    }

    static let someCodableData = try! JSONEncoder().encode(Values([SomeCodable(foo: "foo"), SomeCodable(foo: "bar"), SomeCodable(foo: "baz")]))

    @Test("Decode Strings")
    func decodeStrings() throws {
        let value: Strings = ["foo", "bar"]
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(Strings.self, from: data)
        let jbird = try JSON.Decoder().decode(Strings.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                Strings.self,
                from: ArrayDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Bools")
    func decodeBools() throws {
        let value: Bools = [true, false]
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(Bools.self, from: data)
        let jbird = try JSON.Decoder().decode(Bools.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                Bools.self,
                from: ArrayDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Floats")
    func decodeFloats() throws {
        let value: Floats = [1.5, -2.25]
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(Floats.self, from: data)
        let jbird = try JSON.Decoder().decode(Floats.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                Floats.self,
                from: ArrayDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Doubles")
    func decodeDoubles() throws {
        let values: Doubles = [3.14159, -0.1234]
        let data = try JSONEncoder().encode(values)
        let foundation = try JSONDecoder().decode(Doubles.self, from: data)
        let jbird = try JSON.Decoder().decode(Doubles.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                Doubles.self,
                from: ArrayDecoderTests.someCodableData
            )
        }
    }

    @Suite("Decode Signed Integer Arrays")
    struct SignedIntegers {

        @Test("Decode Ints")
        func decodeInts() throws {
            let value: Ints = [24, -12]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Ints.self, from: data)
            let jbird = try JSON.Decoder().decode(Ints.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Ints.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode Int8s")
        func decodeInt8s() throws {
            let value: Int8s = [-1, 1]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Int8s.self, from: data)
            let jbird = try JSON.Decoder().decode(Int8s.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int8s.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode Int16s")
        func decodeInt16s() throws {
            let value: Int16s = [-3, 7]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Int16s.self, from: data)
            let jbird = try JSON.Decoder().decode(Int16s.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int16s.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode Int32s")
        func decodeInt32s() throws {
            let value: Int32s = [-1000, 1000]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Int32s.self, from: data)
            let jbird = try JSON.Decoder().decode(Int32s.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int32s.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode Int64s")
        func decodeInt64s() throws {
            let value: Int64s = [-9000, 9000]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Int64s.self, from: data)
            let jbird = try JSON.Decoder().decode(Int64s.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int64s.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode Int128s")
        @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
        func decodeInt128s() throws {
            let value: Int128s = [.min, -9000, .max]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Int128s.self, from: data)
            let jbird = try JSON.Decoder().decode(Int128s.self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == value)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    Int128s.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
            do {
                _ = try JSON.Decoder().decode(Int128s.self, from: Data("[0,170141183460469231731687303715884105728]".utf8))
                Issue.record("170141183460469231731687303715884105728 decoded as Int128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <170141183460469231731687303715884105728> does not fit in Int128.")
                #expect(context.codingPath.map(\.intValue) == [1])
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(Int128s.self, from: Data("[0,170141183460469231731687303715884105728]".utf8))
            }
            do {
                _ = try JSON.Decoder().decode(Int128s.self, from: Data("[0,-170141183460469231731687303715884105729]".utf8))
                Issue.record("-170141183460469231731687303715884105729 decoded as Int128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <-170141183460469231731687303715884105729> does not fit in Int128.")
                #expect(context.codingPath.map(\.intValue) == [1])
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(Int128s.self, from: Data("[0,-170141183460469231731687303715884105729]".utf8))
            }
        }

    }

    @Suite("Decode Unsigned Integer Arrays")
    struct UnsignedIntegers {

        @Test("Decode UInts")
        func decodeUInts() throws {
            let value: UInts = [0, 42]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInts.self, from: data)
            let jbird = try JSON.Decoder().decode(UInts.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInts.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode UInt8s")
        func decodeUInt8s() throws {
            let value: UInt8s = [0, 200]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInt8s.self, from: data)
            let jbird = try JSON.Decoder().decode(UInt8s.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt8s.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode UInt16s")
        func decodeUInt16s() throws {
            let value: UInt16s = [0, 65000]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInt16s.self, from: data)
            let jbird = try JSON.Decoder().decode(UInt16s.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt16s.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode UInt32s")
        func decodeUInt32s() throws {
            let value: UInt32s = [1, 1_000_000]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInt32s.self, from: data)
            let jbird = try JSON.Decoder().decode(UInt32s.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt32s.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode UInt64s")
        func decodeUInt64s() throws {
            let value: UInt64s = [1, 1_000_000_000]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInt64s.self, from: data)
            let jbird = try JSON.Decoder().decode(UInt64s.self, from: data)
            #expect(foundation == jbird)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt64s.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
        }

        @Test("Decode UInt128s")
        @available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
        func decodeUInt128s() throws {
            let value: UInt128s = [.min, 1_000_000_000, .max]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(UInt128s.self, from: data)
            let jbird = try JSON.Decoder().decode(UInt128s.self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == value)
            #expect(throws: DecodingError.self) {
                try JSON.Decoder().decode(
                    UInt128s.self,
                    from: ArrayDecoderTests.someCodableData
                )
            }
            do {
                _ = try JSON.Decoder().decode(UInt128s.self, from: Data("[0,340282366920938463463374607431768211456]".utf8))
                Issue.record("340282366920938463463374607431768211456 decoded as UInt128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <340282366920938463463374607431768211456> does not fit in UInt128.")
                #expect(context.codingPath.map(\.intValue) == [1])
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(UInt128s.self, from: Data("[0,340282366920938463463374607431768211456]".utf8))
            }
            do {
                _ = try JSON.Decoder().decode(UInt128s.self, from: Data("[0,-1]".utf8))
                Issue.record("-1 decoded as UInt128")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.debugDescription == "Parsed JSON number <-1> does not fit in UInt128.")
                #expect(context.codingPath.map(\.intValue) == [1])
            }
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(UInt128s.self, from: Data("[0,-1]".utf8))
            }
        }

    }

    @Test("Decode Optionals")
    func decodeOptionals() throws {
        let value: Optionals<String> = ["foo", nil, "bar"]
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(Optionals<String>.self, from: data)
        let jbird = try JSON.Decoder().decode(Optionals<String>.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                Optionals<String>.self,
                from: ArrayDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Codables")
    func decodeCodables() throws {
        let value: Values<SomeCodable> = [.init(foo: "foo"), .init(foo: "bar"), .init(foo: "baz")]
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(Values<SomeCodable>.self, from: data)
        let jbird = try JSON.Decoder().decode(Values<SomeCodable>.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                Values<String>.self,
                from: ArrayDecoderTests.someCodableData
            )
        }
    }

    @Test("Decode Array")
    func decodeArray() throws {
        let value = [1, 2, 3]
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode([Int].self, from: data)
        let jbird = try JSON.Decoder().decode([Int].self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                [Int].self,
                from: ArrayDecoderTests.someCodableData
            )
        }
    }

    @Test("Nested Unkeyed")
    func decodeNestedUnkeyed() throws {
        let value = NestedUnkeyedModel(foo: "foo", int: [1, 2, 3])
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(NestedUnkeyedModel.self, from: data)
        let jbird = try JSON.Decoder().decode(NestedUnkeyedModel.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                [Int].self,
                from: ArrayDecoderTests.someCodableData
            )
        }
    }

    @Test("Nested Keyed")
    func decodeUnkeyedWithNestedKeyed() throws {
        let value = UnkeyedWithNestedKeyedModel(qux: "qux", foo: "foo", bar: "bar")
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(UnkeyedWithNestedKeyedModel.self, from: data)
        let jbird = try JSON.Decoder().decode(UnkeyedWithNestedKeyedModel.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                [Int].self,
                from: ArrayDecoderTests.someCodableData
            )
        }
    }

    @Test("Unkeyed Super Decoder")
    func decodedUnkeyedSuper() throws {
        let value = UnkeyedSub(foo: "bar", bar: "foo")
        let data = try JSONEncoder().encode(value)
        let foundation = try JSONDecoder().decode(UnkeyedSub.self, from: data)
        let jbird = try JSON.Decoder().decode(UnkeyedSub.self, from: data)
        #expect(foundation == jbird)
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(
                UnkeyedSub.self,
                from: ArrayDecoderTests.someCodableData
            )
        }
    }

    @Suite("Decode Foundation Value Arrays")
    struct FoundationValues {

        @Test("Decode Dates")
        func decodeDates() throws {
            let value: Values<Date> = [Date(timeIntervalSinceReferenceDate: 1234.5), Date(timeIntervalSinceReferenceDate: -42)]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Values<Date>.self, from: data)
            let jbird = try JSON.Decoder().decode(Values<Date>.self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == value)
            #expect(try JSON.Decoder().decode([Date].self, from: data) == value.values)
            do {
                _ = try JSON.Decoder().decode([Date].self, from: Data(#"[0,"foo"]"#.utf8))
                Issue.record("A string decoded as a deferred Date")
            } catch let DecodingError.typeMismatch(_, context) {
                #expect(context.codingPath.map(\.intValue) == [1])
            }
        }

        @Test("Decode Dates With ISO8601 Strategy")
        func decodeISO8601Dates() throws {
            let value: Values<Date> = [Date(timeIntervalSince1970: 1_000_000), Date(timeIntervalSince1970: 2_000_000)]
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            let data = try encoder.encode(value)
            let foundationDecoder = JSONDecoder()
            foundationDecoder.dateDecodingStrategy = .iso8601
            let foundation = try foundationDecoder.decode(Values<Date>.self, from: data)
            let jbirdDecoder = JSON.Decoder()
            jbirdDecoder.dateDecodingStrategy = .iso8601
            let jbird = try jbirdDecoder.decode(Values<Date>.self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == value)
            do {
                _ = try jbirdDecoder.decode([Date].self, from: Data(#"["1970-01-12T13:46:40Z","foo"]"#.utf8))
                Issue.record("A malformed string decoded as an ISO8601 Date")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.codingPath.map(\.intValue) == [1])
            }
        }

        @Test("Decode Dates With Custom Strategy")
        func decodeCustomDates() throws {
            let data = Data(#"["foo","bar","baz"]"#.utf8)
            let foundationDecoder = JSONDecoder()
            foundationDecoder.dateDecodingStrategy = .custom { decoder in
                let index = decoder.codingPath.last?.intValue ?? -1
                return Date(timeIntervalSince1970: TimeInterval(index))
            }
            let foundation = try foundationDecoder.decode([Date].self, from: data)
            let jbirdDecoder = JSON.Decoder()
            jbirdDecoder.dateDecodingStrategy = .custom { decoder in
                let index = decoder.codingPath.last?.intValue ?? -1
                return Date(timeIntervalSince1970: TimeInterval(index))
            }
            let jbird = try jbirdDecoder.decode([Date].self, from: data)
            #expect(foundation == jbird)
            #expect(jbird.map(\.timeIntervalSince1970) == [0, 1, 2])
        }

        @Test("Decode Dates With Custom Strategy That Fails")
        func decodeCustomDatesThatFail() throws {
            enum MyError: Error {
                case test
            }
            let decoder = JSON.Decoder()
            decoder.dateDecodingStrategy = .custom { decoder in
                guard decoder.codingPath.last?.intValue == 0 else {
                    throw MyError.test
                }
                return Date(timeIntervalSince1970: 0)
            }
            do {
                _ = try decoder.decode([Date].self, from: Data(#"["foo","bar"]"#.utf8))
                Issue.record("A failing custom date strategy decoded a Date")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.codingPath.map(\.intValue) == [1])
            }
        }

        @Test("Decode Data Values")
        func decodeDataValues() throws {
            let value: Values<Data> = [Data("foo".utf8), Data("bar".utf8)]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Values<Data>.self, from: data)
            let jbird = try JSON.Decoder().decode(Values<Data>.self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == value)
            #expect(try JSON.Decoder().decode([Data].self, from: data) == value.values)
            do {
                _ = try JSON.Decoder().decode([Data].self, from: Data(#"["Zm9v","%%%"]"#.utf8))
                Issue.record("A malformed string decoded as base64 Data")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.codingPath.map(\.intValue) == [1])
            }
        }

        @Test("Decode Data Values With Custom Strategy")
        func decodeCustomDataValues() throws {
            let data = Data(#"["foo","bar","baz"]"#.utf8)
            let foundationDecoder = JSONDecoder()
            foundationDecoder.dataDecodingStrategy = .custom { decoder in
                let index = decoder.codingPath.last?.intValue ?? -1
                return Data(index.description.utf8)
            }
            let foundation = try foundationDecoder.decode([Data].self, from: data)
            let jbirdDecoder = JSON.Decoder()
            jbirdDecoder.dataDecodingStrategy = .custom { decoder in
                let index = decoder.codingPath.last?.intValue ?? -1
                return Data(index.description.utf8)
            }
            let jbird = try jbirdDecoder.decode([Data].self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == [Data("0".utf8), Data("1".utf8), Data("2".utf8)])
        }

        @Test("Decode URLs")
        func decodeURLs() throws {
            let value: Values<URL> = try [#require(URL(string: "https://example.com/foo")), #require(URL(string: "https://example.com/bar"))]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Values<URL>.self, from: data)
            let jbird = try JSON.Decoder().decode(Values<URL>.self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == value)
            #expect(try JSON.Decoder().decode([URL].self, from: data) == value.values)
            do {
                _ = try JSON.Decoder().decode([URL].self, from: Data(#"["https://example.com",5]"#.utf8))
                Issue.record("A number decoded as a URL")
            } catch let DecodingError.typeMismatch(_, context) {
                #expect(context.codingPath.map(\.intValue) == [1])
            }
        }

        @Test("Decode Decimals")
        func decodeDecimals() throws {
            let value: Values<Decimal> = try [#require(Decimal(string: "1.5")), Decimal(-42)]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(Values<Decimal>.self, from: data)
            let jbird = try JSON.Decoder().decode(Values<Decimal>.self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == value)
            #expect(try JSON.Decoder().decode([Decimal].self, from: data) == value.values)
            do {
                _ = try JSON.Decoder().decode([Decimal].self, from: Data(#"[1.5,"foo"]"#.utf8))
                Issue.record("A string decoded as a Decimal")
            } catch let DecodingError.typeMismatch(_, context) {
                #expect(context.codingPath.map(\.intValue) == [1])
            }
        }

        @Test("Decode Optional Dates")
        func decodeOptionalDates() throws {
            let value: [Date?] = [Date(timeIntervalSinceReferenceDate: 1234.5), nil]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode([Date?].self, from: data)
            let jbird = try JSON.Decoder().decode([Date?].self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == value)
            do {
                _ = try JSON.Decoder().decode([Date?].self, from: Data(#"[0,null,"foo"]"#.utf8))
                Issue.record("A string decoded as an optional deferred Date")
            } catch let DecodingError.typeMismatch(_, context) {
                #expect(context.codingPath.map(\.intValue) == [2])
            }
        }

        @Test("Decode Nested Data Values")
        func decodeNestedDataValues() throws {
            let value = [[Data("foo".utf8)], [Data("bar".utf8), Data("baz".utf8)]]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode([[Data]].self, from: data)
            let jbird = try JSON.Decoder().decode([[Data]].self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == value)
            do {
                _ = try JSON.Decoder().decode([[Data]].self, from: Data(#"[["Zm9v"],["Zm9v","%%%"]]"#.utf8))
                Issue.record("A malformed string decoded as nested base64 Data")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.codingPath.map(\.intValue) == [1, 1])
            }
        }

        @Test("Decode Keyed Data Values")
        func decodeKeyedDataValues() throws {
            let value = KeyedValue(value: [Data("foo".utf8), Data("bar".utf8)])
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode(KeyedValue<[Data]>.self, from: data)
            let jbird = try JSON.Decoder().decode(KeyedValue<[Data]>.self, from: data)
            #expect(foundation == jbird)
            #expect(jbird == value)
            do {
                _ = try JSON.Decoder().decode(KeyedValue<[Data]>.self, from: Data(#"{"value":["Zm9v","%%%"]}"#.utf8))
                Issue.record("A malformed string decoded as keyed base64 Data")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.codingPath.map(\.stringValue) == ["value", "1"])
                #expect(context.codingPath.map(\.intValue) == [nil, 1])
            }
        }

    }

    @Suite("Decode Standard Library Arrays")
    struct DecodeStandardLibraryArrays {

        static func expectParity<Element>(
            _ value: [Element],
            sourceLocation: SourceLocation = #_sourceLocation
        ) throws where Element: Codable & Equatable {
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode([Element].self, from: data)
            let jbird = try JSON.Decoder().decode([Element].self, from: data)
            #expect(foundation == jbird, sourceLocation: sourceLocation)
            #expect(jbird == value, sourceLocation: sourceLocation)
            let nested = [value, [], value]
            let nestedData = try JSONEncoder().encode(nested)
            let nestedFoundation = try JSONDecoder().decode([[Element]].self, from: nestedData)
            let nestedJBird = try JSON.Decoder().decode([[Element]].self, from: nestedData)
            #expect(nestedFoundation == nestedJBird, sourceLocation: sourceLocation)
            #expect(nestedJBird == nested, sourceLocation: sourceLocation)
        }

        static func expectContainerError<Element>(
            decoding type: Element.Type,
            from payload: String,
            sourceLocation: SourceLocation = #_sourceLocation
        ) where Element: Codable & Equatable {
            let data = Data(payload.utf8)
            let array = #expect(throws: DecodingError.self, sourceLocation: sourceLocation) {
                try JSON.Decoder().decode([Element].self, from: data)
            }
            let container = #expect(throws: DecodingError.self, sourceLocation: sourceLocation) {
                try JSON.Decoder().decode(Values<Element>.self, from: data)
            }
            #expect(array.map(String.init(describing:)) == container.map(String.init(describing:)), sourceLocation: sourceLocation)
        }

        static func nestedMismatchPath<Element>(
            decoding type: Element.Type,
            from payload: String
        ) -> [Int?]? where Element: Codable & Equatable {
            do {
                _ = try JSON.Decoder().decode([[Element]].self, from: Data(payload.utf8))
                return nil
            } catch let DecodingError.typeMismatch(_, context) {
                return context.codingPath.map(\.intValue)
            } catch {
                return nil
            }
        }

        @Test("Decode Strings")
        func decodeStrings() throws {
            try DecodeStandardLibraryArrays.expectParity(["foo", "", "bar\n\"baz\"", "🐦"])
        }

        @Test("Decode Bools")
        func decodeBools() throws {
            try DecodeStandardLibraryArrays.expectParity([true, false, true])
        }

        @Test("Decode Floating Point Values")
        func decodeFloatingPointValues() throws {
            try DecodeStandardLibraryArrays.expectParity([3.14159, -0.1234, 0, 1e100, 5e-324] as [Double])
            try DecodeStandardLibraryArrays.expectParity([1.5, -2.25, 0, 16_777_216] as [Float])
        }

        @Test("Decode Signed Integers")
        func decodeSignedIntegers() throws {
            try DecodeStandardLibraryArrays.expectParity([Int.min, -1, 0, 1, Int.max])
            try DecodeStandardLibraryArrays.expectParity([Int8.min, -1, 0, 1, Int8.max])
            try DecodeStandardLibraryArrays.expectParity([Int16.min, -1, 0, 1, Int16.max])
            try DecodeStandardLibraryArrays.expectParity([Int32.min, -1, 0, 1, Int32.max])
            try DecodeStandardLibraryArrays.expectParity([Int64.min, -1, 0, 1, Int64.max])
        }

        @Test("Decode Unsigned Integers")
        func decodeUnsignedIntegers() throws {
            try DecodeStandardLibraryArrays.expectParity([UInt.min, 1, UInt.max])
            try DecodeStandardLibraryArrays.expectParity([UInt8.min, 1, UInt8.max])
            try DecodeStandardLibraryArrays.expectParity([UInt16.min, 1, UInt16.max])
            try DecodeStandardLibraryArrays.expectParity([UInt32.min, 1, UInt32.max])
            try DecodeStandardLibraryArrays.expectParity([UInt64.min, 1, UInt64.max])
        }

        @Test("Decode Empty Arrays")
        func decodeEmptyArrays() throws {
            try DecodeStandardLibraryArrays.expectParity([String]())
            try DecodeStandardLibraryArrays.expectParity([Int]())
            try DecodeStandardLibraryArrays.expectParity([Double]())
            try DecodeStandardLibraryArrays.expectParity([Bool]())
        }

        @Test("Decode Large Array")
        func decodeLargeArray() throws {
            try DecodeStandardLibraryArrays.expectParity(Array(-5000 ... 5000))
        }

        @Test("Decode Integers As Floating Point Values")
        func decodeIntegersAsFloatingPointValues() throws {
            let data = Data("[1, -2, 3]".utf8)
            let foundation = try JSONDecoder().decode([Double].self, from: data)
            let jbird = try JSON.Decoder().decode([Double].self, from: data)
            #expect(foundation == jbird)
        }

        @Test("Decode Deeply Nested Arrays")
        func decodeDeeplyNestedArrays() throws {
            let value: [[[Double]]] = [[[1.5, 2.5], [3.5, 4.5]], [], [[5.5, 6.5]]]
            let data = try JSONEncoder().encode(value)
            let foundation = try JSONDecoder().decode([[[Double]]].self, from: data)
            let jbird = try JSON.Decoder().decode([[[Double]]].self, from: data)
            #expect(foundation == jbird)

            struct Leaf: Codable, Equatable {
                let name: String
                let count: Int
            }
            typealias Tower = [[[[[[[[[[[[Leaf]]]]]]]]]]]]
            let leaves = [Leaf(name: "one", count: 1), Leaf(name: "two", count: 2)]
            let tower: Tower = [[[[[[[[[[[leaves, [], leaves], [leaves]]]]]]]]]]]
            let towerData = try JSONEncoder().encode(tower)
            let foundationTower = try JSONDecoder().decode(Tower.self, from: towerData)
            let jbirdTower = try JSON.Decoder().decode(Tower.self, from: towerData)
            #expect(foundationTower == jbirdTower)
            #expect(jbirdTower == tower)

            let open = String(repeating: "[", count: 12)
            let close = String(repeating: "]", count: 12)
            let broken = Data((open + #"{"name":"one","count":1},{"name":"two","count":"2"}"# + close).utf8)
            var paths: [[Int?]] = []
            do {
                _ = try JSONDecoder().decode(Tower.self, from: broken)
                Issue.record("A string decoded as a deeply nested Int")
            } catch let DecodingError.typeMismatch(_, context) {
                paths.append(context.codingPath.map(\.intValue))
            }
            do {
                _ = try JSON.Decoder().decode(Tower.self, from: broken)
                Issue.record("A string decoded as a deeply nested Int")
            } catch let DecodingError.typeMismatch(_, context) {
                paths.append(context.codingPath.map(\.intValue))
            }
            #expect(paths.count == 2)
            #expect(paths.first == paths.last)
            #expect(paths.last == Array(repeating: 0, count: 11) + [1, nil])
        }

        @Test("Decode Mismatched Elements")
        func decodeMismatchedElements() throws {
            DecodeStandardLibraryArrays.expectContainerError(decoding: Int.self, from: #"[1, "two", 3]"#)
            DecodeStandardLibraryArrays.expectContainerError(decoding: String.self, from: #"["one", "two", 3]"#)
            DecodeStandardLibraryArrays.expectContainerError(decoding: Bool.self, from: "[1, true]")
            DecodeStandardLibraryArrays.expectContainerError(decoding: Double.self, from: "[1.5, true]")
            DecodeStandardLibraryArrays.expectContainerError(decoding: Int.self, from: "[1, null]")
            DecodeStandardLibraryArrays.expectContainerError(decoding: String.self, from: #"[null, "one"]"#)
            do {
                _ = try JSON.Decoder().decode([Int].self, from: Data(#"[1, "two", 3]"#.utf8))
                Issue.record("A string decoded as an Int")
            } catch let DecodingError.typeMismatch(_, context) {
                #expect(context.codingPath.map(\.intValue) == [1])
            }
        }

        @Test("Decode Numbers That Do Not Fit")
        func decodeNumbersThatDoNotFit() throws {
            DecodeStandardLibraryArrays.expectContainerError(decoding: Int8.self, from: "[1, 300]")
            DecodeStandardLibraryArrays.expectContainerError(decoding: UInt.self, from: "[1, 2, -3]")
            DecodeStandardLibraryArrays.expectContainerError(decoding: Int.self, from: "[1.5]")
            do {
                _ = try JSON.Decoder().decode([UInt].self, from: Data("[1, 2, -3]".utf8))
                Issue.record("A negative number decoded as a UInt")
            } catch let DecodingError.dataCorrupted(context) {
                #expect(context.codingPath.map(\.intValue) == [2])
            }
        }

        @Test("Decode Values That Are Not Arrays")
        func decodeValuesThatAreNotArrays() {
            DecodeStandardLibraryArrays.expectContainerError(decoding: Int.self, from: #"{"values": [1, 2]}"#)
            DecodeStandardLibraryArrays.expectContainerError(decoding: String.self, from: #""one""#)
        }

        @Test("Decode Nested Mismatched Element")
        func decodeNestedMismatchedElement() throws {
            do {
                _ = try JSON.Decoder().decode([[Int]].self, from: Data(#"[[1], [2, "three"]]"#.utf8))
                Issue.record("A string decoded as a nested Int")
            } catch let DecodingError.typeMismatch(_, context) {
                #expect(context.codingPath.map(\.intValue) == [1, 1])
            }
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: String.self, from: #"[["one"], ["two", 3]]"#) == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: Bool.self, from: "[[true], [false, 1]]") == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: Double.self, from: "[[1.5], [2.5, true]]") == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: Float.self, from: "[[1.5], [2.5, true]]") == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: Int8.self, from: #"[[1], [2, "three"]]"#) == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: Int16.self, from: #"[[1], [2, "three"]]"#) == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: Int32.self, from: #"[[1], [2, "three"]]"#) == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: Int64.self, from: #"[[1], [2, "three"]]"#) == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: UInt.self, from: #"[[1], [2, "three"]]"#) == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: UInt8.self, from: #"[[1], [2, "three"]]"#) == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: UInt16.self, from: #"[[1], [2, "three"]]"#) == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: UInt32.self, from: #"[[1], [2, "three"]]"#) == [1, 1])
            #expect(DecodeStandardLibraryArrays.nestedMismatchPath(decoding: UInt64.self, from: #"[[1], [2, "three"]]"#) == [1, 1])
        }

    }

    @Test("Decode Past End")
    func decodePastEnd() throws {
        let data = try JSONEncoder().encode([5])
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(ReadsTwoInts.self, from: data)
        }
    }

    @Test("Decode Nil Past End")
    func decodeNilPastEnd() throws {
        let data = try JSONEncoder().encode([5])
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(DecodeNilPastEnd.self, from: data)
        }
    }

}
