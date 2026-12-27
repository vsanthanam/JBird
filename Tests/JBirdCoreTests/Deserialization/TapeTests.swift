// JBird
// TapeTests.swift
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

@Suite("Tape Tests")
struct TapeTests {

    private typealias Node = JSON.Tape.Node

    private func withTape<T>(
        of document: String,
        options: JSON.DeserializationOptions = [.fragmentsAllowed],
        maxDepth: Int = 0,
        _ body: (borrowing JSON.Tape) throws -> T
    ) throws -> T {
        try withTape(
            of: Array(document.utf8),
            options: options,
            maxDepth: maxDepth,
            body
        )
    }

    private func withTape<T>(
        of bytes: [UInt8],
        options: JSON.DeserializationOptions = [.fragmentsAllowed],
        maxDepth: Int = 0,
        _ body: (borrowing JSON.Tape) throws -> T
    ) throws -> T {
        try bytes.withUnsafeBufferPointer { buffer in
            let tape = try JSON.Tape.read(
                buffer.baseAddress!,
                buffer.count,
                options,
                maxDepth
            )
            return try body(tape)
        }
    }

    @Test("A container is followed by its children and knows where it ends")
    func layout() throws {
        try withTape(of: #"{"a":[1,[true,null],"x"],"b":{},"c":[]}"#) { tape in
            let nodes = tape.nodes
            let count = tape.count
            let kinds = (0..<count).map { nodes[$0].kind }
            let first = tape.string(nodes[1])
            let last = tape.string(nodes[7])
            #expect(kinds == [
                Node.object,
                Node.string, Node.array, Node.int, Node.array, Node.true, Node.null, Node.string,
                Node.string, Node.object,
                Node.string, Node.array
            ])
            #expect(nodes[0].length == 3)
            #expect(nodes[0].end == count)
            #expect(nodes[2].length == 3)
            #expect(nodes[2].end == 8)
            #expect(nodes[4].length == 2)
            #expect(nodes[4].end == 7)
            #expect(nodes[9].length == 0)
            #expect(nodes[9].end == 10)
            #expect(nodes[11].length == 0)
            #expect(nodes[11].end == 12)
            #expect(first == "a")
            #expect(last == "x")
        }
    }

    @Test("A fragment is one node", arguments: ["null", "true", "false", "12", #""text""#, "[]", "{}"])
    func fragment(_ document: String) throws {
        try withTape(of: document) { tape in
            let count = tape.count
            let value = try tape.json(at: 0)
            #expect(count == 1)
            #expect(try value == JSON.value(for: document, options: [.fragmentsAllowed]))
        }
    }

    @Test("Numbers that fit are in their nodes")
    func numbers() throws {
        try withTape(of: "[0,-7,9223372036854775807,-9223372036854775808,9223372036854775808,18446744073709551615,1.5,-2.5e-3,1e2,-0,18446744073709551616,1e400]") { tape in
            let nodes = tape.nodes
            #expect(nodes[1].kind == Node.int)
            #expect(nodes[1].integer == 0)
            #expect(nodes[2].kind == Node.int)
            #expect(nodes[2].integer == -7)
            #expect(nodes[3].integer == Int64.max)
            #expect(nodes[4].kind == Node.int)
            #expect(nodes[4].integer == Int64.min)
            #expect(nodes[5].kind == Node.uint)
            #expect(nodes[5].magnitude == 9_223_372_036_854_775_808)
            #expect(nodes[6].kind == Node.wide)
            #expect(nodes[7].kind == Node.decimal)
            #expect(nodes[7].magnitude == 15)
            #expect(nodes[7].exponent == -1)
            #expect(!nodes[7].isNegative)
            #expect(nodes[7].double == 1.5)
            #expect(nodes[8].kind == Node.decimal)
            #expect(nodes[8].magnitude == 25)
            #expect(nodes[8].exponent == -4)
            #expect(nodes[8].isNegative)
            #expect(nodes[8].double == -2.5e-3)
            #expect(nodes[9].kind == Node.decimal)
            #expect(nodes[9].double == 100)
            #expect(nodes[10].kind == Node.wide)
            #expect(nodes[11].kind == Node.wide)
            #expect(nodes[12].kind == Node.decimal)
            #expect(nodes[12].double == nil)
            #expect(nodes[1].double == 0)
            #expect(nodes[5].double == 9_223_372_036_854_775_808)
            #expect(nodes[6].double == nil)
            #expect(nodes[10].double == nil)
            for index in 1..<tape.count {
                let number = JSON.number(tape.number(nodes[index]))
                let value = try tape.json(at: index)
                #expect(nodes[index].isNumber)
                #expect(number == value)
            }
        }
    }

    @Test("Numbers that come one after another are read the same way with any spacing", arguments: [
        "[1,2,3]", "[1, 2, 3]", "[1 ,2 , 3]", "[1,  2,\n3]", "[ 1,2,3 ]", "[-1,-2.5,3e1]", "[1, -2, 3.5, \"x\", 4, 5]", "[[1,2],[3,4], [5, 6]]", #"{"a":1,"b":2}"#, "[1,2", "[1, 2,", "[1,,2]", "[1, ,2]", "[1,2,]", "[1,-]", "[1,2.]", "[1 2]", "[01,2]", "[1,02]"
    ])
    func numberRuns(_ document: String) throws {
        let data = Data(document.utf8)
        for options: JSON.DeserializationOptions in [.default, [.requireMinified], [.fragmentsAllowed, .omitNullValues]] {
            let expected = Result { try JSON.value(for: data, options: options) }
            let spaced = Result { try JSON.value(for: Data(document.replacingOccurrences(of: ",", with: " , ").utf8), options: options) }
            if !options.contains(.requireMinified),
               case let .success(value) = expected {
                #expect(try spaced.get() == value)
            }
            if case let .success(value) = expected,
               case let .array(elements) = value,
               !document.contains("[[") {
                #expect(elements.count == document.split(separator: ",").count)
            }
        }
        #expect(throws: JSON.DeserializationError.self) {
            try JSON.value(for: "[1, 2]", options: [.requireMinified])
        }
        #expect(try JSON.value(for: "[1,2]", options: [.requireMinified]) == [1, 2])
    }

    @Test("A string with escapes is kept without them")
    func escapes() throws {
        try withTape(of: #"["a\nb","\u00e9\ud83d\ude00","plain","\\\"\/\b\f\r\t",""]"#) { tape in
            let nodes = tape.nodes
            let strings = (1...5).map { tape.string(nodes[$0]) }
            #expect(strings == ["a\nb", "\u{e9}\u{1F600}", "plain", "\\\"/\u{8}\u{c}\r\t", ""])
            #expect(nodes[2].isWideText)
            #expect(!nodes[3].isWideText)
            #expect(nodes[5].length == 0)
            try tape.verifyText()
        }
    }

    @Test("Escapes are read the same way with any number of bytes between them, and after them")
    func escapeRuns() throws {
        for first in 0...20 {
            for second in [0, 1, 7, 8, 9, 15, 16, 17, 33] {
                for tail in [0, 1, 3, 7, 8, 15, 16, 17] {
                    let head = String(repeating: "a", count: first)
                    let middle = String(repeating: "b", count: second)
                    let rest = String(repeating: "c", count: tail)
                    let document = #"[""# + head + #"\u00e9"# + middle + #"\n\uD83D\uDE00\t"# + rest + #""]"#
                    try withTape(of: document) { tape in
                        #expect(tape.string(tape.nodes[1]) == head + "\u{e9}" + middle + "\n\u{1F600}\t" + rest)
                        #expect(tape.nodes[1].isWideText)
                        #expect(!tape.nodes[1].isUnverifiedText)
                    }
                    try withTape(of: String(document.dropFirst().dropLast())) { tape in
                        #expect(tape.string(tape.nodes[0]) == head + "\u{e9}" + middle + "\n\u{1F600}\t" + rest)
                    }
                }
            }
        }
    }

    @Test("The digits of an escape are read the same way together and one at a time", arguments: [
        (#""\u0041""#, "A", nil),
        (#""\uabcd""#, "\u{abcd}", nil),
        (#""\uABCD""#, "\u{abcd}", nil),
        (#""\u00Ff""#, "\u{ff}", nil),
        (#""\u00g1""#, "", JSON.DeserializationError.invalidUnicode),
        (#""\u00/1""#, "", JSON.DeserializationError.invalidUnicode),
        (#""\u00:1""#, "", JSON.DeserializationError.invalidUnicode),
        (#""\u00@1""#, "", JSON.DeserializationError.invalidUnicode),
        (#""\u00`1""#, "", JSON.DeserializationError.invalidUnicode),
        (#""\u00G1""#, "", JSON.DeserializationError.invalidUnicode),
        (#""\u00""#, "", JSON.DeserializationError.invalidUnicode),
        (#""\u00"#, "", JSON.DeserializationError.unexpectedEndOfInput),
        (#""\u004"#, "", JSON.DeserializationError.unexpectedEndOfInput),
        (#""\u0041"#, "", JSON.DeserializationError.unexpectedEndOfInput)
    ] as [(String, String, JSON.DeserializationError?)])
    func escapeDigits(
        _ document: String,
        _ expected: String,
        _ error: JSON.DeserializationError?
    ) throws {
        if let error {
            #expect(throws: error) {
                try JSON.value(for: document, options: [.fragmentsAllowed])
            }
        } else {
            #expect(try JSON.value(for: document, options: [.fragmentsAllowed]) == .string(expected))
        }
    }

    @Test("Integers of every length are read the same way wherever they are in a document")
    func integerLengths() throws {
        var digits = ""
        for length in 1...19 {
            digits.append(Character(String(length % 9 + 1)))
            let value = try #require(Int64(digits))
            for document in [digits, "[\(digits)]", "[\(digits),\(digits)   ]", "-\(digits)", "[-\(digits), \(digits)]"] {
                try withTape(of: document) { tape in
                    let node = tape.nodes[tape.count - 1]
                    #expect(node.kind == Node.int)
                    #expect(node.integer.magnitude == value.magnitude)
                    #expect(tape.nodes[document.hasPrefix("[") ? 1 : 0].integer == (document.contains("-") ? -value : value))
                }
            }
            try withTape(of: "[\(digits).25]") { tape in
                #expect(tape.nodes[1].kind == (length <= 17 ? Node.decimal : Node.wide))
                if length <= 17 {
                    #expect(tape.nodes[1].magnitude == UInt64(value) * 100 + 25)
                    #expect(tape.nodes[1].exponent == -2)
                }
            }
        }
    }

    @Test("A string is left to be checked only if it is written with bytes that are not ASCII")
    func unverifiedText() throws {
        try withTape(of: #"["plain","\u00e9\ud83d\ude00","é","é\u00e9","a\né",{"\u00e9":1,"é":2}]"#) { tape in
            let nodes = tape.nodes
            let wide = (1...10).map { nodes[$0].isWideText }
            let unverified = (1...10).map { nodes[$0].isUnverifiedText }
            let hasUnverifiedText = tape.hasUnverifiedText
            #expect(wide == [false, true, true, true, true, false, true, false, true, false])
            #expect(unverified == [false, false, true, true, true, false, false, false, true, false])
            #expect(hasUnverifiedText)
        }
        try withTape(of: #"["\u00e9",{"\ud83d\ude00":"\u4e2d"}]"#) { tape in
            let hasUnverifiedText = tape.hasUnverifiedText
            #expect(!hasUnverifiedText)
            try tape.verifyText()
        }
    }

    @Test("A string that is made is remembered to be UTF-8, if it is")
    func checkedText() throws {
        try withTape(of: #"["é","plain","\u00e9","日本語 and more than fifteen bytes"]"#) { tape in
            let nodes = tape.nodes
            let before = (1...4).map { nodes[$0].isUnverifiedText }
            let strings = (1...4).map { tape.checkedString(at: $0) }
            let after = (1...4).map { nodes[$0].isUnverifiedText }
            let wide = (1...4).map { nodes[$0].isWideText }
            #expect(before == [true, false, false, true])
            #expect(strings == ["é", "plain", "é", "日本語 and more than fifteen bytes"])
            #expect(after == [false, false, false, false])
            #expect(wide == [true, false, true, true])
            try tape.verifyText()
        }
        let cut: [UInt8] = [0x5B, 0x22, 0xF0, 0x90, 0x80, 0x22, 0x2C, 0x22, 0xC3, 0xA9, 0x22, 0x5D]
        try withTape(of: cut) { tape in
            let nodes = tape.nodes
            let strings = (1...2).map { tape.checkedString(at: $0) }
            let after = (1...2).map { nodes[$0].isUnverifiedText }
            let verified = Result { try tape.verifyText() }
            #expect(strings == ["\u{FFFD}", "é"])
            #expect(after == [true, false])
            #expect(throws: JSON.DeserializationError.invalidUnicode) {
                try verified.get()
            }
        }
    }

    @Test("Strings are only checked to be UTF-8 when they are asked to be")
    func verification() throws {
        let invalid: [UInt8] = Array(#"["ok","#.utf8) + [0x22, 0xC3, 0x28, 0x22] + Array("]".utf8)
        try withTape(of: invalid) { tape in
            let hasUnverifiedText = tape.hasUnverifiedText
            let verified = Result { try tape.verifyText() }
            let whole = Result { try tape.json(at: 0) }
            let first = try tape.json(at: 1)
            #expect(hasUnverifiedText)
            #expect(throws: JSON.DeserializationError.invalidUnicode) {
                try verified.get()
            }
            #expect(throws: JSON.DeserializationError.invalidUnicode) {
                try whole.get()
            }
            #expect(first == "ok")
        }
        try withTape(of: #"["ascii"]"#) { tape in
            let hasUnverifiedText = tape.hasUnverifiedText
            #expect(!hasUnverifiedText)
            try tape.verifyText()
        }
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try JSON.value(for: Data(invalid))
        }
        #expect(try JSON.value(for: Data(invalid), options: [.allowInvalidUTF8]) == ["ok", "\u{FFFD}("])
    }

    @Test("The first thing that is wrong with a document is the error, whichever pass finds it")
    func errorOrder() throws {
        let invalidText: [UInt8] = [0x22, 0xFF, 0x22]
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try JSON.value(for: Data(Array("[".utf8) + invalidText + Array(",tru]".utf8)))
        }
        #expect(throws: JSON.DeserializationError.invalidLiteral) {
            try JSON.value(for: Data(Array("[tru,".utf8) + invalidText + Array("]".utf8)))
        }
        #expect(throws: JSON.DeserializationError.invalidLiteral) {
            try JSON.value(for: Data(Array("[".utf8) + invalidText + Array(",tru]".utf8)), options: [.allowInvalidUTF8])
        }
        #expect(throws: JSON.DeserializationError.duplicateKey) {
            try JSON.value(for: #"{"a":{"b":1,"b":2},"c":tru}"#, options: [.requireUniqueKeys])
        }
        #expect(throws: JSON.DeserializationError.invalidLiteral) {
            try JSON.value(for: #"{"a":{"b":1,"b":2},"c":tru}"#)
        }
        #expect(throws: JSON.DeserializationError.invalidLiteral) {
            try JSON.value(for: #"{"a":1,"c":tru,"a":2}"#, options: [.requireUniqueKeys])
        }
        #expect(throws: JSON.DeserializationError.duplicateKey) {
            try JSON.value(for: Data(Array(#"{"a":{"b":1,"b":2},"c":"#.utf8) + invalidText + Array("}".utf8)), options: [.requireUniqueKeys])
        }
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try JSON.value(for: Data(Array(#"{"a":{"b":"#.utf8) + invalidText + Array(#","b":2},"c":1}"#.utf8)), options: [.requireUniqueKeys])
        }
    }

    @Test("A part of a tape is the same value as that part of the document")
    func parts() throws {
        let document = #"{"a":[1,{"b":[true,null,"x"],"c":{}},2.5],"d":"e","a":"again"}"#
        let whole = try JSON.value(for: document)
        try withTape(of: document) { tape in
            let parts = try [0, 2, 4, 6, 11].map { try tape.json(at: $0) }
            #expect(parts == [
                whole,
                [1, ["b": [true, nil, "x"], "c": [:]], 2.5],
                ["b": [true, nil, "x"], "c": [:]],
                [true, nil, "x"],
                [:]
            ])
        }
    }

    @Test("A tape can be pointed at a copy of its document")
    func moveText() throws {
        let document = Array(#"["first","one\ntwo",{"key":"third"}]"#.utf8)
        let input = UnsafeMutablePointer<UInt8>.allocate(capacity: document.count)
        let copy = UnsafeMutablePointer<UInt8>.allocate(capacity: document.count)
        defer {
            copy.deallocate()
        }
        input.initialize(
            from: document,
            count: document.count
        )
        copy.initialize(
            from: document,
            count: document.count
        )
        let tape = try JSON.Tape.read(
            input,
            document.count,
            [],
            0
        )
        tape.moveText(
            from: input,
            document.count,
            to: copy
        )
        input.update(
            repeating: 0x58,
            count: document.count
        )
        input.deallocate()
        let value = try tape.json(at: 0)
        #expect(value == ["first", "one\ntwo", ["key": "third"]])
    }

    @Test("Containers that are nested deeper than the limit are an error")
    func depth() throws {
        let document = String(repeating: "[", count: 5) + String(repeating: "]", count: 5)
        try withTape(of: document, maxDepth: 5) { tape in
            let count = tape.count
            #expect(count == 5)
        }
        #expect(throws: JSON.DeserializationError.depthLimitExceeded) {
            try withTape(of: document, maxDepth: 4) { _ in }
        }
        try withTape(of: String(repeating: "[", count: 3000) + String(repeating: "]", count: 3000)) { tape in
            let nodes = tape.nodes
            let count = tape.count
            #expect(count == 3000)
            #expect(nodes[0].end == 3000)
            #expect(nodes[2999].end == 3000)
        }
    }

    @Test("A tape grows to hold a document of any size")
    func growth() throws {
        let document = "[" + (0..<20000).map { "[\($0),{}]" }.joined(separator: ",") + "]"
        try withTape(of: document) { tape in
            let nodes = tape.nodes
            let count = tape.count
            let value = try tape.json(at: 0)
            #expect(count == 60001)
            #expect(nodes[0].length == 20000)
            #expect(try value == JSON.value(for: document))
        }
    }

    private struct Generator: RandomNumberGenerator {

        var state: UInt64

        mutating func next() -> UInt64 {
            state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
            var value = state
            value ^= value >> 33
            value = value &* 0xFF51_AFD7_ED55_8CCD
            value ^= value >> 33
            return value
        }

    }

    private func value(
        depth: Int,
        keys: [String],
        repeats: Bool,
        using generator: inout Generator,
        into document: inout String
    ) -> JSON {
        switch depth > 0 ? Int.random(in: 0..<8, using: &generator) : Int.random(in: 2..<8, using: &generator) {
        case 0:
            var chosen = keys.filter { _ in Int.random(in: 0..<8, using: &generator) > 0 }
            if Int.random(in: 0..<4, using: &generator) == 0 {
                chosen.shuffle(using: &generator)
            }
            if repeats,
               Int.random(in: 0..<6, using: &generator) == 0,
               let repeated = chosen.randomElement(using: &generator) {
                chosen.append(repeated)
            }
            var object: [String: JSON] = [:]
            document += "{"
            for (index, key) in chosen.enumerated() {
                document += index == 0 ? "" : ","
                document += "\"\(key)\":"
                object[key] = value(
                    depth: depth - 1,
                    keys: keys,
                    repeats: repeats,
                    using: &generator,
                    into: &document
                )
            }
            document += "}"
            return .object(object)
        case 1:
            var array: [JSON] = []
            document += "["
            for index in 0..<Int.random(in: 0..<6, using: &generator) {
                document += index == 0 ? "" : ","
                array.append(
                    value(
                        depth: depth - 1,
                        keys: keys,
                        repeats: repeats,
                        using: &generator,
                        into: &document
                    )
                )
            }
            document += "]"
            return .array(array)
        case 2:
            document += "null"
            return .null
        case 3:
            document += "true"
            return true
        case 4,
             5:
            let number = Int.random(in: -1000...1000, using: &generator)
            document += "\(number)"
            return .number(JSON.Number(number))
        default:
            let text = ["", "a", "text", "caf\u{e9}", "a string that is longer than a small one"].randomElement(using: &generator)!
            document += "\"\(text)\""
            return .string(text)
        }
    }

    private func withoutNulls(
        _ value: JSON
    ) -> JSON {
        switch value {
        case let .object(object):
            .object(object.filter { $0.value != .null }.mapValues(withoutNulls))
        case let .array(array):
            .array(array.filter { $0 != .null }.map(withoutNulls))
        default:
            value
        }
    }

    @Test("Objects are the same whether or not their keys were seen before, in any order", arguments: [1, 2, 3, 4, 5, 6, 7, 8] as [UInt64])
    func shapes(_ seed: UInt64) throws {
        var generator = Generator(state: seed)
        let keys = ["id", "name", "a", "", "a key that is longer than sixteen bytes", "caf\u{e9}", "nested", "list", "k8", "exactly8", "sixteen bytes key"]
        var document = "["
        var expected: [JSON] = []
        for index in 0..<400 {
            document += index == 0 ? "" : ","
            expected.append(
                value(
                    depth: 4,
                    keys: Array(keys.prefix(2 + index % (keys.count - 1))),
                    repeats: seed.isMultiple(of: 2),
                    using: &generator,
                    into: &document
                )
            )
        }
        document += "]"
        let data = Data(document.utf8)
        #expect(try JSON.value(for: data) == .array(expected))
        #expect(try JSON.value(for: data, options: [.allowInvalidUTF8, .requireMinified]) == .array(expected))
        let hasRepeatedKey = Result { try JSON.value(for: data, options: [.requireUniqueKeys]) }
        if case let .success(unique) = hasRepeatedKey {
            #expect(unique == .array(expected))
            #expect(try JSON.value(for: data, options: [.omitNullValues]) == withoutNulls(.array(expected)))
        } else {
            #expect(throws: JSON.DeserializationError.duplicateKey) {
                try hasRepeatedKey.get()
            }
        }
    }

    @Test("More kinds of objects than are remembered are still read")
    func manyShapes() throws {
        let objects = (0..<1500).map { index in
            #"{"first":\#(index),"key\#(index % 700)":true,"last":"x"}"#
        }
        let document = "[" + (objects + objects).joined(separator: ",") + "]"
        let value = try JSON.value(for: document)
        let elements = try value.arrayValue
        #expect(elements.count == 3000)
        for (index, element) in elements.enumerated() {
            let number = index % 1500
            #expect(element == ["first": .number(JSON.Number(number)), "key\(number % 700)": true, "last": "x"])
        }
    }

    @Test("Bytes are UTF-8 exactly when the standard library says that they are")
    func utf8() {
        func expected(_ bytes: [UInt8]) -> Bool {
            String(decoding: bytes, as: UTF8.self).utf8.elementsEqual(bytes)
        }
        var mismatches: [[UInt8]] = []
        func check(_ bytes: [UInt8]) {
            for prefix in [[], Array("abcdefghi".utf8), [0xE3, 0x81, 0x82]] as [[UInt8]] {
                for suffix in [[], [0x61], Array("abcdefgh".utf8)] as [[UInt8]] {
                    let all = prefix + bytes + suffix
                    let actual = all.withUnsafeBufferPointer { buffer in
                        is_utf8(
                            buffer.baseAddress!,
                            buffer.count
                        )
                    }
                    if actual != expected(all) {
                        mismatches.append(all)
                    }
                }
            }
        }
        for first in UInt8.min...UInt8.max {
            check([first])
            for second in UInt8.min...UInt8.max where first >= 0x80 || second >= 0x7F || second == 0x41 {
                check([first, second])
            }
        }
        let interesting: [UInt8] = [0x00, 0x41, 0x7F, 0x80, 0x8F, 0x90, 0x9F, 0xA0, 0xBF, 0xC0, 0xC1, 0xC2, 0xDF, 0xE0, 0xE1, 0xEC, 0xED, 0xEE, 0xEF, 0xF0, 0xF1, 0xF3, 0xF4, 0xF5, 0xF7, 0xF8, 0xFF]
        for first in interesting where first >= 0xC0 {
            for second in interesting {
                for third in interesting {
                    check([first, second, third])
                    for fourth in interesting where first >= 0xF0 {
                        check([first, second, third, fourth])
                    }
                }
            }
        }
        #expect(mismatches.isEmpty, "\(mismatches.prefix(8))")
        #expect(is_utf8([0x41], 0))
    }

}
