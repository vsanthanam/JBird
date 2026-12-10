// JBird
// PrimitiveArrayDecodingTests.swift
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

@Suite("Primitive Array Decoding Tests")
struct PrimitiveArrayDecodingTests {

    struct Keyed<Element>: Codable, Equatable where Element: Codable & Equatable {
        let values: [Element]
        let optional: [Element]?
    }

    struct Single<Element>: Decodable, Equatable where Element: Codable & Equatable {

        let values: [Element]

        init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            values = try container.decode([Element].self)
        }

    }

    struct Failure: Equatable {
        let kind: String
        let path: [String]
        let description: String
    }

    static func failure(
        _ body: () throws -> Void
    ) -> Failure? {
        do {
            try body()
            return nil
        } catch let DecodingError.typeMismatch(_, context) {
            return Failure(
                kind: "typeMismatch",
                path: context.codingPath.map(\.stringValue),
                description: context.debugDescription
            )
        } catch let DecodingError.valueNotFound(_, context) {
            return Failure(
                kind: "valueNotFound",
                path: context.codingPath.map(\.stringValue),
                description: context.debugDescription
            )
        } catch let DecodingError.keyNotFound(_, context) {
            return Failure(
                kind: "keyNotFound",
                path: context.codingPath.map(\.stringValue),
                description: context.debugDescription
            )
        } catch let DecodingError.dataCorrupted(context) {
            return Failure(
                kind: "dataCorrupted",
                path: context.codingPath.map(\.stringValue),
                description: context.debugDescription
            )
        } catch {
            return Failure(
                kind: "other",
                path: [],
                description: String(describing: error)
            )
        }
    }

    static func expectDecodes<Element>(
        _ elements: [Element],
        sourceLocation: SourceLocation = #_sourceLocation
    ) throws where Element: Codable & Equatable {
        let decoder = JSON.Decoder()
        let root = try JSONEncoder().encode(elements)
        let foundation = try JSONDecoder().decode([Element].self, from: root)
        #expect(foundation == elements, sourceLocation: sourceLocation)
        #expect(try decoder.decode([Element].self, from: root) == elements, sourceLocation: sourceLocation)
        #expect(try decoder.decode(Values<Element>.self, from: root).values == elements, sourceLocation: sourceLocation)
        #expect(try decoder.decode(Single<Element>.self, from: root).values == elements, sourceLocation: sourceLocation)
        let nested = [elements, [], elements]
        let nestedData = try JSONEncoder().encode(nested)
        #expect(try decoder.decode([[Element]].self, from: nestedData) == nested, sourceLocation: sourceLocation)
        let keyed = Keyed(values: elements, optional: elements)
        let keyedData = try JSONEncoder().encode(keyed)
        #expect(try decoder.decode(Keyed<Element>.self, from: keyedData) == keyed, sourceLocation: sourceLocation)
    }

    static func expectMatchingFailure<Element>(
        _ type: Element.Type,
        payload: String,
        kind: String,
        path: [String],
        sourceLocation: SourceLocation = #_sourceLocation
    ) where Element: Codable & Equatable {
        let data = Data(payload.utf8)
        let array = failure {
            _ = try JSON.Decoder().decode([Element].self, from: data)
        }
        let container = failure {
            _ = try JSON.Decoder().decode(Values<Element>.self, from: data)
        }
        #expect(array != nil, sourceLocation: sourceLocation)
        #expect(array == container, sourceLocation: sourceLocation)
        #expect(array?.kind == kind, sourceLocation: sourceLocation)
        #expect(array?.path == path, sourceLocation: sourceLocation)
    }

    @Suite("Decode Values")
    struct DecodeValues {

        @Test("Decode Strings")
        func decodeStrings() throws {
            try PrimitiveArrayDecodingTests.expectDecodes(["foo", "", "bar\n\"baz\"", "🐦"])
        }

        @Test("Decode Bools")
        func decodeBools() throws {
            try PrimitiveArrayDecodingTests.expectDecodes([true, false, true])
        }

        @Test("Decode Floating Point Values")
        func decodeFloatingPointValues() throws {
            try PrimitiveArrayDecodingTests.expectDecodes([3.14159, -0.1234, 0, 1e100, 5e-324] as [Double])
            try PrimitiveArrayDecodingTests.expectDecodes([1.5, -2.25, 0, 16_777_216] as [Float])
        }

        @Test("Decode Signed Integers")
        func decodeSignedIntegers() throws {
            try PrimitiveArrayDecodingTests.expectDecodes([Int.min, -1, 0, 1, Int.max])
            try PrimitiveArrayDecodingTests.expectDecodes([Int8.min, -1, 0, 1, Int8.max])
            try PrimitiveArrayDecodingTests.expectDecodes([Int16.min, -1, 0, 1, Int16.max])
            try PrimitiveArrayDecodingTests.expectDecodes([Int32.min, -1, 0, 1, Int32.max])
            try PrimitiveArrayDecodingTests.expectDecodes([Int64.min, -1, 0, 1, Int64.max])
        }

        @Test("Decode Unsigned Integers")
        func decodeUnsignedIntegers() throws {
            try PrimitiveArrayDecodingTests.expectDecodes([UInt.min, 1, UInt.max])
            try PrimitiveArrayDecodingTests.expectDecodes([UInt8.min, 1, UInt8.max])
            try PrimitiveArrayDecodingTests.expectDecodes([UInt16.min, 1, UInt16.max])
            try PrimitiveArrayDecodingTests.expectDecodes([UInt32.min, 1, UInt32.max])
            try PrimitiveArrayDecodingTests.expectDecodes([UInt64.min, 1, UInt64.max])
        }

        @Test("Decode Empty Arrays")
        func decodeEmptyArrays() throws {
            try PrimitiveArrayDecodingTests.expectDecodes([String]())
            try PrimitiveArrayDecodingTests.expectDecodes([Int]())
            try PrimitiveArrayDecodingTests.expectDecodes([Double]())
            try PrimitiveArrayDecodingTests.expectDecodes([Bool]())
        }

        @Test("Decode Large Array")
        func decodeLargeArray() throws {
            try PrimitiveArrayDecodingTests.expectDecodes(Array(-5000 ... 5000))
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
        }

        @Test("Decode Optional Arrays")
        func decodeOptionalArrays() throws {
            let missing = Data(#"{"values": [1, 2]}"#.utf8)
            let null = Data(#"{"values": [1, 2], "optional": null}"#.utf8)
            let present = Data(#"{"values": [1, 2], "optional": [3]}"#.utf8)
            #expect(try JSON.Decoder().decode(Keyed<Int>.self, from: missing) == Keyed(values: [1, 2], optional: nil))
            #expect(try JSON.Decoder().decode(Keyed<Int>.self, from: null) == Keyed(values: [1, 2], optional: nil))
            #expect(try JSON.Decoder().decode(Keyed<Int>.self, from: present) == Keyed(values: [1, 2], optional: [3]))
        }

    }

    @Suite("Decode Non Conforming Float Values")
    struct DecodeNonConformingFloatValues {

        @Test("Convert From String")
        func convertFromString() throws {
            let decoder = JSON.Decoder()
            decoder.nonConformingFloatDecodingStrategy = .convertFromString(positiveInfinity: "Infinity", negativeInfinity: "-Infinity", nan: "NaN")
            let data = Data(#"[1.5, "Infinity", "-Infinity", "NaN"]"#.utf8)
            let doubles = try decoder.decode([Double].self, from: data)
            #expect(doubles.count == 4)
            #expect(doubles[0] == 1.5)
            #expect(doubles[1] == .infinity)
            #expect(doubles[2] == -.infinity)
            #expect(doubles[3].isNaN)
            let floats = try decoder.decode([Float].self, from: data)
            #expect(floats.count == 4)
            #expect(floats[0] == 1.5)
            #expect(floats[1] == .infinity)
            #expect(floats[2] == -.infinity)
            #expect(floats[3].isNaN)
            let keyed = Data(#"{"values": [1.5, "NaN"], "optional": ["Infinity"]}"#.utf8)
            let decoded = try decoder.decode(Keyed<Double>.self, from: keyed)
            #expect(decoded.values[0] == 1.5)
            #expect(decoded.values[1].isNaN)
            #expect(decoded.optional == [.infinity])
        }

        @Test("Throw")
        func `throw`() {
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                Double.self,
                payload: #"[1.5, "Infinity"]"#,
                kind: "typeMismatch",
                path: ["1"]
            )
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                Float.self,
                payload: #"[1.5, 2.5, "NaN"]"#,
                kind: "typeMismatch",
                path: ["2"]
            )
        }

    }

    @Suite("Decode Failures")
    struct DecodeFailures {

        @Test("Element Type Mismatch")
        func elementTypeMismatch() {
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                Int.self,
                payload: #"[1, "two", 3]"#,
                kind: "typeMismatch",
                path: ["1"]
            )
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                String.self,
                payload: #"["one", "two", 3]"#,
                kind: "typeMismatch",
                path: ["2"]
            )
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                Bool.self,
                payload: "[1, true]",
                kind: "typeMismatch",
                path: ["0"]
            )
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                Double.self,
                payload: "[1.5, true]",
                kind: "typeMismatch",
                path: ["1"]
            )
        }

        @Test("Null Element")
        func nullElement() {
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                Int.self,
                payload: "[1, null]",
                kind: "typeMismatch",
                path: ["1"]
            )
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                String.self,
                payload: #"[null, "one"]"#,
                kind: "typeMismatch",
                path: ["0"]
            )
        }

        @Test("Number Does Not Fit")
        func numberDoesNotFit() {
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                Int8.self,
                payload: "[1, 300]",
                kind: "dataCorrupted",
                path: ["1"]
            )
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                UInt.self,
                payload: "[1, 2, -3]",
                kind: "dataCorrupted",
                path: ["2"]
            )
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                Int.self,
                payload: "[1.5]",
                kind: "dataCorrupted",
                path: ["0"]
            )
        }

        @Test("Not An Array")
        func notAnArray() {
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                Int.self,
                payload: #"{"values": [1, 2]}"#,
                kind: "typeMismatch",
                path: []
            )
            PrimitiveArrayDecodingTests.expectMatchingFailure(
                String.self,
                payload: #""one""#,
                kind: "typeMismatch",
                path: []
            )
        }

        @Test("Nested Coding Path")
        func nestedCodingPath() {
            let keyed = Data(#"{"values": [1, "two"]}"#.utf8)
            let keyedFailure = PrimitiveArrayDecodingTests.failure {
                _ = try JSON.Decoder().decode(Keyed<Int>.self, from: keyed)
            }
            #expect(keyedFailure?.kind == "typeMismatch")
            #expect(keyedFailure?.path == ["values", "1"])
            let unkeyed = Data(#"[[1], [2, "three"]]"#.utf8)
            let unkeyedFailure = PrimitiveArrayDecodingTests.failure {
                _ = try JSON.Decoder().decode([[Int]].self, from: unkeyed)
            }
            #expect(unkeyedFailure?.kind == "typeMismatch")
            #expect(unkeyedFailure?.path == ["1", "1"])
            let single = Data(#"[1, 2, "three"]"#.utf8)
            let singleFailure = PrimitiveArrayDecodingTests.failure {
                _ = try JSON.Decoder().decode(Single<Int>.self, from: single)
            }
            #expect(singleFailure?.kind == "typeMismatch")
            #expect(singleFailure?.path == ["2"])
        }

    }

}
