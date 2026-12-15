// JBird
// JBirdMacrosTests.swift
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
import JBirdBuilders
import JBirdCore
import JBirdMacros
import Testing

@Suite("@JSONRepresentable Tests")
struct JSONRepresentableTests {

    @Test("@JSONRepresentable Class Support")
    func classSupport() throws {
        let model = TestSubClass(foo: nil, bar: "foo")
        let json = JSON(model)
        let decoded = try TestClass(json: json)
        #expect(decoded.foo == model.foo)
        #expect(decoded.bar == model.bar)
        #expect(json == [
            "foo": nil,
            "bar": "foo"
        ])
    }

    @Test("@JSONRepresentable Struct Support")
    func structSupport() throws {

        let model = Foo(
            fooBar: 12,
            nested: nil,
            id: "123",
            optionalWithoutAnnotation: nil,
            nilIfMissing: nil
        )
        let json = JSON(model)
        let decoded = try Foo(json: json)
        #expect(model == decoded)
        #expect(json == [
            "foo_bar": 12,
            "id": "123",
            "nilIfMissing": .null
        ])

    }

    @Suite("@JSONRepresentable Enum Support")
    struct EnumSupport {

        @Test("Basic enum decode")
        func basic() throws {
            let model = TestEnum.foo
            let json = JSON(model)
            let decoded = try TestEnum(json: json)
            #expect(model == decoded)
            #expect(json == "foo")
        }

        @Test("Enum with unlabeled value")
        func singleUnlabeledValue() throws {
            let model = TestEnum.baz(12)
            let json = JSON(model)
            let decoded = try TestEnum(json: json)
            #expect(model == decoded)
            #expect(json == ["baz": 12])
        }

        @Test("Enum with multiple unlabeled values")
        func multipleUnlabeledValue() throws {
            let model = TestEnum.corge("foo", nil)
            let json = JSON(model)
            let decoded = try TestEnum(json: json)
            #expect(model == decoded)
            #expect(json == ["corge": ["foo", nil]])
        }

        @Test("Enum with multiple unlabeled values of the same type")
        func multipleUnlabeledSameTypeValue() throws {
            let model = TestEnum.qux("foo", "bar")
            let json = JSON(model)
            let decoded = try TestEnum(json: json)
            #expect(model == decoded)
            #expect(json == ["qux": ["foo", "bar"]])
        }

        @Test("Enum with mixed label associated values")
        func mixedValues() throws {
            let model = TestEnum.quux(foo: 12, 3.4)
            let json = JSON(model)
            print(json)
            let decoded = try TestEnum(json: json)
            #expect(model == decoded)
            #expect(json == ["quux": ["foo": 12, "1": 3.4]])
        }

        @Test("Enum with multiple labeled associated values")
        func labeledValues() throws {
            let model = TestEnum.grault(foo: "bar", bar: "foo")
            let json = JSON(model)
            print(json)
            let decoded = try TestEnum(json: json)
            #expect(model == decoded)
            #expect(json == ["grault": ["foo": "bar", "bar": "foo"]])
        }

    }

    @Test("@JSONRepresentable Nesting Support")
    func nestingSupport() throws {
        let model = NestingOuter(inner: .init(name: "nesting"))
        let json = JSON(model)
        let decoded = try NestingOuter(json: json)
        #expect(model == decoded)
        #expect(json == [
            "inner": [
                "name": "nesting"
            ]
        ])
    }

    @Suite("@JSONRepresentable Noncopyable Support")
    struct NoncopyableSupport {

        @Test("Noncopyable struct round trip")
        func structRoundTrip() throws {
            let json: JSON = [
                "id": 12,
                "token": ["raw": "abc"],
                "extra": ["raw": "def"],
                "fallback": ["raw": "ghi"],
                "display_name": "foo"
            ]
            let decoded = try json.convert(into: TestNoncopyable.self)
            #expect(decoded.id == 12)
            #expect(decoded.token.raw == "abc")
            #expect(decoded.displayName == "foo")
            let encoded = JSON(decoded)
            #expect(encoded == json)
        }

        @Test("Noncopyable struct with missing optional values")
        func structMissingOptionals() throws {
            let json: JSON = [
                "id": 12,
                "token": ["raw": "abc"],
                "fallback": nil,
                "display_name": "foo"
            ]
            let decoded = try json.convert(into: TestNoncopyable.self)
            let encoded = JSON(decoded)
            #expect(encoded == json)
        }

        @Test("Noncopyable struct with a missing required value")
        func structMissingRequired() {
            let json: JSON = [
                "id": 12,
                "fallback": nil,
                "display_name": "foo"
            ]
            #expect(throws: (any Error).self) {
                _ = try json.convert(into: TestNoncopyable.self)
            }
        }

        @Test(
            "Noncopyable enum round trip",
            arguments: [
                "foo",
                ["bar": ["raw": "abc"]]
            ] as [JSON]
        )
        func enumRoundTrip(
            json: JSON
        ) throws {
            let decoded = try json.convert(into: TestNoncopyableEnum.self)
            let encoded = JSON(decoded)
            #expect(encoded == json)
        }

        #if compiler(>=6.4)
            @Test(
                "Noncopyable enum with multiple associated values round trip",
                arguments: [
                    ["baz": [["raw": "abc"], 12]],
                    ["qux": ["token": ["raw": "abc"], "count": 12]]
                ] as [JSON]
            )
            func multipleValueEnumRoundTrip(
                json: JSON
            ) throws {
                let decoded = try json.convert(into: TestNoncopyableMultipleValueEnum.self)
                let encoded = JSON(decoded)
                #expect(encoded == json)
            }

            @available(anyAppleOS 27.0, *)
            @Test("Recursive noncopyable struct round trip")
            func recursiveStructRoundTrip() throws {
                let json: JSON = [
                    "value": 1,
                    "next": ["value": 2, "children": []],
                    "children": [
                        ["value": 3, "children": []],
                        ["value": 4, "next": ["value": 5, "children": []], "children": []]
                    ]
                ]
                let decoded = try json.convert(into: TestNoncopyableNode.self)
                #expect(decoded.value == 1)
                #expect(decoded.children.count == 2)
                #expect(decoded.children[1].value == 4)
                let encoded = JSON(decoded)
                #expect(encoded == json)
            }

            @available(anyAppleOS 27.0, *)
            @Test("Recursive noncopyable struct with a missing required value")
            func recursiveStructMissingRequired() {
                let json: JSON = [
                    "value": 1,
                    "next": ["value": 2],
                    "children": []
                ]
                #expect(throws: (any Error).self) {
                    _ = try json.convert(into: TestNoncopyableNode.self)
                }
            }
        #endif

    }
}

@JSONRepresentable
struct TestNoncopyableToken: ~Copyable {

    let raw: String

}

@JSONRepresentable
struct TestNoncopyable: ~Copyable {

    let id: Int

    let token: TestNoncopyableToken

    let extra: TestNoncopyableToken?

    @OmitIfNil(false)
    let fallback: TestNoncopyableToken?

    @JSONKey(.snakeCase)
    let displayName: String

}

@JSONRepresentable
enum TestNoncopyableEnum: ~Copyable {

    case foo
    case bar(TestNoncopyableToken)

}

#if compiler(>=6.4)
    @JSONRepresentable
    enum TestNoncopyableMultipleValueEnum: ~Copyable {

        case baz(TestNoncopyableToken, Int)
        case qux(token: TestNoncopyableToken, count: Int)

    }

    @available(anyAppleOS 27.0, *)
    @JSONRepresentable
    struct TestNoncopyableNode: ~Copyable {

        let value: Int

        let next: UniqueBox<TestNoncopyableNode>?

        let children: UniqueArray<TestNoncopyableNode>

    }
#endif

@JSONRepresentable
struct Foo: Equatable {

    init(
        fooBar: Int?,
        nested: TestNested?,
        id: String,
        optionalWithoutAnnotation: Int?,
        nilIfMissing: Double?
    ) {
        self.fooBar = fooBar
        self.nested = nested
        self.id = id
        self.optionalWithoutAnnotation = optionalWithoutAnnotation
        self.nilIfMissing = nilIfMissing
    }

    @JSONKey(.snakeCase)
    let fooBar: Int?

    @OmitIfNil
    let nested: TestNested?

    let id: String

    let optionalWithoutAnnotation: Int?

    @OmitIfNil(false)
    let nilIfMissing: Double?

}

@JSONRepresentable
struct TestNested: Equatable {

    let name: String

}

@JSONRepresentable
enum TestEnum: Equatable {

    case foo, bar
    case baz(Int)
    case qux(String, String?)
    case quux(foo: Int, Double)
    case corge(String, Int?)
    case grault(foo: String?, bar: String)
    case taco([Int])
    case burrito([String: String])

}

@JSONRepresentable
class TestClass {

    init(foo: Int?, bar: String) {
        self.foo = foo
        self.bar = bar
    }

    @OmitIfNil(false)
    let foo: Int?

    let bar: String

}

final class TestSubClass: TestClass {}

@JSONRepresentable
struct NestingOuter: Equatable {

    let inner: NestingInner

    init(inner: NestingInner) {
        self.inner = inner
    }

    @JSONRepresentable
    final class NestingInner: Equatable {

        let name: String

        init(name: String) {
            self.name = name
        }

        static func == (lhs: NestingInner, rhs: NestingInner) -> Bool {
            lhs.name == rhs.name
        }

    }

}
