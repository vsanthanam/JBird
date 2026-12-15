// JBird
// JSONRepresentableTests.swift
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
import JBirdCore
import Testing

@Suite("JSONRepresentable Tests")
struct JSONRepresentableTests {

    @Suite("JSON Conformance Tests")
    struct JSONTests {

        @Test("JSON JSON Value")
        func jsonJSONValue() {
            let value = JSON.string("Hello, World!")
            let json = value.jsonValue
            #expect(value == json)
        }

        @Test("JSON Convert")
        func jsonConvert() throws {
            let json = JSON.string("Hello, World!")
            let value = try json.convert(into: JSON.self)
            #expect(json == value)
        }

    }

    @Suite("Bool Conformance Tests")
    struct BoolTests {

        @Test("True Bool JSON Value")
        func trueJSONValue() {
            let bool = true
            let json = bool.jsonValue
            #expect(json == .bool(true))
        }

        @Test("True Bool Convert")
        func trueConvert() throws {
            let json = JSON.bool(true)
            let bool = try json.convert(into: Bool.self)
            #expect(bool == true)
        }

        @Test("False Bool JSON Value")
        func falseJSONValue() {
            let bool = false
            let json = bool.jsonValue
            #expect(json == .bool(false))
        }

        @Test("False Bool Convert")
        func falseConvert() throws {
            let json = JSON.bool(false)
            let bool = try json.convert(into: Bool.self)
            #expect(bool == false)
        }

    }

    @Suite("Int Conformance Tests")
    struct IntTests {

        @Test("Int JSON Value")
        func intJSONValue() {
            let int = 21
            let json = int.jsonValue
            #expect(json == .number(21))
        }

        @Test("Int Convert")
        func intConvert() throws {
            let json = JSON.number(21)
            let int = try json.convert(into: Int.self)
            #expect(int == 21)
        }

        @Test("Int As Double Convert")
        func intDecodeAasDouble() throws {
            let json = JSON.number(21)
            let double = try json.convert(into: Double.self)
            #expect(double == 21.0)
        }

    }

    @Suite("Double Conformance Tests")
    struct DoubleTests {

        @Test("Double JSON Value")
        func doubleJSONValue() {
            let double = 2.1
            let json = double.jsonValue
            #expect(json == .number(2.1))
        }

        @Test("Double Convert")
        func doubleConvert() throws {
            let json = JSON.number(2.1)
            let double = try json.convert(into: Double.self)
            #expect(double == 2.1)
        }

        @Test("Double Decode As Int")
        func doubleDecodeAsInt() throws {
            let json = JSON.number(4.0)
            let int = try json.convert(into: Int.self)
            #expect(int == 4)
        }

        @Test("Double Decode As Int Fails For Fractional Values")
        func doubleDecodeAsIntFractionalFailure() {
            let json = JSON.number(4.1)
            #expect(throws: JSON.OperationError.illegalIntegerConversion) {
                _ = try json.convert(into: Int.self)
            }
        }

    }

    @Suite("Number Conformance Tests")
    struct NumberTests {

        @Test("Int Number JSON Value")
        func intJSONValue() {
            let number = JSON.Number(21)
            let json = number.jsonValue
            #expect(json == .number(21))
        }

        @Test("Int Number Convert")
        func intConvert() throws {
            let json = JSON.number(21)
            let number = try json.convert(into: JSON.Number.self)
            #expect(number == .init(21))
        }

        @Test("Double Number JSON Value")
        func doubleJSONValue() {
            let number = JSON.Number(2.1)
            let json = number.jsonValue
            #expect(json == .number(2.1))
        }

        @Test("Double Number Convert")
        func doubleConvert() throws {
            let json = JSON.number(2.1)
            let number = try json.convert(into: JSON.Number.self)
            #expect(number == .init(2.1))
        }

    }

    @Suite("String Conformance Tests")
    struct StringTests {

        @Test("String JSON Value")
        func stringJSONValue() {
            let string = "foo"
            let json = string.jsonValue
            #expect(json == .string("foo"))
        }

        @Test("String Convert")
        func stringConvert() throws {
            let json = JSON.string("bar")
            let string = try json.convert(into: String.self)
            #expect(string == "bar")
        }

    }

    @Suite("Substring Conformance Tests")
    struct SubstringTests {

        @Test("Substring JSON Value")
        func substringJSONValue() {
            let base = "foobarbaz"
            let substring = base.dropFirst(3).dropLast(3)
            let json = substring.jsonValue
            #expect(json == .string("bar"))
        }

        @Test("Substring Convert")
        func substringConvert() throws {
            let json = JSON.string("bar")
            let substring = try json.convert(into: Substring.self)
            #expect(substring == "bar")
            #expect(String(substring) == "bar")
        }

        @Test("Empty Substring Convert")
        func emptySubstringConvert() throws {
            let json = JSON.string("")
            let substring = try json.convert(into: Substring.self)
            #expect(substring.isEmpty)
        }

        @Test("Substring Round Trip")
        func substringRoundTrip() throws {
            let original: Substring = "héllo, wörld 🌍"
            let json = original.jsonValue
            let decoded = try json.convert(into: Substring.self)
            #expect(decoded == original)
        }

        @Test("Substring Convert Fails For Non-String JSON")
        func substringConvertFailsForNonString() {
            #expect(throws: JSON.OperationError.illegalStringConversion) {
                _ = try JSON.number(1).convert(into: Substring.self)
            }
        }

    }

    @Suite("UTF8View Conformance Tests")
    struct UTF8ViewTests {

        @Test("UTF8View JSON Value")
        func utf8ViewJSONValue() {
            let json = "foo".utf8.jsonValue
            #expect(json == .string("foo"))
        }

        @Test("UTF8View Convert")
        func utf8ViewConvert() throws {
            let json = JSON.string("bar")
            let view = try json.convert(into: String.UTF8View.self)
            #expect(String(view) == "bar")
            #expect(Array(view) == Array("bar".utf8))
        }

        @Test("UTF8View Round Trip")
        func utf8ViewRoundTrip() throws {
            let original = "héllo, wörld 🌍"
            let json = original.utf8.jsonValue
            let decoded = try json.convert(into: String.UTF8View.self)
            #expect(String(decoded) == original)
            #expect(Array(decoded) == Array(original.utf8))
        }

        @Test("UTF8View Convert Fails For Non-String JSON")
        func utf8ViewConvertFailsForNonString() {
            #expect(throws: JSON.OperationError.illegalStringConversion) {
                _ = try JSON.bool(true).convert(into: String.UTF8View.self)
            }
        }

    }

    @Suite("UTF16View Conformance Tests")
    struct UTF16ViewTests {

        @Test("UTF16View JSON Value")
        func utf16ViewJSONValue() {
            let json = "foo".utf16.jsonValue
            #expect(json == .string("foo"))
        }

        @Test("UTF16View Convert")
        func utf16ViewConvert() throws {
            let json = JSON.string("bar")
            let view = try json.convert(into: String.UTF16View.self)
            #expect(String(view) == "bar")
            #expect(Array(view) == Array("bar".utf16))
        }

        @Test("UTF16View Round Trip")
        func utf16ViewRoundTrip() throws {
            let original = "héllo, wörld 🌍"
            let json = original.utf16.jsonValue
            let decoded = try json.convert(into: String.UTF16View.self)
            #expect(String(decoded) == original)
            #expect(Array(decoded) == Array(original.utf16))
        }

        @Test("UTF16View Convert Fails For Non-String JSON")
        func utf16ViewConvertFailsForNonString() {
            #expect(throws: JSON.OperationError.illegalStringConversion) {
                _ = try JSON.null.convert(into: String.UTF16View.self)
            }
        }

    }

    @Suite("UTF8Span Conformance Tests")
    struct UTF8SpanTests {

        #if compiler(>=6.4)
            @available(anyAppleOS 26.0, *)
            @Test("UTF8Span JSON Value")
            func utf8SpanJSONValue() {
                let text = "héllo, wörld 🌍"
                let span = text.utf8Span
                let json = span.jsonValue
                let converted = JSON(span)
                #expect(json == .string("héllo, wörld 🌍"))
                #expect(converted == .string("héllo, wörld 🌍"))
            }
        #else
            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("UTF8Span JSON Value")
            func utf8SpanJSONValue() {
                let text = "héllo, wörld 🌍"
                let span = text.utf8Span
                let json = span.jsonValue
                let converted = JSON(span)
                #expect(json == .string("héllo, wörld 🌍"))
                #expect(converted == .string("héllo, wörld 🌍"))
            }
        #endif

    }

    @Suite("Span Conformance Tests")
    struct SpanTests {

        #if compiler(>=6.4)
            @available(anyAppleOS 26.0, *)
            @Test("Span JSON Value")
            func spanJSONValue() {
                let values = [1, 2, 3]
                let span = values.span
                let json = span.jsonValue
                let converted = JSON(span)
                #expect(json == [1, 2, 3])
                #expect(converted == [1, 2, 3])
            }

            @available(anyAppleOS 26.0, *)
            @Test("Empty Span JSON Value")
            func emptySpanJSONValue() {
                let values: [String] = []
                let span = values.span
                let json = span.jsonValue
                #expect(json == .array([]))
            }

            @available(anyAppleOS 26.0, *)
            @Test("Extracted Span JSON Value")
            func extractedSpanJSONValue() {
                let values = ["a", "b", "c", "d"]
                let span = values.span.extracting(1 ..< 3)
                let json = span.jsonValue
                #expect(json == ["b", "c"])
            }

            @available(anyAppleOS 26.0, *)
            @Test("Nested Span JSON Value")
            func nestedSpanJSONValue() {
                let values: [[Int?]] = [[1, nil], [], [2]]
                let span = values.span
                let json = span.jsonValue
                #expect(json == [[1, nil], [], [2]])
            }

            @available(anyAppleOS 26.0, *)
            @Test("Noncopyable Span JSON Value")
            func noncopyableSpanJSONValue() {
                let values: InlineArray<2, NoncopyableValue> = [NoncopyableValue(raw: "a"), NoncopyableValue(raw: "b")]
                let span = values.span
                let json = span.jsonValue
                let converted = JSON(span)
                #expect(json == ["a", "b"])
                #expect(converted == ["a", "b"])
            }
        #else
            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Span JSON Value")
            func spanJSONValue() {
                let values = [1, 2, 3]
                let span = values.span
                let json = span.jsonValue
                let converted = JSON(span)
                #expect(json == [1, 2, 3])
                #expect(converted == [1, 2, 3])
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Empty Span JSON Value")
            func emptySpanJSONValue() {
                let values: [String] = []
                let span = values.span
                let json = span.jsonValue
                #expect(json == .array([]))
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Extracted Span JSON Value")
            func extractedSpanJSONValue() {
                let values = ["a", "b", "c", "d"]
                let span = values.span.extracting(1 ..< 3)
                let json = span.jsonValue
                #expect(json == ["b", "c"])
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Nested Span JSON Value")
            func nestedSpanJSONValue() {
                let values: [[Int?]] = [[1, nil], [], [2]]
                let span = values.span
                let json = span.jsonValue
                #expect(json == [[1, nil], [], [2]])
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Noncopyable Span JSON Value")
            func noncopyableSpanJSONValue() {
                let values: InlineArray<2, NoncopyableValue> = [NoncopyableValue(raw: "a"), NoncopyableValue(raw: "b")]
                let span = values.span
                let json = span.jsonValue
                let converted = JSON(span)
                #expect(json == ["a", "b"])
                #expect(converted == ["a", "b"])
            }
        #endif

    }

    @Suite("Array Conformance Tests")
    struct ArrayTests {

        @Test("Array JSON Value")
        func arrayJSONValue() {
            let array = ["foo", "bar"]
            let json = array.jsonValue
            #expect(json == .array([.string("foo"), .string("bar")]))
        }

        @Test("Array Convert")
        func arrayConvert() throws {
            let json = JSON.array([.string("foo"), .string("bar")])
            let array = try json.convert(into: [String].self)
            #expect(array == ["foo", "bar"])
        }

    }

    @Suite("ArraySlice Conformance Tests")
    struct ArraySliceTests {

        @Test("ArraySlice JSON Value")
        func arraySliceJSONValue() {
            let array = ["foo", "bar", "baz", "qux"]
            let slice = array[1 ..< 3]
            let json = slice.jsonValue
            let converted = JSON(slice)
            #expect(json == .array([.string("bar"), .string("baz")]))
            #expect(converted == .array([.string("bar"), .string("baz")]))
        }

        @Test("Empty ArraySlice JSON Value")
        func emptyArraySliceJSONValue() {
            let array = ["foo", "bar"]
            let slice = array[2...]
            let json = slice.jsonValue
            #expect(json == .array([]))
        }

        @Test("Nested ArraySlice JSON Value")
        func nestedArraySliceJSONValue() {
            let array = [[1, 2], [3, 4], [5, 6]]
            let slice = [array[0][1...], array[2][..<1]][...]
            let json = slice.jsonValue
            #expect(json == .array([.array([2]), .array([5])]))
        }

        @Test("ArraySlice Convert")
        func arraySliceConvert() throws {
            let json = JSON.array([.string("foo"), .string("bar")])
            let slice = try json.convert(into: ArraySlice<String>.self)
            #expect(slice == ["foo", "bar"])
            #expect(slice.startIndex == 0)
        }

        @Test("Empty ArraySlice Convert")
        func emptyArraySliceConvert() throws {
            let json = JSON.array([])
            let slice = try json.convert(into: ArraySlice<String>.self)
            #expect(slice.isEmpty)
        }

        @Test("Nested ArraySlice Convert")
        func nestedArraySliceConvert() throws {
            let json = JSON.array([.array([1, 2]), .array([]), .array([3])])
            let slice = try json.convert(into: ArraySlice<ArraySlice<Int>>.self)
            #expect(slice == [[1, 2], [], [3]])
        }

        @Test("ArraySlice Round Trip")
        func arraySliceRoundTrip() throws {
            let array = [0.5, 1.5, 2.5, 3.5]
            let original = array.dropFirst()
            let json = original.jsonValue
            let decoded = try json.convert(into: ArraySlice<Double>.self)
            #expect(decoded == [1.5, 2.5, 3.5])
        }

        @Test("ArraySlice Convert Fails For Non-Array JSON")
        func arraySliceConvertNonArray() {
            let json = JSON.string("foo")
            #expect(throws: JSON.OperationError.illegalArrayConversion) {
                _ = try json.convert(into: ArraySlice<String>.self)
            }
        }

        @Test("ArraySlice Convert Fails For Mismatched Element Type")
        func arraySliceConvertMismatchedElement() {
            let json = JSON.array([1, .string("foo"), 3])
            #expect(throws: JSON.OperationError.illegalNumberConversion) {
                _ = try json.convert(into: ArraySlice<Int>.self)
            }
        }

    }

    @Suite("ContiguousArray Conformance Tests")
    struct ContiguousArrayTests {

        @Test("ContiguousArray JSON Value")
        func contiguousArrayJSONValue() {
            let array: ContiguousArray = ["foo", "bar"]
            let json = array.jsonValue
            let converted = JSON(array)
            #expect(json == .array([.string("foo"), .string("bar")]))
            #expect(converted == .array([.string("foo"), .string("bar")]))
        }

        @Test("Empty ContiguousArray JSON Value")
        func emptyContiguousArrayJSONValue() {
            let array = ContiguousArray<String>()
            let json = array.jsonValue
            #expect(json == .array([]))
        }

        @Test("Nested ContiguousArray JSON Value")
        func nestedContiguousArrayJSONValue() {
            let array: ContiguousArray<ContiguousArray<Int>> = [[1, 2], [], [3]]
            let json = array.jsonValue
            #expect(json == .array([.array([1, 2]), .array([]), .array([3])]))
        }

        @Test("ContiguousArray Convert")
        func contiguousArrayConvert() throws {
            let json = JSON.array([.string("foo"), .string("bar")])
            let array = try json.convert(into: ContiguousArray<String>.self)
            #expect(array == ["foo", "bar"])
        }

        @Test("Empty ContiguousArray Convert")
        func emptyContiguousArrayConvert() throws {
            let json = JSON.array([])
            let array = try json.convert(into: ContiguousArray<String>.self)
            #expect(array.isEmpty)
        }

        @Test("Nested ContiguousArray Convert")
        func nestedContiguousArrayConvert() throws {
            let json = JSON.array([.array([1, 2]), .array([]), .array([3])])
            let array = try json.convert(into: ContiguousArray<ContiguousArray<Int>>.self)
            #expect(array == [[1, 2], [], [3]])
        }

        @Test("ContiguousArray Round Trip")
        func contiguousArrayRoundTrip() throws {
            let original: ContiguousArray = [1.5, 2.5, 3.5]
            let json = original.jsonValue
            let decoded = try json.convert(into: ContiguousArray<Double>.self)
            #expect(decoded == original)
        }

        @Test("ContiguousArray Convert Fails For Non-Array JSON")
        func contiguousArrayConvertNonArray() {
            let json = JSON.string("foo")
            #expect(throws: JSON.OperationError.illegalArrayConversion) {
                _ = try json.convert(into: ContiguousArray<String>.self)
            }
        }

        @Test("ContiguousArray Convert Fails For Mismatched Element Type")
        func contiguousArrayConvertMismatchedElement() {
            let json = JSON.array([1, .string("foo"), 3])
            #expect(throws: JSON.OperationError.illegalNumberConversion) {
                _ = try json.convert(into: ContiguousArray<Int>.self)
            }
        }

    }

    @Suite("InlineArray Conformance Tests")
    struct InlineArrayTests {

        #if compiler(>=6.4)
            @available(anyAppleOS 26.0, *)
            @Test("InlineArray JSON Value")
            func inlineArrayJSONValue() {
                let array: InlineArray<3, String> = ["foo", "bar", "baz"]
                let json = array.jsonValue
                #expect(json == .array([.string("foo"), .string("bar"), .string("baz")]))
            }

            @available(anyAppleOS 26.0, *)
            @Test("Empty InlineArray JSON Value")
            func emptyInlineArrayJSONValue() {
                let array: InlineArray<0, Int> = []
                let json = array.jsonValue
                #expect(json == .array([]))
            }

            @available(anyAppleOS 26.0, *)
            @Test("Nested InlineArray JSON Value")
            func nestedInlineArrayJSONValue() {
                let array: InlineArray<2, InlineArray<2, Int>> = [[1, 2], [3, 4]]
                let json = array.jsonValue
                #expect(json == .array([.array([1, 2]), .array([3, 4])]))
            }

            @available(anyAppleOS 26.0, *)
            @Test("InlineArray Convert")
            func inlineArrayConvert() throws {
                let json = JSON.array([.string("foo"), .string("bar"), .string("baz")])
                let array = try json.convert(into: InlineArray<3, String>.self)
                #expect(array.count == 3)
                #expect(array[0] == "foo")
                #expect(array[1] == "bar")
                #expect(array[2] == "baz")
            }

            @available(anyAppleOS 26.0, *)
            @Test("Empty InlineArray Convert")
            func emptyInlineArrayConvert() throws {
                let json = JSON.array([])
                let array = try json.convert(into: InlineArray<0, Int>.self)
                #expect(array.count == 0)
            }

            @available(anyAppleOS 26.0, *)
            @Test("Nested InlineArray Convert")
            func nestedInlineArrayConvert() throws {
                let json = JSON.array([.array([1, 2]), .array([3, 4])])
                let array = try json.convert(into: InlineArray<2, InlineArray<2, Int>>.self)
                #expect(array[0][0] == 1)
                #expect(array[0][1] == 2)
                #expect(array[1][0] == 3)
                #expect(array[1][1] == 4)
            }

            @available(anyAppleOS 26.0, *)
            @Test("InlineArray Round Trip")
            func inlineArrayRoundTrip() throws {
                let original: InlineArray<4, Double> = [1.5, 2.5, 3.5, 4.5]
                let json = JSON(original)
                let restored = try json.convert(into: InlineArray<4, Double>.self)
                for index in original.indices {
                    #expect(restored[index] == original[index])
                }
            }

            @available(anyAppleOS 26.0, *)
            @Test("InlineArray Convert Fails With Too Few Elements")
            func inlineArrayConvertTooFew() {
                let json = JSON.array([.string("foo"), .string("bar")])
                #expect(throws: JSON.OperationError.illegalCollectionConversion) {
                    _ = try json.convert(into: InlineArray<3, String>.self)
                }
            }

            @available(anyAppleOS 26.0, *)
            @Test("InlineArray Convert Fails With Too Many Elements")
            func inlineArrayConvertTooMany() {
                let json = JSON.array([.string("foo"), .string("bar"), .string("baz")])
                #expect(throws: JSON.OperationError.illegalCollectionConversion) {
                    _ = try json.convert(into: InlineArray<2, String>.self)
                }
            }

            @available(anyAppleOS 26.0, *)
            @Test("InlineArray Convert Fails For Non-Array JSON")
            func inlineArrayConvertNonArray() {
                let json = JSON.string("foo")
                #expect(throws: JSON.OperationError.illegalArrayConversion) {
                    _ = try json.convert(into: InlineArray<1, String>.self)
                }
            }

            @available(anyAppleOS 26.0, *)
            @Test("InlineArray Convert Fails For Mismatched Element Type")
            func inlineArrayConvertElementFailure() {
                let json = JSON.array([.number(1), .string("two"), .number(3)])
                #expect(throws: JSON.OperationError.illegalNumberConversion) {
                    _ = try json.convert(into: InlineArray<3, Int>.self)
                }
            }

            @available(anyAppleOS 26.0, *)
            @Test("Noncopyable InlineArray JSON Value")
            func noncopyableInlineArrayJSONValue() {
                let array = InlineArray<2, NoncopyableValue> { index in
                    NoncopyableValue(raw: index == 0 ? "foo" : "bar")
                }
                let json = array.jsonValue
                #expect(json == .array([.string("foo"), .string("bar")]))
            }

            @available(anyAppleOS 26.0, *)
            @Test("Noncopyable InlineArray Convert")
            func noncopyableInlineArrayConvert() throws {
                let json = JSON.array([.string("foo"), .string("bar")])
                let array = try json.convert(into: InlineArray<2, NoncopyableValue>.self)
                #expect(array[0].raw == "foo")
                #expect(array[1].raw == "bar")
            }

            @available(anyAppleOS 26.0, *)
            @Test("Noncopyable InlineArray Convert Fails With Too Few Elements")
            func noncopyableInlineArrayConvertTooFew() {
                let json = JSON.array([.string("foo"), .string("bar")])
                #expect(throws: JSON.OperationError.illegalCollectionConversion) {
                    _ = try json.convert(into: InlineArray<3, NoncopyableValue>.self)
                }
            }

            @available(anyAppleOS 26.0, *)
            @Test("Noncopyable InlineArray Convert Fails For Mismatched Element Type")
            func noncopyableInlineArrayConvertElementFailure() {
                let json = JSON.array([.string("foo"), .number(2), .string("baz")])
                #expect(throws: JSON.OperationError.illegalStringConversion) {
                    _ = try json.convert(into: InlineArray<3, NoncopyableValue>.self)
                }
            }
        #else
            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("InlineArray JSON Value")
            func inlineArrayJSONValue() {
                let array: InlineArray<3, String> = ["foo", "bar", "baz"]
                let json = array.jsonValue
                #expect(json == .array([.string("foo"), .string("bar"), .string("baz")]))
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Empty InlineArray JSON Value")
            func emptyInlineArrayJSONValue() {
                let array: InlineArray<0, Int> = []
                let json = array.jsonValue
                #expect(json == .array([]))
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Nested InlineArray JSON Value")
            func nestedInlineArrayJSONValue() {
                let array: InlineArray<2, InlineArray<2, Int>> = [[1, 2], [3, 4]]
                let json = array.jsonValue
                #expect(json == .array([.array([1, 2]), .array([3, 4])]))
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("InlineArray Convert")
            func inlineArrayConvert() throws {
                let json = JSON.array([.string("foo"), .string("bar"), .string("baz")])
                let array = try json.convert(into: InlineArray<3, String>.self)
                #expect(array.count == 3)
                #expect(array[0] == "foo")
                #expect(array[1] == "bar")
                #expect(array[2] == "baz")
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Empty InlineArray Convert")
            func emptyInlineArrayConvert() throws {
                let json = JSON.array([])
                let array = try json.convert(into: InlineArray<0, Int>.self)
                #expect(array.count == 0)
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Nested InlineArray Convert")
            func nestedInlineArrayConvert() throws {
                let json = JSON.array([.array([1, 2]), .array([3, 4])])
                let array = try json.convert(into: InlineArray<2, InlineArray<2, Int>>.self)
                #expect(array[0][0] == 1)
                #expect(array[0][1] == 2)
                #expect(array[1][0] == 3)
                #expect(array[1][1] == 4)
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("InlineArray Round Trip")
            func inlineArrayRoundTrip() throws {
                let original: InlineArray<4, Double> = [1.5, 2.5, 3.5, 4.5]
                let json = JSON(original)
                let restored = try json.convert(into: InlineArray<4, Double>.self)
                for index in original.indices {
                    #expect(restored[index] == original[index])
                }
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("InlineArray Convert Fails With Too Few Elements")
            func inlineArrayConvertTooFew() {
                let json = JSON.array([.string("foo"), .string("bar")])
                #expect(throws: JSON.OperationError.illegalCollectionConversion) {
                    _ = try json.convert(into: InlineArray<3, String>.self)
                }
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("InlineArray Convert Fails With Too Many Elements")
            func inlineArrayConvertTooMany() {
                let json = JSON.array([.string("foo"), .string("bar"), .string("baz")])
                #expect(throws: JSON.OperationError.illegalCollectionConversion) {
                    _ = try json.convert(into: InlineArray<2, String>.self)
                }
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("InlineArray Convert Fails For Non-Array JSON")
            func inlineArrayConvertNonArray() {
                let json = JSON.string("foo")
                #expect(throws: JSON.OperationError.illegalArrayConversion) {
                    _ = try json.convert(into: InlineArray<1, String>.self)
                }
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("InlineArray Convert Fails For Mismatched Element Type")
            func inlineArrayConvertElementFailure() {
                let json = JSON.array([.number(1), .string("two"), .number(3)])
                #expect(throws: JSON.OperationError.illegalNumberConversion) {
                    _ = try json.convert(into: InlineArray<3, Int>.self)
                }
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Noncopyable InlineArray JSON Value")
            func noncopyableInlineArrayJSONValue() {
                let array = InlineArray<2, NoncopyableValue> { index in
                    NoncopyableValue(raw: index == 0 ? "foo" : "bar")
                }
                let json = array.jsonValue
                #expect(json == .array([.string("foo"), .string("bar")]))
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Noncopyable InlineArray Convert")
            func noncopyableInlineArrayConvert() throws {
                let json = JSON.array([.string("foo"), .string("bar")])
                let array = try json.convert(into: InlineArray<2, NoncopyableValue>.self)
                #expect(array[0].raw == "foo")
                #expect(array[1].raw == "bar")
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Noncopyable InlineArray Convert Fails With Too Few Elements")
            func noncopyableInlineArrayConvertTooFew() {
                let json = JSON.array([.string("foo"), .string("bar")])
                #expect(throws: JSON.OperationError.illegalCollectionConversion) {
                    _ = try json.convert(into: InlineArray<3, NoncopyableValue>.self)
                }
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Noncopyable InlineArray Convert Fails For Mismatched Element Type")
            func noncopyableInlineArrayConvertElementFailure() {
                let json = JSON.array([.string("foo"), .number(2), .string("baz")])
                #expect(throws: JSON.OperationError.illegalStringConversion) {
                    _ = try json.convert(into: InlineArray<3, NoncopyableValue>.self)
                }
            }
        #endif

    }

    #if compiler(>=6.4)
        @Suite("UniqueArray Conformance Tests")
        struct UniqueArrayTests {

            @available(anyAppleOS 27.0, *)
            @Test("UniqueArray JSON Value")
            func uniqueArrayJSONValue() {
                let array = UniqueArray(copying: ["foo", "bar"])
                let json = array.jsonValue
                let converted = JSON(array)
                #expect(json == .array([.string("foo"), .string("bar")]))
                #expect(converted == .array([.string("foo"), .string("bar")]))
            }

            @available(anyAppleOS 27.0, *)
            @Test("Empty UniqueArray JSON Value")
            func emptyUniqueArrayJSONValue() {
                let array = UniqueArray<String>()
                let json = array.jsonValue
                #expect(json == .array([]))
            }

            @available(anyAppleOS 27.0, *)
            @Test("Nested UniqueArray JSON Value")
            func nestedUniqueArrayJSONValue() {
                var array = UniqueArray<UniqueArray<Int>>()
                array.append(UniqueArray(copying: [1, 2]))
                array.append(UniqueArray())
                array.append(UniqueArray(copying: [3]))
                let json = array.jsonValue
                #expect(json == .array([.array([1, 2]), .array([]), .array([3])]))
            }

            @available(anyAppleOS 27.0, *)
            @Test("UniqueArray Convert")
            func uniqueArrayConvert() throws {
                let json = JSON.array([.string("foo"), .string("bar")])
                let array = try json.convert(into: UniqueArray<String>.self)
                #expect(array.count == 2)
                #expect(array[0] == "foo")
                #expect(array[1] == "bar")
            }

            @available(anyAppleOS 27.0, *)
            @Test("Empty UniqueArray Convert")
            func emptyUniqueArrayConvert() throws {
                let json = JSON.array([])
                let array = try json.convert(into: UniqueArray<String>.self)
                #expect(array.count == 0)
            }

            @available(anyAppleOS 27.0, *)
            @Test("Nested UniqueArray Convert")
            func nestedUniqueArrayConvert() throws {
                let json = JSON.array([.array([1, 2]), .array([]), .array([3])])
                let array = try json.convert(into: UniqueArray<UniqueArray<Int>>.self)
                #expect(array.count == 3)
                #expect(array[0].count == 2)
                #expect(array[0][0] == 1)
                #expect(array[0][1] == 2)
                #expect(array[1].count == 0)
                #expect(array[2].count == 1)
                #expect(array[2][0] == 3)
            }

            @available(anyAppleOS 27.0, *)
            @Test("UniqueArray Round Trip")
            func uniqueArrayRoundTrip() throws {
                let original = UniqueArray(copying: [1.5, 2.5, 3.5])
                let json = original.jsonValue
                let decoded = try json.convert(into: UniqueArray<Double>.self)
                #expect(decoded.count == 3)
                #expect(decoded[0] == 1.5)
                #expect(decoded[1] == 2.5)
                #expect(decoded[2] == 3.5)
            }

            @available(anyAppleOS 27.0, *)
            @Test("UniqueArray Convert Fails For Non-Array JSON")
            func uniqueArrayConvertNonArray() {
                let json = JSON.string("foo")
                #expect(throws: JSON.OperationError.illegalArrayConversion) {
                    _ = try json.convert(into: UniqueArray<String>.self)
                }
            }

            @available(anyAppleOS 27.0, *)
            @Test("UniqueArray Convert Fails For Mismatched Element Type")
            func uniqueArrayConvertMismatchedElement() {
                let json = JSON.array([1, .string("foo"), 3])
                #expect(throws: JSON.OperationError.illegalNumberConversion) {
                    _ = try json.convert(into: UniqueArray<Int>.self)
                }
            }

            @available(anyAppleOS 27.0, *)
            @Test("Noncopyable UniqueArray JSON Value")
            func noncopyableUniqueArrayJSONValue() {
                var array = UniqueArray<NoncopyableValue>()
                array.append(NoncopyableValue(raw: "foo"))
                array.append(NoncopyableValue(raw: "bar"))
                let json = array.jsonValue
                let converted = JSON(array)
                #expect(json == .array([.string("foo"), .string("bar")]))
                #expect(converted == .array([.string("foo"), .string("bar")]))
            }

            @available(anyAppleOS 27.0, *)
            @Test("Noncopyable UniqueArray Convert")
            func noncopyableUniqueArrayConvert() throws {
                let json = JSON.array([.string("foo"), .string("bar")])
                let array = try json.convert(into: UniqueArray<NoncopyableValue>.self)
                #expect(array.count == 2)
                #expect(array[0].raw == "foo")
                #expect(array[1].raw == "bar")
            }

            @available(anyAppleOS 27.0, *)
            @Test("Noncopyable UniqueArray Convert Fails For Mismatched Element Type")
            func noncopyableUniqueArrayConvertMismatchedElement() {
                let json = JSON.array([.string("foo"), 2])
                #expect(throws: JSON.OperationError.illegalStringConversion) {
                    _ = try json.convert(into: UniqueArray<NoncopyableValue>.self)
                }
            }

        }
    #endif

    @Suite("Dictionary Conformance Tests")
    struct DictionaryTests {

        enum CustomKey: String, JSONKeyRepresentable {
            case foo
            case bar
        }

        @Test("Dictionary JSON Value")
        func dictionaryJSONValue() {
            let dictionary = [CustomKey.foo: true, CustomKey.bar: false]
            let json = dictionary.jsonValue
            #expect(json == .object(["foo": .bool(true), "bar": .bool(false)]))
        }

        @Test("Dictionary Convert")
        func dictionaryConvert() throws {
            let json = JSON.object(["foo": .bool(true), "bar": .bool(false)])
            let dictionary = try json.convert(into: [CustomKey: Bool].self)
            #expect(dictionary == [.foo: true, .bar: false])
        }

    }

    @Suite("RawRepresentable Conformance Tests")
    struct RawRepresentableTests {

        enum Test: String, JSONRepresentable {
            case foo
            case bar
        }

        @Test("RawRepresentable JSON Value")
        func rawRepresentableJSONValue() {
            let foo = Test.foo.jsonValue
            let bar = Test.bar.jsonValue
            #expect(foo == .string("foo"))
            #expect(bar == .string("bar"))
        }

        @Test("RawRepresentable Convert")
        func rawRepresentableConvert() throws {
            let fooJson = JSON.string("foo")
            let barJson = JSON.string("bar")
            let foo = try Test(json: fooJson)
            let bar = try Test(json: barJson)
            #expect(foo == .foo)
            #expect(bar == .bar)
            #expect(throws: JSON.OperationError.invalidRawRepresentable) {
                _ = try Test(json: "baz")
            }
        }

    }

    @Suite("Noncopyable Conformance Tests")
    struct NoncopyableTests {

        @Test("Noncopyable JSON Value")
        func noncopyableJSONValue() {
            let value = NoncopyableValue(raw: "foo")
            let json = value.jsonValue
            let converted = JSON(value)
            #expect(json == .string("foo"))
            #expect(converted == .string("foo"))
        }

        @Test("Noncopyable Convert")
        func noncopyableConvert() throws {
            let json = JSON.string("foo")
            let value = try json.convert(into: NoncopyableValue.self)
            #expect(value.raw == "foo")
        }

        @Test("Noncopyable Convert Fails For Non-String JSON")
        func noncopyableConvertFailsForNonString() {
            #expect(throws: JSON.OperationError.illegalStringConversion) {
                _ = try JSON.number(1).convert(into: NoncopyableValue.self)
            }
        }

        @Test("Noncopyable Number JSON Value")
        func noncopyableNumberJSONValue() {
            let value = NoncopyableNumber(raw: 42)
            let json = value.jsonValue
            #expect(json == 42)
        }

        @Test("Noncopyable Number Convert")
        func noncopyableNumberConvert() throws {
            let json: JSON = 42
            let value = try json.convert(into: NoncopyableNumber.self)
            #expect(value.raw == 42)
            #expect(throws: JSON.OperationError.illegalNumberConversion) {
                _ = try JSON.string("foo").convert(into: NoncopyableNumber.self)
            }
        }

    }

    @Suite("Optional Conformance Tests")
    struct OptionalTests {

        @Test("Some JSON Value")
        func someJSONValue() {
            let some: Int? = 42
            let json = some.jsonValue
            #expect(json == 42)
        }

        @Test("Some Convert")
        func someConvert() throws {
            let json: JSON = 42
            let optional = try json.convert(into: Int?.self)
            #expect(optional == 42)
        }

        @Test("None JSON Value")
        func noneJSONValue() {
            let none: Int? = nil
            let json = none.jsonValue
            #expect(json == .null)
        }

        @Test("None Convert")
        func noneConvert() throws {
            let json: JSON = .null
            let optional = try json.convert(into: Int?.self)
            #expect(optional == nil)
        }

        @Test("Noncopyable Some JSON Value")
        func noncopyableSomeJSONValue() {
            let some: NoncopyableValue? = NoncopyableValue(raw: "foo")
            let json = some.jsonValue
            #expect(json == "foo")
        }

        @Test("Noncopyable Some Convert")
        func noncopyableSomeConvert() throws {
            let json: JSON = "foo"
            let optional = try json.convert(into: NoncopyableValue?.self)
            let converted = optional.jsonValue
            #expect(converted == "foo")
        }

        @Test("Noncopyable None JSON Value")
        func noncopyableNoneJSONValue() {
            let none: NoncopyableValue? = nil
            let json = none.jsonValue
            #expect(json == .null)
        }

        @Test("Noncopyable None Convert")
        func noncopyableNoneConvert() throws {
            let json: JSON = .null
            let optional = try json.convert(into: NoncopyableValue?.self)
            let isNone = optional == nil
            #expect(isNone)
        }

        #if compiler(>=6.4)
            @available(anyAppleOS 26.0, *)
            @Test("Nonescapable Some JSON Value")
            func nonescapableSomeJSONValue() {
                let text = "foo"
                let some: UTF8Span? = text.utf8Span
                let json = some.jsonValue
                #expect(json == "foo")
            }

            @available(anyAppleOS 26.0, *)
            @Test("Nonescapable None JSON Value")
            func nonescapableNoneJSONValue() {
                let none: UTF8Span? = nil
                let json = none.jsonValue
                #expect(json == .null)
            }
        #else
            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Nonescapable Some JSON Value")
            func nonescapableSomeJSONValue() {
                let text = "foo"
                let some: UTF8Span? = text.utf8Span
                let json = some.jsonValue
                #expect(json == "foo")
            }

            @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
            @Test("Nonescapable None JSON Value")
            func nonescapableNoneJSONValue() {
                let none: UTF8Span? = nil
                let json = none.jsonValue
                #expect(json == .null)
            }
        #endif

    }

    #if compiler(>=6.4)
        @Suite("UniqueBox Conformance Tests")
        struct UniqueBoxTests {

            @available(anyAppleOS 27.0, *)
            @Test("UniqueBox JSON Value")
            func uniqueBoxJSONValue() {
                let box = UniqueBox("foo")
                let json = box.jsonValue
                let converted = JSON(box)
                #expect(json == .string("foo"))
                #expect(converted == .string("foo"))
            }

            @available(anyAppleOS 27.0, *)
            @Test("UniqueBox Convert")
            func uniqueBoxConvert() throws {
                let json = JSON.string("foo")
                let box = try json.convert(into: UniqueBox<String>.self)
                #expect(box.value == "foo")
            }

            @available(anyAppleOS 27.0, *)
            @Test("Nested UniqueBox JSON Value")
            func nestedUniqueBoxJSONValue() {
                let box = UniqueBox(UniqueBox([1, 2]))
                let json = box.jsonValue
                #expect(json == .array([1, 2]))
            }

            @available(anyAppleOS 27.0, *)
            @Test("Nested UniqueBox Convert")
            func nestedUniqueBoxConvert() throws {
                let json = JSON.array([1, 2])
                let box = try json.convert(into: UniqueBox<UniqueBox<[Int]>>.self)
                #expect(box.value.value == [1, 2])
            }

            @available(anyAppleOS 27.0, *)
            @Test("UniqueBox Round Trip")
            func uniqueBoxRoundTrip() throws {
                let original = UniqueBox(["foo": 1.5, "bar": 2.5])
                let json = original.jsonValue
                let decoded = try json.convert(into: UniqueBox<[String: Double]>.self)
                #expect(decoded.value == ["foo": 1.5, "bar": 2.5])
            }

            @available(anyAppleOS 27.0, *)
            @Test("UniqueBox Convert Fails For Mismatched Type")
            func uniqueBoxConvertMismatchedType() {
                let json = JSON.string("foo")
                #expect(throws: JSON.OperationError.illegalNumberConversion) {
                    _ = try json.convert(into: UniqueBox<Int>.self)
                }
            }

            @available(anyAppleOS 27.0, *)
            @Test("Optional UniqueBox JSON Value")
            func optionalUniqueBoxJSONValue() {
                let some: UniqueBox<Int>? = UniqueBox(1)
                let none: UniqueBox<Int>? = nil
                let someJSON = some.jsonValue
                let noneJSON = none.jsonValue
                #expect(someJSON == 1)
                #expect(noneJSON == .null)
            }

            @available(anyAppleOS 27.0, *)
            @Test("Optional UniqueBox Convert")
            func optionalUniqueBoxConvert() throws {
                let some = try JSON.number(1).convert(into: UniqueBox<Int>?.self)
                let none = try JSON.null.convert(into: UniqueBox<Int>?.self)
                let someJSON = some.jsonValue
                let isNone = none == nil
                #expect(someJSON == 1)
                #expect(isNone)
            }

            @available(anyAppleOS 27.0, *)
            @Test("Noncopyable UniqueBox JSON Value")
            func noncopyableUniqueBoxJSONValue() {
                let box = UniqueBox(NoncopyableValue(raw: "foo"))
                let json = box.jsonValue
                let converted = JSON(box)
                #expect(json == .string("foo"))
                #expect(converted == .string("foo"))
            }

            @available(anyAppleOS 27.0, *)
            @Test("Noncopyable UniqueBox Convert")
            func noncopyableUniqueBoxConvert() throws {
                let json = JSON.string("foo")
                let box = try json.convert(into: UniqueBox<NoncopyableValue>.self)
                #expect(box.value.raw == "foo")
            }

            @available(anyAppleOS 27.0, *)
            @Test("Noncopyable UniqueBox Convert Fails For Mismatched Type")
            func noncopyableUniqueBoxConvertMismatchedType() {
                let json = JSON.number(1)
                #expect(throws: JSON.OperationError.illegalStringConversion) {
                    _ = try json.convert(into: UniqueBox<NoncopyableValue>.self)
                }
            }

            @available(anyAppleOS 27.0, *)
            @Test("Recursive UniqueBox Round Trip")
            func recursiveUniqueBoxRoundTrip() throws {
                let list = NoncopyableNode(value: 1, next: UniqueBox(NoncopyableNode(value: 2, next: nil)))
                let json = list.jsonValue
                #expect(json == ["value": 1, "next": ["value": 2, "next": nil]])
                let decoded = try json.convert(into: NoncopyableNode.self)
                let encoded = decoded.jsonValue
                #expect(decoded.value == 1)
                #expect(encoded == json)
            }

        }
    #endif

    @Suite("Set Conformance Tests")
    struct SetTests {

        @Test("Set JSON Value")
        func arrayJSONValue() {
            let set: Set = ["foo", "bar"]
            let json = set.jsonValue
            #expect(json == .array([.string("foo"), .string("bar")]) || json == .array([.string("bar"), .string("foo")]))
        }

        @Test("Set Convert")
        func setConvert() throws {
            let json = JSON.array([.string("foo"), .string("bar")])
            let set = try json.convert(into: Set<String>.self)
            #expect(set == ["foo", "bar"])
        }

    }

    @Suite("URL Conformance Tests")
    struct URLConformance {

        @Test("URL JSON Value")
        func urlJSONValue() throws {
            let url = try #require(URL(string: "https://example.com"))
            let json = url.jsonValue
            #expect(json == .string("https://example.com"))
        }

        @Test("URL Convert")
        func urlConvert() throws {
            let json = JSON.string("https://example.com")
            let url = try json.convert(into: URL.self)
            let expected = try #require(URL(string: "https://example.com"))
            #expect(url == expected)
        }

        @Test("Illegal URL Convert")
        func illegalUrlConvert() throws {
            let json = JSON.string("")
            #expect(throws: JSON.OperationError.urlDecodingFailure("")) {
                _ = try json.convert(into: URL.self)
            }
        }

    }

    @Suite("UUID Conformance Tests")
    struct UUIDConformance {

        @Test("UUID JSON Value")
        func uuidJSONValue() throws {
            let uuid = try #require(UUID(uuidString: "E621E1F8-C36C-495A-93FC-0C247A3E6E5F"))
            let json = uuid.jsonValue
            #expect(json == .string("E621E1F8-C36C-495A-93FC-0C247A3E6E5F"))
        }

        @Test("UUID Convert")
        func uuidConvert() throws {
            let json = JSON.string("E621E1F8-C36C-495A-93FC-0C247A3E6E5F")
            let uuid = try json.convert(into: UUID.self)
            let expected = try #require(UUID(uuidString: "E621E1F8-C36C-495A-93FC-0C247A3E6E5F"))
            #expect(uuid == expected)
        }

        @Test("Illegal UUID Convert")
        func illegalUuidConvert() throws {
            let json = JSON.string("E6218-C-4A-C-0C243EF")
            #expect(throws: JSON.OperationError.uuidDecodingFailure("E6218-C-4A-C-0C243EF")) {
                _ = try json.convert(into: UUID.self)
            }
        }

    }

    @Suite("Int8 Conformance Tests")
    struct Int8Tests {

        @Test("Int8 JSON Value")
        func int8JSONValue() {
            let int: Int8 = 21
            let json = int.jsonValue
            #expect(json == .number(21))
        }

        @Test("Int8 Convert")
        func int8Convert() throws {
            let json = JSON.number(21)
            let int = try json.convert(into: Int8.self)
            #expect(int == 21)
        }

    }

    @Suite("Int16 Conformance Tests")
    struct Int16Tests {

        @Test("Int16 JSON Value")
        func int16JSONValue() {
            let int: Int16 = 21
            let json = int.jsonValue
            #expect(json == .number(21))
        }

        @Test("Int16 Convert")
        func int16Convert() throws {
            let json = JSON.number(21)
            let int = try json.convert(into: Int16.self)
            #expect(int == 21)
        }

    }

    @Suite("Int32 Conformance Tests")
    struct Int32Tests {

        @Test("Int32 JSON Value")
        func int32JSONValue() {
            let int: Int32 = 21
            let json = int.jsonValue
            #expect(json == .number(21))
        }

        @Test("Int32 Convert")
        func int32Convert() throws {
            let json = JSON.number(21)
            let int = try json.convert(into: Int32.self)
            #expect(int == 21)
        }

    }

    @Suite("Int64 Conformance Tests")
    struct Int64Tests {

        @Test("Int64 JSON Value")
        func int64JSONValue() {
            let int: Int64 = 21
            let json = int.jsonValue
            #expect(json == .number(21))
        }

        @Test("Int64 Convert")
        func int64Convert() throws {
            let json = JSON.number(21)
            let int = try json.convert(into: Int64.self)
            #expect(int == 21)
        }

    }

    @Suite("UInt Conformance Tests")
    struct UIntTests {

        @Test("UInt JSON Value")
        func uintJSONValue() {
            let int: UInt = 21
            let json = int.jsonValue
            #expect(json == .number(21))
        }

        @Test("UInt Convert")
        func uintConvert() throws {
            let json = JSON.number(21)
            let int = try json.convert(into: UInt.self)
            #expect(int == 21)
        }

    }

    @Suite("UInt8 Conformance Tests")
    struct UInt8Tests {

        @Test("UInt8 JSON Value")
        func uint8JSONValue() {
            let int: UInt8 = 21
            let json = int.jsonValue
            #expect(json == .number(21))
        }

        @Test("UInt Convert")
        func uint9Convert() throws {
            let json = JSON.number(21)
            let int = try json.convert(into: UInt8.self)
            #expect(int == 21)
        }

    }

    @Suite("UInt16 Conformance Tests")
    struct UInt16Tests {

        @Test("UInt JSON Value")
        func uint16JSONValue() {
            let int: UInt16 = 21
            let json = int.jsonValue
            #expect(json == .number(21))
        }

        @Test("UInt Convert")
        func uint16Convert() throws {
            let json = JSON.number(21)
            let int = try json.convert(into: UInt16.self)
            #expect(int == 21)
        }

    }

    @Suite("UInt32 Conformance Tests")
    struct UInt32Tests {

        @Test("UInt32 JSON Value")
        func uint32JSONValue() {
            let int: UInt32 = 21
            let json = int.jsonValue
            #expect(json == .number(21))
        }

        @Test("UInt Convert")
        func uint32Convert() throws {
            let json = JSON.number(21)
            let int = try json.convert(into: UInt32.self)
            #expect(int == 21)
        }

    }

    @Suite("UInt64 Conformance Tests")
    struct UInt64Tests {

        @Test("UInt JSON Value")
        func uint64JSONValue() {
            let int: UInt64 = 21
            let json = int.jsonValue
            #expect(json == .number(21))
        }

        @Test("UInt64 Convert")
        func uint64Convert() throws {
            let json = JSON.number(21)
            let int = try json.convert(into: UInt64.self)
            #expect(int == 21)
        }

    }

    @Suite("Float Conformance Tests")
    struct FloatTests {

        @Test("Float JSON Value")
        func doubleJSONValue() {
            let float: Float = 0.5
            let json = float.jsonValue
            #expect(json == .number(0.5))
        }

        @Test("Float Convert")
        func floatConvert() throws {
            let json = JSON.number(0.5)
            let float = try json.convert(into: Float.self)
            #expect(float == 0.5)
        }

    }

    @Suite("Decimal Conformance Tests")
    struct DecimalTests {

        @Test("Decimal Whole JSON Value")
        func decimalWholeJSONValue() {
            let decimal: Decimal = 21
            let json = decimal.jsonValue
            #expect(json == .number(21))
        }

        @Test("Decimal Whole Convert")
        func decimalWholeConvert() throws {
            let json = JSON.number(21)
            let decimal = try json.convert(into: Decimal.self)
            #expect(decimal == 21)
        }

        @Test("Decimal Float JSON Value")
        func decimalFloatJSONValue() {
            let decimal: Decimal = 2.1
            let json = decimal.jsonValue
            #expect(json == .number(2.1))
        }

        @Test("Decimal Float Convert")
        func decimalFloatConvert() throws {
            let json = JSON.number(2.1)
            let decimal = try json.convert(into: Decimal.self)
            #expect(decimal == 2.1)
        }
    }
}

struct NoncopyableValue: ~Copyable, JSONConvertible, JSONInitializable {

    init(raw: String) {
        self.raw = raw
    }

    init(json: JSON) throws {
        raw = try json.stringValue
    }

    let raw: String

    var jsonValue: JSON {
        .string(raw)
    }

}

#if compiler(>=6.4)
    @available(anyAppleOS 27.0, *)
    struct NoncopyableNode: ~Copyable, JSONConvertible, JSONInitializable {

        init(value: Int, next: consuming UniqueBox<NoncopyableNode>?) {
            self.value = value
            self.next = next
        }

        init(json: JSON) throws {
            let value: Int = try json.value(forSubscript: "value").convert()
            let next: UniqueBox<NoncopyableNode>? = try json.value(forSubscript: "next").convert()
            self.value = value
            self.next = next
        }

        let value: Int

        let next: UniqueBox<NoncopyableNode>?

        var jsonValue: JSON {
            ["value": JSON(value), "next": JSON(next)]
        }

    }
#endif
