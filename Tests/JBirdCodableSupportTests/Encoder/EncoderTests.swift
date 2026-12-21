// JBird
// EncoderTests.swift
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

@Suite("Encoder Tests")
struct EncoderTests {

    @Suite("Encoder Formatting Tests")
    struct EncoderFormattingTests {

        struct Model: Codable {
            let foo: Int
            let bar: [String: Double]
            struct Baz: Codable {
                let qux: Bool
                let quux: Bool
            }

            let baz: Baz
        }

        let model = Model(
            foo: 12,
            bar: [#"\foo"#: 1.0, #"\bar"#: 2.0],
            baz: Model.Baz(
                qux: false,
                quux: true
            )
        )

        @Test("Default Formatting")
        func defaultFormatting() throws {
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = [.sortedKeys]
            let foundation = try foundationEncoder.encode(model)
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = [.sortedKeys]
            let jbird = try jbirdEncoder.encode(model)
            #expect(foundation == jbird)
            let unsorted = try JSON.Encoder().encode(model)
            #expect(try JSON(unsorted) == JSON(foundation))
            #expect(unsorted.sorted() == foundation.sorted())
        }

        @Test("Pretty Printed")
        func prettyPrinted() throws {
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            let foundation = try foundationEncoder.encode(model)
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            let jbird = try jbirdEncoder.encode(model)
            #expect(foundation == jbird)
        }

        @Test("Without Escaping Slashes")
        func withoutEscapingSlashes() throws {
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = [.withoutEscapingSlashes, .sortedKeys]
            let foundation = try foundationEncoder.encode(model)
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = [.withoutEscapingSlashes, .sortedKeys]
            let jbird = try jbirdEncoder.encode(model)
            #expect(foundation == jbird)
            let foundationString = try #require(String(data: foundation, encoding: .utf8))
            let jbirdString = try #require(String(data: jbird, encoding: .utf8))
            print(foundationString)
            print(jbirdString)
            #expect(foundationString == jbirdString)
            let unsortedEncoder = JSON.Encoder()
            unsortedEncoder.outputFormatting = [.withoutEscapingSlashes]
            let unsorted = try unsortedEncoder.encode(model)
            #expect(try JSON(unsorted) == JSON(foundation))
            #expect(unsorted.sorted() == foundation.sorted())
            let slashes = ["a/b": ["c/d", "/", "//e"]]
            #expect(try unsortedEncoder.encode(slashes) == foundationEncoder.encode(slashes))
            #expect(try JSON.Encoder().encode(slashes) == JSONEncoder().encode(slashes))
        }

    }

    @Suite("Encode Root Dates")
    struct DateTests {

        @Test("Encode Date No Strategy")
        func encodeDate() throws {
            let value = Date.now
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode Date with ISO8601 Strategy")
        func encodeDate8601Strategy() throws {
            let value = Date.now

            let foundationEncoder = JSONEncoder()
            foundationEncoder.dateEncodingStrategy = .iso8601
            let foundation = try foundationEncoder.encode(value)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.dateEncodingStrategy = .iso8601
            let jbird = try jbirdEncoder.encode(value)

            #expect(foundation == jbird)
        }

        @Test("Encode Date with Formatter Strategy")
        func encodeDateFormatterStrategy() throws {
            let value = Date.now
            let formatter = DateFormatter()

            let foundationEncoder = JSONEncoder()
            foundationEncoder.dateEncodingStrategy = .formatted(formatter)
            let foundation = try foundationEncoder.encode(value)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.dateEncodingStrategy = .formatted(formatter)
            let jbird = try jbirdEncoder.encode(value)

            #expect(foundation == jbird)
        }

        @Test("Encode Date with Custom Strategy")
        func encodeDateCustomStrategy() throws {
            let value = Date.now

            let foundationEncoder = JSONEncoder()
            foundationEncoder.dateEncodingStrategy = .custom { date, encoder in
                try date.description.encode(to: encoder)
            }
            let foundation = try foundationEncoder.encode(value)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.dateEncodingStrategy = .custom { date, encoder in
                try date.description.encode(to: encoder)
            }
            let jbird = try jbirdEncoder.encode(value)

            #expect(foundation == jbird)
        }

        @Test("Encode Date with Custom Strategy That Fails")
        func encodeDateFormatterThatFails() throws {
            let value = Date.now

            enum MyError: Error, Equatable {
                case test
            }

            let encoder = JSON.Encoder()
            encoder.dateEncodingStrategy = .custom { _, _ in
                throw MyError.test
            }
            #expect {
                _ = try encoder.encode(value)
            } throws: { error in
                guard let error = error as? EncodingError, case let .invalidValue(raw, context) = error else {
                    return false
                }
                let date = try #require(raw as? Date)
                #expect(date == value)
                let underlying = try #require(context.underlyingError as? MyError)
                #expect(underlying == .test)
                return true
            }
        }

        @Test("Encode Date with Custom Strategy That Fails With Encoding Error")
        func encodeDateFormatterThatFailsWithEncodingError() throws {
            let value = Date.now

            let encoder = JSON.Encoder()
            encoder.dateEncodingStrategy = .custom { _, _ in
                throw EncodingError.invalidValue("obscured_value", .init(codingPath: [], debugDescription: "custom description"))
            }
            #expect {
                _ = try encoder.encode(value)
            } throws: { error in
                guard let error = error as? EncodingError, case let .invalidValue(raw, context) = error else {
                    return false
                }
                let str = try #require(raw as? String)
                #expect(str == "obscured_value")
                #expect(context.debugDescription == "custom description")
                return true
            }
        }

        @Test("Encode Date with Seconds Since 1970 Strategy")
        func encodeDateSecondsSince1970strategy() throws {
            let value = Date.now

            let foundationEncoder = JSONEncoder()
            foundationEncoder.dateEncodingStrategy = .secondsSince1970
            let foundation = try foundationEncoder.encode(value)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.dateEncodingStrategy = .secondsSince1970
            let jbird = try jbirdEncoder.encode(value)

            #expect(foundation == jbird)
        }

        @Test("Encode Date with Milliseconds Since 1970 Strategy")
        func encodeDateMillisecondsSince1970strategy() throws {
            let value = Date.now

            let foundationEncoder = JSONEncoder()
            foundationEncoder.dateEncodingStrategy = .millisecondsSince1970
            let foundation = try foundationEncoder.encode(value)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.dateEncodingStrategy = .millisecondsSince1970
            let jbird = try jbirdEncoder.encode(value)

            #expect(foundation == jbird)
        }

        @Test("Encode Unkeyed Dates")
        func encodeUnkeyedDates() throws {
            let dates = [Date.now, Date.now, Date.now]
            let foundation = try JSONEncoder().encode(dates)
            let jbird = try JSON.Encoder().encode(dates)
            #expect(foundation == jbird)
        }

        @Test("Encode Keyed Dates")
        func encodeKeyedDates() throws {
            let dates = ["Foo": Date.now, "Baz": Date.now, "Bar": Date.now]
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = .sortedKeys
            let foundation = try foundationEncoder.encode(dates)
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = .sortedKeys
            let jbird = try jbirdEncoder.encode(dates)
            #expect(foundation == jbird)
        }

        @Test("Encode Optional Dates In Containers")
        func encodeOptionalDatesInContainers() throws {
            let date = Date(timeIntervalSince1970: 1_700_000_000)
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = .sortedKeys
            foundationEncoder.dateEncodingStrategy = .iso8601
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = .sortedKeys
            jbirdEncoder.dateEncodingStrategy = .iso8601

            let unkeyed: [Date?] = [date, nil, date]
            #expect(try foundationEncoder.encode(unkeyed) == jbirdEncoder.encode(unkeyed))
            #expect(try String(decoding: jbirdEncoder.encode(unkeyed), as: UTF8.self) == #"["2023-11-14T22:13:20Z",null,"2023-11-14T22:13:20Z"]"#)

            let nested: [Date??] = [.some(.some(date)), .some(nil), nil]
            #expect(try foundationEncoder.encode(nested) == jbirdEncoder.encode(nested))

            let keyed = KeyedValue(value: Date?.some(date))
            #expect(try foundationEncoder.encode(keyed) == jbirdEncoder.encode(keyed))

            let single = SingleValue(value: Date?.some(date))
            #expect(try foundationEncoder.encode(single) == jbirdEncoder.encode(single))
        }

        @Test("Encode Optional Dates With Custom Strategy")
        func encodeOptionalDatesWithCustomStrategy() throws {
            let date = Date(timeIntervalSince1970: 1_700_000_000)
            let foundationEncoder = JSONEncoder()
            foundationEncoder.dateEncodingStrategy = .custom { _, encoder in
                var container = encoder.singleValueContainer()
                try container.encode(encoder.codingPath.map { $0.intValue ?? -1 })
            }
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.dateEncodingStrategy = .custom { _, encoder in
                var container = encoder.singleValueContainer()
                try container.encode(encoder.codingPath.map { $0.intValue ?? -1 })
            }
            let value: [[Date?]] = [[date, nil], [], [nil, date]]
            #expect(try foundationEncoder.encode(value) == jbirdEncoder.encode(value))
            #expect(try String(decoding: jbirdEncoder.encode(value), as: UTF8.self) == "[[[0,0],null],[],[null,[2,1]]]")
        }

    }

    @Suite("Encode Root Data")
    struct DataTests {

        @Test("Encode Data No Strategy")
        func noStrategy() throws {
            let data = Data("FooBarBaz".utf8)

            let foundationEncoder = JSONEncoder()
            foundationEncoder.dataEncodingStrategy = .deferredToData
            let foundation = try foundationEncoder.encode(data)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.dataEncodingStrategy = .deferredToData
            let jbird = try jbirdEncoder.encode(data)

            #expect(foundation == jbird)
        }

        @Test("Encode Data Base64")
        func base64() throws {
            let data = Data("FooBarBaz".utf8)

            let foundationEncoder = JSONEncoder()
            foundationEncoder.dataEncodingStrategy = .base64
            let foundation = try foundationEncoder.encode(data)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.dataEncodingStrategy = .base64
            let jbird = try jbirdEncoder.encode(data)

            #expect(foundation == jbird)
        }

        @Test("Encode Data Custom Strategy")
        func custom() throws {
            let data = Data("FooBarBaz".utf8)

            let foundationEncoder = JSONEncoder()
            foundationEncoder.dataEncodingStrategy = .custom { (data, encoder) in try data.encode(to: encoder) }
            let foundation = try foundationEncoder.encode(data)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.dataEncodingStrategy = .custom { (data, encoder) in try data.encode(to: encoder) }
            let jbird = try jbirdEncoder.encode(data)

            #expect(foundation == jbird)
        }

        @Test("Encode Data with Custom Strategy That Fails")
        func encodeDateFormatterThatFails() throws {
            let value = Data("FooBarBaz".utf8)

            enum MyError: Error, Equatable {
                case test
            }

            let encoder = JSON.Encoder()
            encoder.dataEncodingStrategy = .custom { _, _ in
                throw MyError.test
            }
            #expect {
                _ = try encoder.encode(value)
            } throws: { error in
                guard let error = error as? EncodingError, case let .invalidValue(raw, context) = error else {
                    return false
                }
                let data = try #require(raw as? Data)
                #expect(data == value)
                let underlying = try #require(context.underlyingError as? MyError)
                #expect(underlying == .test)
                return true
            }
        }

        @Test("Encode Data with Custom Strategy That Fails With Encoding Error")
        func encodeDateFormatterThatFailsWithEncodingError() throws {
            let value = Data("FooBarBaz".utf8)

            let encoder = JSON.Encoder()
            encoder.dataEncodingStrategy = .custom { _, _ in
                throw EncodingError.invalidValue("plop", .init(codingPath: [], debugDescription: "custom description"))
            }
            #expect {
                _ = try encoder.encode(value)
            } throws: { error in
                guard let error = error as? EncodingError,
                      case let .invalidValue(raw, context) = error else {
                    return false
                }
                let str = try #require(raw as? String)
                #expect(str == "plop")
                #expect(context.debugDescription == "custom description")
                return true
            }
        }

        @Test("Encode Unkeyed Data")
        func encodeUnkeyedDates() throws {
            let data = [Data("foo".utf8), Data("bar".utf8), Data("baz".utf8)]
            let foundation = try JSONEncoder().encode(data)
            let jbird = try JSON.Encoder().encode(data)
            #expect(foundation == jbird)
        }

        @Test("Encode Keyed Data")
        func encodeKeyedDates() throws {
            let data = ["Foo": Data("Foo".utf8), "Bar": Data("Bar".utf8), "Baz": Data("Baz".utf8)]
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = .sortedKeys
            let foundation = try foundationEncoder.encode(data)
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = .sortedKeys
            let jbird = try jbirdEncoder.encode(data)
            #expect(foundation == jbird)
        }

        @Test("Encode Optional Data In Containers")
        func encodeOptionalDataInContainers() throws {
            let data = Data("foo".utf8)
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = .sortedKeys
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = .sortedKeys

            let unkeyed: [Data?] = [data, nil]
            #expect(try foundationEncoder.encode(unkeyed) == jbirdEncoder.encode(unkeyed))
            #expect(try String(decoding: jbirdEncoder.encode(unkeyed), as: UTF8.self) == #"["Zm9v",null]"#)

            let keyed = KeyedValue(value: Data?.some(data))
            #expect(try foundationEncoder.encode(keyed) == jbirdEncoder.encode(keyed))

            let single = SingleValue(value: Data?.some(data))
            #expect(try foundationEncoder.encode(single) == jbirdEncoder.encode(single))
        }

    }

    @Suite("Key Encoding Strategies")
    struct KeyEncodingStrategies {

        @Test("Snake Case Key Strategy")
        func snakeCaseKeyStrategy() throws {
            struct Foo: Codable {
                let someKey: String
                let someOtherKey: Int
                let FOOBar: Bool
            }

            let value = Foo(someKey: "foo", someOtherKey: 12, FOOBar: false)

            let foundationEncoder = JSONEncoder()
            foundationEncoder.keyEncodingStrategy = .convertToSnakeCase
            foundationEncoder.outputFormatting = .sortedKeys
            let foundation = try foundationEncoder.encode(value)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.keyEncodingStrategy = .convertToSnakeCase
            jbirdEncoder.outputFormatting = .sortedKeys
            let jbird = try jbirdEncoder.encode(value)
            let foundationStr = try #require(String(data: foundation, encoding: .utf8))
            let jbirdStr = try #require(String(data: jbird, encoding: .utf8))
            #expect(foundation == jbird)
            #expect(foundationStr == jbirdStr)
        }

        @Test("Default Key Strategy")
        func defaultKeyStrategy() throws {
            struct Foo: Codable {
                let someKey: String
                let someOtherKey: Int
                let FOOBar: Bool
            }

            let value = Foo(someKey: "foo", someOtherKey: 12, FOOBar: false)

            let foundationEncoder = JSONEncoder()
            foundationEncoder.keyEncodingStrategy = .useDefaultKeys
            foundationEncoder.outputFormatting = .sortedKeys
            let foundation = try foundationEncoder.encode(value)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.keyEncodingStrategy = .useDefaultKeys
            jbirdEncoder.outputFormatting = .sortedKeys
            let jbird = try jbirdEncoder.encode(value)

            #expect(foundation == jbird)
        }

        @Test("Custom Key Strategy")
        func customKeyStrategy() throws {
            struct A: Codable {
                var value: Int
                var b: B

                struct B: Codable {
                    var value: Int
                    var c: C

                    struct C: Codable {
                        var value: Int
                    }
                }
            }

            struct AnyKey: CodingKey {
                var stringValue: String
                var intValue: Int?

                init?(stringValue: String) {
                    self.stringValue = stringValue
                    self.intValue = nil
                }

                init?(intValue: Int) {
                    self.stringValue = String(intValue)
                    self.intValue = intValue
                }
            }

            let a = A(value: 1, b: .init(value: 2, c: .init(value: 3)))

            let foundationEncoder = JSONEncoder()
            foundationEncoder.keyEncodingStrategy = .custom { keys in
                if keys.last!.stringValue == "value" {
                    AnyKey(stringValue: "a." + keys.map { key in
                        key.stringValue
                    }.joined(separator: "."))!
                } else {
                    keys.last!
                }
            }
            foundationEncoder.outputFormatting = .sortedKeys
            let foundation = try foundationEncoder.encode(a)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.keyEncodingStrategy = .custom { keys in
                if keys.last!.stringValue == "value" {
                    AnyKey(stringValue: "a." + keys.map { key in
                        key.stringValue
                    }.joined(separator: "."))!
                } else {
                    keys.last!
                }
            }
            jbirdEncoder.outputFormatting = .sortedKeys
            let jbird = try jbirdEncoder.encode(a)

            #expect(foundation == jbird)
        }

        @Test("Custom Key Strategy Nested Encodables")
        func customKeyStrategyNestedEncodables() throws {
            struct Container: Codable {
                let foo: String
                let nested: Nested
            }

            struct Nested: Codable {
                let barValue: Int
            }

            struct AnyKey: CodingKey {
                var stringValue: String
                var intValue: Int?

                init?(stringValue: String) {
                    self.stringValue = stringValue
                    self.intValue = nil
                }

                init?(intValue: Int) {
                    self.stringValue = String(intValue)
                    self.intValue = intValue
                }
            }

            let value = Container(foo: "bar", nested: .init(barValue: 42))

            let foundationEncoder = JSONEncoder()
            foundationEncoder.keyEncodingStrategy = .custom { keys in
                AnyKey(stringValue: "prefix_" + keys.map(\.stringValue).joined(separator: "_"))!
            }
            foundationEncoder.outputFormatting = .sortedKeys
            let foundation = try foundationEncoder.encode(value)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.keyEncodingStrategy = .custom { keys in
                AnyKey(stringValue: "prefix_" + keys.map(\.stringValue).joined(separator: "_"))!
            }
            jbirdEncoder.outputFormatting = .sortedKeys
            let jbird = try jbirdEncoder.encode(value)

            #expect(foundation == jbird)
        }

        @Test("Custom Key Strategy Nested Containers")
        func customKeyStrategyNestedContainers() throws {
            struct Manual: Encodable {
                let value: Int

                enum CodingKeys: String, CodingKey {
                    case payload
                }

                enum PayloadKeys: String, CodingKey {
                    case innerValue
                }

                func encode(to encoder: any Swift.Encoder) throws {
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    var payload = container.nestedContainer(keyedBy: PayloadKeys.self, forKey: .payload)
                    try payload.encode(value, forKey: .innerValue)
                }
            }

            struct AnyKey: CodingKey {
                var stringValue: String
                var intValue: Int?

                init?(stringValue: String) {
                    self.stringValue = stringValue
                    self.intValue = nil
                }

                init?(intValue: Int) {
                    self.stringValue = String(intValue)
                    self.intValue = intValue
                }
            }

            let value = Manual(value: 7)

            let foundationEncoder = JSONEncoder()
            foundationEncoder.keyEncodingStrategy = .custom { keys in
                AnyKey(stringValue: "prefix_" + keys.map(\.stringValue).joined(separator: "_"))!
            }
            foundationEncoder.outputFormatting = .sortedKeys
            let foundation = try foundationEncoder.encode(value)

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.keyEncodingStrategy = .custom { keys in
                AnyKey(stringValue: "prefix_" + keys.map(\.stringValue).joined(separator: "_"))!
            }
            jbirdEncoder.outputFormatting = .sortedKeys
            let jbird = try jbirdEncoder.encode(value)

            #expect(foundation == jbird)
        }

    }

    @Suite("Non Conforming Float Strategies")
    struct NonConformingFloatStrategies {

        @Test("No Strategy")
        func noStrategy() throws {
            let conformingDouble = 3.14
            let conformingFloat: Float = -102_094.1239
            let nanDouble = Double.nan
            let positiveInfinityDouble = Double.infinity
            let negativeInfinityDouble = -Double.infinity
            let nanFloat = Float.nan
            let positiveInfinityFloat = Float.infinity
            let negativeInfinityFloat = -Float.infinity

            let foundationDouble = try JSONEncoder().encode(conformingDouble)
            let jbirdDouble = try JSON.Encoder().encode(conformingDouble)
            #expect(foundationDouble == jbirdDouble)

            let foundationFloat = try JSONEncoder().encode(conformingFloat)
            let jbirdFloat = try JSON.Encoder().encode(conformingFloat)
            #expect(foundationFloat == jbirdFloat)

            #expect {
                try JSONEncoder().encode(nanDouble)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let double = try #require(value as? Double)
                #expect(double.isNaN)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSON.Encoder().encode(nanDouble)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let double = try #require(value as? Double)
                #expect(double.isNaN)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSONEncoder().encode(positiveInfinityDouble)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let double = try #require(value as? Double)
                #expect(double == .infinity)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSON.Encoder().encode(positiveInfinityDouble)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let double = try #require(value as? Double)
                #expect(double == .infinity)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSONEncoder().encode(negativeInfinityDouble)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let double = try #require(value as? Double)
                #expect(double == -.infinity)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSON.Encoder().encode(negativeInfinityDouble)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let double = try #require(value as? Double)
                #expect(double == -.infinity)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSONEncoder().encode(nanFloat)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let float = try #require(value as? Float)
                #expect(float.isNaN)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSON.Encoder().encode(nanFloat)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let float = try #require(value as? Float)
                #expect(float.isNaN)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSONEncoder().encode(positiveInfinityFloat)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let float = try #require(value as? Float)
                #expect(float == .infinity)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSON.Encoder().encode(positiveInfinityFloat)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let float = try #require(value as? Float)
                #expect(float == .infinity)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSONEncoder().encode(negativeInfinityFloat)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let float = try #require(value as? Float)
                #expect(float == -.infinity)
                #expect(context.codingPath.isEmpty)
                return true
            }

            #expect {
                try JSON.Encoder().encode(negativeInfinityFloat)
            } throws: { error in
                let error = try #require(error as? EncodingError)
                guard case let .invalidValue(value, context) = error else {
                    return false
                }
                let float = try #require(value as? Float)
                #expect(float == -.infinity)
                #expect(context.codingPath.isEmpty)
                return true
            }
        }

        @Test("String Replace Strategy")
        func stringReplaceStrategy() throws {
            let conformingDouble = 3.14
            let conformingFloat: Float = -102_094.1239

            let nanDouble = Double.nan
            let positiveInfinityDouble = Double.infinity
            let negativeInfinityDouble = -Double.infinity

            let nanFloat = Float.nan
            let positiveInfinityFloat = Float.infinity
            let negativeInfinityFloat = -Float.infinity

            let foundationEncoder = JSONEncoder()
            foundationEncoder.nonConformingFloatEncodingStrategy = .convertToString(positiveInfinity: "Infinity", negativeInfinity: "-Infinity", nan: "NaN")

            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.nonConformingFloatEncodingStrategy = .convertToString()

            let conformingDoubleFoundation = try foundationEncoder.encode(conformingDouble)
            let conformingDoubleJBird = try jbirdEncoder.encode(conformingDouble)
            #expect(conformingDoubleFoundation == conformingDoubleJBird)

            let conformingFloatFoundation = try foundationEncoder.encode(conformingFloat)
            let conformingFloatJBird = try jbirdEncoder.encode(conformingFloat)
            #expect(conformingFloatFoundation == conformingFloatJBird)

            let nanDoubleFoundation = try foundationEncoder.encode(nanDouble)
            let nanDoubleJBird = try jbirdEncoder.encode(nanDouble)
            #expect(nanDoubleFoundation == nanDoubleJBird)

            let positiveInfinityDoubleFoundation = try foundationEncoder.encode(positiveInfinityDouble)
            let positiveInfinityDoubleJBird = try jbirdEncoder.encode(positiveInfinityDouble)
            #expect(positiveInfinityDoubleFoundation == positiveInfinityDoubleJBird)

            let negativeInfinityDoubleFoundation = try foundationEncoder.encode(negativeInfinityDouble)
            let negativeInfinityDoubleJBird = try jbirdEncoder.encode(negativeInfinityDouble)
            #expect(negativeInfinityDoubleFoundation == negativeInfinityDoubleJBird)

            let nanFloatFoundation = try foundationEncoder.encode(nanFloat)
            let nanFloatJBird = try jbirdEncoder.encode(nanFloat)
            #expect(nanFloatFoundation == nanFloatJBird)

            let positiveInfinityFloatFoundation = try foundationEncoder.encode(positiveInfinityFloat)
            let positiveInfinityFloatJBird = try jbirdEncoder.encode(positiveInfinityFloat)
            #expect(positiveInfinityFloatFoundation == positiveInfinityFloatJBird)

            let negativeInfinityFloatFoundation = try foundationEncoder.encode(negativeInfinityFloat)
            let negativeInfinityFloatJBird = try jbirdEncoder.encode(negativeInfinityFloat)
            #expect(negativeInfinityFloatFoundation == negativeInfinityFloatJBird)
        }

        @Test("Use Null Strategy")
        func useNullStrategy() throws {
            let nanDouble = Double.nan
            let positiveInfinityDouble = Double.infinity
            let negativeInfinityDouble = -Double.infinity

            let nanFloat = Float.nan
            let positiveInfinityFloat = Float.infinity
            let negativeInfinityFloat = -Float.infinity

            let encoder = JSON.Encoder()
            encoder.nonConformingFloatEncodingStrategy = .useNull

            let nanDoubleEncoded = try encoder.encode(nanDouble)
            #expect(nanDoubleEncoded == Data([0x6E, 0x75, 0x6C, 0x6C]))

            let positiveInfinityDoubleEncoded = try encoder.encode(positiveInfinityDouble)
            #expect(positiveInfinityDoubleEncoded == Data([0x6E, 0x75, 0x6C, 0x6C]))

            let negativeInfinityDoubleEncoded = try encoder.encode(negativeInfinityDouble)
            #expect(negativeInfinityDoubleEncoded == Data([0x6E, 0x75, 0x6C, 0x6C]))

            let nanFloatEncoded = try encoder.encode(nanFloat)
            #expect(nanFloatEncoded == Data([0x6E, 0x75, 0x6C, 0x6C]))

            let positiveInfinityFloatEncoded = try encoder.encode(positiveInfinityFloat)
            #expect(positiveInfinityFloatEncoded == Data([0x6E, 0x75, 0x6C, 0x6C]))

            let negativeInfinityFloatEncoded = try encoder.encode(negativeInfinityFloat)
            #expect(negativeInfinityFloatEncoded == Data([0x6E, 0x75, 0x6C, 0x6C]))
        }

        struct SingleValue<T>: Encodable where T: Encodable {

            let value: T

            func encode(to encoder: any Encoder) throws {
                var container = encoder.singleValueContainer()
                try container.encode(value)
            }

        }

        struct Reading: Codable, Equatable {
            var temperature: Double
            var humidity: Float
            var count: Int
            var offset: Double?
            var gain: Float?
            var samples: [Double]
            var levels: [Float]
            var named: [String: Double]
            var grid: [[Float]]
        }

        static func string(
            _ value: some Encodable,
            using encoder: JSON.Encoder
        ) throws -> String {
            try String(decoding: encoder.encode(value), as: UTF8.self)
        }

        static let strategies: [JSON.Encoder.NonConformingFloatEncodingStrategy] = [
            .throw,
            .useNull,
            .convertToString(),
            .convertToString(positiveInfinity: "+inf", negativeInfinity: "-inf", nan: "nan")
        ]

        static let conformingDoubles: [Double] = [
            0,
            -0.0,
            1,
            -1,
            3.14,
            -102_094.1239,
            0.1 + 0.2,
            1e-7,
            1e16,
            9_007_199_254_740_992,
            .greatestFiniteMagnitude,
            -.greatestFiniteMagnitude,
            .leastNormalMagnitude,
            .leastNonzeroMagnitude
        ]

        static let conformingFloats: [Float] = [
            0,
            -0.0,
            1,
            -1,
            3.14,
            -102_094.125,
            0.1,
            1e-7,
            1e16,
            .greatestFiniteMagnitude,
            -.greatestFiniteMagnitude,
            .leastNormalMagnitude,
            .leastNonzeroMagnitude
        ]

        @Test("Conforming Values Encode Identically Under Every Strategy", arguments: strategies.indices)
        func conformingValues(index: Int) throws {
            let reference = JSON.Encoder()
            reference.outputFormatting = .sortedKeys
            let encoder = JSON.Encoder()
            encoder.outputFormatting = .sortedKeys
            encoder.nonConformingFloatEncodingStrategy = Self.strategies[index]

            for double in Self.conformingDoubles {
                let expected = try Self.string(double, using: reference)
                #expect(expected != "null", "\(double)")
                #expect(try Self.string(double, using: encoder) == expected, "\(double)")
                #expect(try Self.string([double], using: encoder) == "[\(expected)]", "\(double)")
                #expect(try Self.string(["value": double], using: encoder) == #"{"value":\#(expected)}"#, "\(double)")
                #expect(try Self.string(SingleValue(value: double), using: encoder) == expected, "\(double)")
                #expect(try Self.string(Double?.some(double), using: encoder) == expected, "\(double)")
                #expect(try Self.string([[double]], using: encoder) == "[[\(expected)]]", "\(double)")
                #expect(try JSON.Decoder().decode(Double.self, from: encoder.encode(double)) == double, "\(double)")
            }

            for float in Self.conformingFloats {
                let expected = try Self.string(float, using: reference)
                #expect(expected != "null", "\(float)")
                #expect(try Self.string(float, using: encoder) == expected, "\(float)")
                #expect(try Self.string([float], using: encoder) == "[\(expected)]", "\(float)")
                #expect(try Self.string(["value": float], using: encoder) == #"{"value":\#(expected)}"#, "\(float)")
                #expect(try Self.string(SingleValue(value: float), using: encoder) == expected, "\(float)")
                #expect(try Self.string(Float?.some(float), using: encoder) == expected, "\(float)")
                #expect(try Self.string([[float]], using: encoder) == "[[\(expected)]]", "\(float)")
                #expect(try JSON.Decoder().decode(Float.self, from: encoder.encode(float)) == float, "\(float)")
            }

            let reading = Reading(
                temperature: 21.5,
                humidity: 0.5,
                count: 3,
                offset: -0.25,
                gain: 1.5,
                samples: [1.5, 2.25, -3],
                levels: [0.25, 0.75],
                named: ["low": 0.125, "high": 99.5],
                grid: [[1.5, 2.5], [3.5]]
            )
            let expected = #"{"count":3,"gain":1.5,"grid":[[1.5,2.5],[3.5]],"humidity":0.5,"levels":[0.25,0.75],"named":{"high":99.5,"low":0.125},"offset":-0.25,"samples":[1.5,2.25,-3],"temperature":21.5}"#
            #expect(try Self.string(reading, using: encoder) == expected)
            #expect(try JSON.Decoder().decode(Reading.self, from: encoder.encode(reading)) == reading)

            let foundation = JSONEncoder()
            foundation.outputFormatting = .sortedKeys
            #expect(try String(decoding: foundation.encode(reading), as: UTF8.self) == expected)
        }

        @Test("Use Null Strategy Only Replaces Exceptional Values")
        func useNullStrategyKeepsConformingValues() throws {
            let encoder = JSON.Encoder()
            encoder.outputFormatting = .sortedKeys
            encoder.nonConformingFloatEncodingStrategy = .useNull

            #expect(try Self.string(3.14, using: encoder) == "3.14")
            #expect(try Self.string(Float(2.5), using: encoder) == "2.5")
            #expect(try Self.string(0.0, using: encoder) == "0")
            #expect(try Self.string(SingleValue(value: 21.5), using: encoder) == "21.5")
            #expect(try Self.string(SingleValue(value: Float(21.5)), using: encoder) == "21.5")
            #expect(try Self.string(SingleValue(value: Double.nan), using: encoder) == "null")
            #expect(try Self.string(SingleValue(value: Float.infinity), using: encoder) == "null")

            #expect(try Self.string([1.5, .nan, 2.5, .infinity, -.infinity, 0], using: encoder) == "[1.5,null,2.5,null,null,0]")
            #expect(try Self.string([1.5, .nan, 2.5, .infinity, -.infinity, 0] as [Float], using: encoder) == "[1.5,null,2.5,null,null,0]")
            #expect(try Self.string([[1.5, .nan], [.infinity, 2.5]], using: encoder) == "[[1.5,null],[null,2.5]]")
            #expect(try Self.string(["a": 1.5, "b": .nan, "c": -.infinity, "d": -2.5], using: encoder) == #"{"a":1.5,"b":null,"c":null,"d":-2.5}"#)
            #expect(try Self.string(["a": 1.5, "b": .nan] as [String: Float], using: encoder) == #"{"a":1.5,"b":null}"#)

            let reading = Reading(
                temperature: 21.5,
                humidity: .nan,
                count: 3,
                offset: .infinity,
                gain: 1.5,
                samples: [1.5, .nan, -3],
                levels: [0.25, -.infinity],
                named: ["low": 0.125, "high": .infinity],
                grid: [[1.5, .nan], [3.5]]
            )
            #expect(try Self.string(reading, using: encoder) == #"{"count":3,"gain":1.5,"grid":[[1.5,null],[3.5]],"humidity":null,"levels":[0.25,null],"named":{"high":null,"low":0.125},"offset":null,"samples":[1.5,null,-3],"temperature":21.5}"#)
        }

        @Test("Exceptional Values In Containers Follow The Strategy")
        func exceptionalValuesInContainers() throws {
            let values: [Double] = [1.5, .nan, .infinity, -.infinity, 2.5]
            let floats: [Float] = [1.5, .nan, .infinity, -.infinity, 2.5]

            let throwing = JSON.Encoder()
            #expect(throws: EncodingError.self) {
                try throwing.encode(values)
            }
            #expect(throws: EncodingError.self) {
                try throwing.encode(floats)
            }
            #expect(throws: EncodingError.self) {
                try throwing.encode(["value": Double.nan])
            }
            #expect(try Self.string([1.5, 2.5], using: throwing) == "[1.5,2.5]")

            let converting = JSON.Encoder()
            converting.nonConformingFloatEncodingStrategy = .convertToString()
            #expect(try Self.string(values, using: converting) == #"[1.5,"NaN","Infinity","-Infinity",2.5]"#)
            #expect(try Self.string(floats, using: converting) == #"[1.5,"NaN","Infinity","-Infinity",2.5]"#)
            #expect(try Self.string(["value": Double.nan], using: converting) == #"{"value":"NaN"}"#)

            let nullifying = JSON.Encoder()
            nullifying.nonConformingFloatEncodingStrategy = .useNull
            #expect(try Self.string(values, using: nullifying) == "[1.5,null,null,null,2.5]")
            #expect(try Self.string(floats, using: nullifying) == "[1.5,null,null,null,2.5]")
            #expect(try Self.string(["value": Double.nan], using: nullifying) == #"{"value":null}"#)
        }

        @Test("Exceptional Values Through Container Methods Follow The Strategy")
        func exceptionalValuesThroughContainerMethods() throws {
            struct Keyed: Encodable {
                enum CodingKeys: String, CodingKey {
                    case finite, double, float
                }

                func encode(to encoder: any Encoder) throws {
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    try container.encode(1.5, forKey: .finite)
                    try container.encode(Double.nan, forKey: .double)
                    try container.encode(-Float.infinity, forKey: .float)
                }
            }
            struct Unkeyed: Encodable {
                func encode(to encoder: any Encoder) throws {
                    var container = encoder.unkeyedContainer()
                    try container.encode(1.5)
                    try container.encode(Double.infinity)
                    try container.encode(Float.nan)
                }
            }
            struct Single: Encodable {
                let isFloat: Bool

                func encode(to encoder: any Encoder) throws {
                    var container = encoder.singleValueContainer()
                    if isFloat {
                        try container.encode(Float.infinity)
                    } else {
                        try container.encode(-Double.infinity)
                    }
                }
            }
            struct Repeated: Encodable {
                enum CodingKeys: String, CodingKey {
                    case double, float, nested
                }

                let nests: Bool
                let isFloatFirst: Bool

                func encode(to encoder: any Encoder) throws {
                    var container = encoder.container(keyedBy: CodingKeys.self)
                    if nests {
                        var nested = container.nestedUnkeyedContainer(forKey: .nested)
                        try nested.encode(1.5)
                    }
                    try container.encode(1.5, forKey: .double)
                    try container.encode(Float(2.5), forKey: .float)
                    if isFloatFirst {
                        try container.encode(Float.infinity, forKey: .float)
                        try container.encode(Double.nan, forKey: .double)
                    } else {
                        try container.encode(Double.nan, forKey: .double)
                        try container.encode(Float.infinity, forKey: .float)
                    }
                }
            }
            let repeats = [
                Repeated(nests: true, isFloatFirst: false),
                Repeated(nests: false, isFloatFirst: false),
                Repeated(nests: false, isFloatFirst: true)
            ]
            let singles = [Single(isFloat: true), Single(isFloat: false)]

            let sorting = JSON.Encoder()
            sorting.outputFormatting = .sortedKeys
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(Keyed()) } == [nil])
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(["foo": [Keyed()]]) } == [nil, 0, nil])
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(singles) } == [0])
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(Keyed()) } == Self.invalidValuePath { try JSONEncoder().encode(Keyed()) })
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(["foo": [Keyed()]]) } == Self.invalidValuePath { try JSONEncoder().encode(["foo": [Keyed()]]) })
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(singles) } == Self.invalidValuePath { try JSONEncoder().encode(singles) })
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(Keyed()) } == Self.invalidValuePath { try sorting.encode(Keyed()) })
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(singles) } == Self.invalidValuePath { try sorting.encode(singles) })
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(Unkeyed()) } == Self.invalidValuePath { try sorting.encode(Unkeyed()) })
            #expect(Self.invalidValuePath { try JSON.Encoder().encode([Unkeyed()]) } == Self.invalidValuePath { try sorting.encode([Unkeyed()]) })
            #expect(throws: EncodingError.self) {
                try JSON.Encoder().encode(Unkeyed())
            }
            for value in repeats {
                #expect(Self.invalidValuePath { try JSON.Encoder().encode(value) } == [nil])
                #expect(Self.invalidValuePath { try JSON.Encoder().encode(value) } == Self.invalidValuePath { try JSONEncoder().encode(value) })
                #expect(Self.invalidValuePath { try JSON.Encoder().encode([value]) } == Self.invalidValuePath { try sorting.encode([value]) })
            }

            let foundation = JSONEncoder()
            foundation.outputFormatting = .sortedKeys
            foundation.nonConformingFloatEncodingStrategy = .convertToString(
                positiveInfinity: "Infinity",
                negativeInfinity: "-Infinity",
                nan: "NaN"
            )
            let converting = JSON.Encoder()
            converting.nonConformingFloatEncodingStrategy = .convertToString()
            #expect(try JSON(converting.encode(Keyed())) == JSON(foundation.encode(Keyed())))
            #expect(try converting.encode(Keyed()).sorted() == foundation.encode(Keyed()).sorted())
            #expect(try converting.encode(Unkeyed()) == foundation.encode(Unkeyed()))
            #expect(try converting.encode(singles) == foundation.encode(singles))
            #expect(try converting.encode(["foo": [Unkeyed()]]) == foundation.encode(["foo": [Unkeyed()]]))
            #expect(try JSON(converting.encode(repeats)) == JSON(foundation.encode(repeats)))
            #expect(try converting.encode(repeats).sorted() == foundation.encode(repeats).sorted())

            let nullifying = JSON.Encoder()
            nullifying.nonConformingFloatEncodingStrategy = .useNull
            #expect(try JSON(nullifying.encode(Keyed())) == ["finite": 1.5, "double": .null, "float": .null])
            #expect(try Self.string(Unkeyed(), using: nullifying) == "[1.5,null,null]")
            #expect(try Self.string(singles, using: nullifying) == "[null,null]")
            #expect(try JSON(nullifying.encode(Array(repeats.dropFirst()))) == [["double": .null, "float": .null], ["double": .null, "float": .null]])
        }

        static func invalidValuePath(
            _ encode: () throws -> Data
        ) -> [Int?]? {
            do {
                _ = try encode()
                return nil
            } catch let EncodingError.invalidValue(_, context) {
                return context.codingPath.map(\.intValue)
            } catch {
                return nil
            }
        }

        @Test("Exceptional Values In Arrays Report Their Index")
        func exceptionalValuesInArraysReportTheirIndex() {
            let doubles: [Double] = [1.5, 2.5, .nan, 3.5]
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(doubles) } == [2])

            let floats: [Float] = [.infinity, 1.5]
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(floats) } == [0])

            let nested: [[Double]] = [[1.5], [2.5, -.infinity]]
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(nested) } == [1, 1])

            let keyed = KeyedValue(value: doubles)
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(keyed) } == [nil, 2])

            let single = SingleValue(value: floats)
            #expect(Self.invalidValuePath { try JSON.Encoder().encode(single) } == [0])
        }

    }

    @Suite("Encode Root URLs")
    struct URLTests {

        @Test("Encode Root URL As Plain String")
        func encodeRootURL() throws {
            let url = try #require(URL(string: "https://example.com/path?q=1"))
            let foundation = try JSONEncoder().encode(url)
            let jbird = try JSON.Encoder().encode(url)
            #expect(foundation == jbird)
            // Parity contract: URL serializes as a single JSON string, not as a
            // keyed `relative`/`base` container.
            let jsonString = String(decoding: jbird, as: UTF8.self)
            #expect(jsonString == #""https:\/\/example.com\/path?q=1""#
                || jsonString == #""https://example.com/path?q=1""#)
        }

        @Test("Encode URL Inside A Struct")
        func encodeURLInsideStruct() throws {
            struct Wrapper: Codable, Equatable {
                let url: URL
            }
            let value = try Wrapper(url: #require(URL(string: "https://upload.wikimedia.org/foo/bar.jpg")))
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode Optional URL Present And Missing")
        func encodeOptionalURL() throws {
            struct Wrapper: Codable, Equatable {
                let url: URL?
            }
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = .sortedKeys
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = .sortedKeys

            let present = Wrapper(url: URL(string: "https://example.com"))
            #expect(try foundationEncoder.encode(present) == jbirdEncoder.encode(present))

            let missing = Wrapper(url: nil)
            #expect(try foundationEncoder.encode(missing) == jbirdEncoder.encode(missing))
        }

        @Test("Encode Unkeyed URLs")
        func encodeUnkeyedURLs() throws {
            let urls = try [
                #require(URL(string: "https://a.example.com")),
                #require(URL(string: "https://b.example.com/path")),
                #require(URL(string: "https://c.example.com/x?y=z"))
            ]
            let foundation = try JSONEncoder().encode(urls)
            let jbird = try JSON.Encoder().encode(urls)
            #expect(foundation == jbird)
        }

        @Test("Encode Keyed URLs")
        func encodeKeyedURLs() throws {
            let urls = try [
                "Foo": #require(URL(string: "https://foo.example.com")),
                "Bar": #require(URL(string: "https://bar.example.com")),
                "Baz": #require(URL(string: "https://baz.example.com"))
            ]
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = .sortedKeys
            let foundation = try foundationEncoder.encode(urls)
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = .sortedKeys
            let jbird = try jbirdEncoder.encode(urls)
            #expect(foundation == jbird)
        }

        @Test("Encode Optional URLs In Containers")
        func encodeOptionalURLsInContainers() throws {
            let url = try #require(URL(string: "https://example.com/path"))
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = .sortedKeys
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = .sortedKeys

            let unkeyed: [URL?] = [url, nil]
            #expect(try foundationEncoder.encode(unkeyed) == jbirdEncoder.encode(unkeyed))
            #expect(try String(decoding: jbirdEncoder.encode(unkeyed), as: UTF8.self) == #"["https:\/\/example.com\/path",null]"#)

            let keyed = KeyedValue(value: URL?.some(url))
            #expect(try foundationEncoder.encode(keyed) == jbirdEncoder.encode(keyed))

            let single = SingleValue(value: URL?.some(url))
            #expect(try foundationEncoder.encode(single) == jbirdEncoder.encode(single))
        }

        @Test("JBird-Encoded URL Round-Trips Through Foundation Decoder")
        func jbirdToFoundationRoundTrip() throws {
            let url = try #require(URL(string: "https://en.wikipedia.org/wiki/Albert_Einstein"))
            let jbird = try JSON.Encoder().encode(url)
            let decoded = try JSONDecoder().decode(URL.self, from: jbird)
            #expect(decoded == url)
        }

        @Test("Full URL Round-Trip Through JBird Coder")
        func jbirdRoundTrip() throws {
            struct Wrapper: Codable, Equatable {
                let canonical: URL
                let mobile: URL?
            }
            let original = try Wrapper(
                canonical: #require(URL(string: "https://en.wikipedia.org/wiki/Bill_Clinton")),
                mobile: URL(string: "https://en.m.wikipedia.org/wiki/Bill_Clinton")
            )
            let encoded = try JSON.Encoder().encode(original)
            let decoded = try JSON.Decoder().decode(Wrapper.self, from: encoded)
            #expect(decoded == original)
        }

    }

    @Suite("Encode Root Decimals")
    struct DecimalTests {

        @Test("Encode Integer Decimal As JSON Number")
        func encodeIntegerDecimal() throws {
            let value = Decimal(42)
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
            // Parity contract: Decimal serializes as a JSON number, not as a
            // keyed `exponent`/`mantissa` object (which is what
            // `Decimal.encode(to:)` would produce on its own).
            #expect(String(decoding: jbird, as: UTF8.self) == "42")
        }

        @Test("Encode Fractional Decimal As JSON Number")
        func encodeFractionalDecimal() throws {
            let value = try #require(Decimal(string: "3.5"))
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            // 3.5 is exact in both Decimal and Double, so byte output matches.
            #expect(foundation == jbird)
            #expect(String(decoding: jbird, as: UTF8.self) == "3.5")
        }

        @Test("Encode Decimal Inside A Struct")
        func encodeDecimalInsideStruct() throws {
            struct Wrapper: Codable, Equatable {
                let amount: Decimal
            }
            let value = Wrapper(amount: Decimal(123))
            let foundation = try JSONEncoder().encode(value)
            let jbird = try JSON.Encoder().encode(value)
            #expect(foundation == jbird)
        }

        @Test("Encode Optional Decimal Present And Missing")
        func encodeOptionalDecimal() throws {
            struct Wrapper: Codable, Equatable {
                let amount: Decimal?
            }
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = .sortedKeys
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = .sortedKeys

            let present = Wrapper(amount: Decimal(7))
            #expect(try foundationEncoder.encode(present) == jbirdEncoder.encode(present))

            let missing = Wrapper(amount: nil)
            #expect(try foundationEncoder.encode(missing) == jbirdEncoder.encode(missing))
        }

        @Test("Encode Unkeyed Decimals")
        func encodeUnkeyedDecimals() throws {
            let decimals: [Decimal] = [Decimal(1), Decimal(2), Decimal(3)]
            let foundation = try JSONEncoder().encode(decimals)
            let jbird = try JSON.Encoder().encode(decimals)
            #expect(foundation == jbird)
        }

        @Test("Encode Keyed Decimals")
        func encodeKeyedDecimals() throws {
            let decimals: [String: Decimal] = [
                "Foo": Decimal(10),
                "Bar": Decimal(20),
                "Baz": Decimal(30)
            ]
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = .sortedKeys
            let foundation = try foundationEncoder.encode(decimals)
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = .sortedKeys
            let jbird = try jbirdEncoder.encode(decimals)
            #expect(foundation == jbird)
        }

        @Test("Encode Optional Decimals In Containers")
        func encodeOptionalDecimalsInContainers() throws {
            let decimal = try #require(Decimal(string: "2.5"))
            let foundationEncoder = JSONEncoder()
            foundationEncoder.outputFormatting = .sortedKeys
            let jbirdEncoder = JSON.Encoder()
            jbirdEncoder.outputFormatting = .sortedKeys

            let unkeyed: [Decimal?] = [decimal, nil, Decimal(7)]
            #expect(try foundationEncoder.encode(unkeyed) == jbirdEncoder.encode(unkeyed))
            #expect(try String(decoding: jbirdEncoder.encode(unkeyed), as: UTF8.self) == "[2.5,null,7]")

            let keyed = KeyedValue(value: Decimal?.some(decimal))
            #expect(try foundationEncoder.encode(keyed) == jbirdEncoder.encode(keyed))

            let single = SingleValue(value: Decimal?.some(decimal))
            #expect(try foundationEncoder.encode(single) == jbirdEncoder.encode(single))
        }

        @Test("JBird-Encoded Decimal Round-Trips Through Foundation Decoder")
        func jbirdToFoundationRoundTrip() throws {
            let decimal = try #require(Decimal(string: "1234.5"))
            let jbird = try JSON.Encoder().encode(decimal)
            let decoded = try JSONDecoder().decode(Decimal.self, from: jbird)
            #expect(decoded == decimal)
        }

        @Test("Full Decimal Round-Trip Through JBird Coder")
        func jbirdRoundTrip() throws {
            struct Wrapper: Codable, Equatable {
                let principal: Decimal
                let interest: Decimal?
            }
            let original = Wrapper(
                principal: Decimal(1000),
                interest: Decimal(string: "12.5")
            )
            let encoded = try JSON.Encoder().encode(original)
            let decoded = try JSON.Decoder().decode(Wrapper.self, from: encoded)
            #expect(decoded == original)
        }

    }

    @Suite("User Info")
    struct UserInfoTests {

        @Test("Encoder User Info Is Empty By Default")
        func defaultUserInfo() {
            let encoder = JSON.Encoder()
            #expect(encoder.userInfo.isEmpty)
        }

        @Test("Encoder User Info Round Trip")
        func userInfoRoundTrip() throws {
            let key = try #require(CodingUserInfoKey(rawValue: "testKey"))
            let encoder = JSON.Encoder()
            encoder.userInfo[key] = "testValue"
            #expect(encoder.userInfo[key] as? String == "testValue")
        }

        @Test("Encoder User Info Is Accessible During Encoding")
        func userInfoAccessibleDuringEncoding() throws {
            let key = try #require(CodingUserInfoKey(rawValue: "greeting"))

            struct Greeter: Encodable {
                let name: String
                func encode(to encoder: any Swift.Encoder) throws {
                    var container = encoder.singleValueContainer()
                    let greeting = try encoder.userInfo[#require(CodingUserInfoKey(rawValue: "greeting"))] as? String ?? ""
                    try container.encode("\(greeting) \(name)")
                }
            }

            let encoder = JSON.Encoder()
            encoder.userInfo[key] = "Hello"
            let data = try encoder.encode(Greeter(name: "World"))
            let result = try JSON.Decoder().decode(String.self, from: data)
            #expect(result == "Hello World")
        }
    }

    @Suite("Sendable")
    struct SendableTests {

        @Test("Concurrent Encoding")
        func concurrentEncoding() async throws {
            let encoder = JSON.Encoder()
            try await withThrowingTaskGroup(of: Data.self) { group in
                for i in 0..<100 {
                    group.addTask {
                        try encoder.encode(["value": i])
                    }
                }
                var results = [Data]()
                for try await result in group {
                    results.append(result)
                }
                #expect(results.count == 100)
            }
        }

        @Test("Concurrent Strategy Mutation")
        func concurrentStrategyMutation() async {
            let encoder = JSON.Encoder()
            await withTaskGroup(of: Void.self) { group in
                for _ in 0..<50 {
                    group.addTask {
                        encoder.dateEncodingStrategy = .deferredToDate
                    }
                    group.addTask {
                        encoder.dataEncodingStrategy = .base64
                    }
                    group.addTask {
                        _ = encoder.keyEncodingStrategy
                    }
                }
            }
        }
    }

    @Test("Encode Enforces Recursion Depth Limit")
    func depthLimit() throws {
        let encoder = JSON.Encoder()
        let data = try JSON.withRecursionDepthLimit(3) {
            try encoder.encode([[1, 2]])
        }
        #expect(String(decoding: data, as: UTF8.self) == "[[1,2]]")
        #expect(throws: JSON.SerializationError.depthLimitExceeded) {
            try JSON.withRecursionDepthLimit(3) {
                try encoder.encode([[[1, 2]]])
            }
        }
    }

    @Test("Encode Deeply Nested Values")
    func deeplyNestedValues() throws {
        var array = RecursiveValue.array([.number(1)])
        var object = RecursiveValue.object(["leaf": .string("value")])
        for level in 1..<40 {
            array = .array([.number(Double(level)), array, .bool(true)])
            object = .object(["k": object])
        }
        #expect(try JSON.Encoder().encode(array) == JSONEncoder().encode(array))
        #expect(try JSON.Encoder().encode(object) == JSONEncoder().encode(object))
    }

    #if !DEBUG && !os(WASI)
        @Test("Encode At Default Recursion Depth Limit")
        func defaultRecursionDepthLimit() async {
            let depth = JSON.defaultRecursionDepthLimit
            var array = RecursiveValue.array([])
            var object = RecursiveValue.object([:])
            for _ in 1..<depth {
                array = .array([array])
                object = .object(["k": object])
            }
            let expectations = [
                (array, String(repeating: "[", count: depth) + String(repeating: "]", count: depth)),
                (object, String(repeating: #"{"k":"#, count: depth - 1) + "{}" + String(repeating: "}", count: depth - 1))
            ]
            for (value, expected) in expectations {
                let encoded = await withCheckedContinuation { continuation in
                    Thread.detachNewThread {
                        let data = try? JSON.Encoder().encode(value)
                        continuation.resume(returning: data.map { String(decoding: $0, as: UTF8.self) })
                    }
                }
                #expect(encoded == expected)
            }
        }
    #endif

}
