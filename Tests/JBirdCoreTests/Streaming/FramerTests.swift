// JBird
// FramerTests.swift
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

@testable import JBirdCore
import Testing

@Suite("Framer Tests")
struct FramerTests {

    struct Result: Equatable {
        var values: [String]
        var canFinish: Bool
        var isMalformed: Bool
    }

    static let values: [(String, [String], Bool)] = [
        ("", [], true),
        (" \n\t\r ", [], true),
        ("{\"a\":1}\n{\"b\":2}\n", ["{\"a\":1}", "{\"b\":2}"], true),
        ("{}{}", ["{}", "{}"], true),
        ("\"a\"\"b\"", ["\"a\"", "\"b\""], true),
        ("1 2 3", ["1", "2", "3"], true),
        ("true false null", ["true", "false", "null"], true),
        ("12", ["12"], true),
        ("12 ", ["12"], true),
        ("\"]}[{ \"", ["\"]}[{ \""], true),
        ("[\"a\\\"]\", \"\\\\\"] [1]", ["[\"a\\\"]\", \"\\\\\"]", "[1]"], true),
        ("\"é😀\" [\"😀\"]", ["\"é😀\"", "[\"😀\"]"], true),
        ("1{}", ["1{}"], true),
        ("} 1", ["}", "1"], true),
        ("\"a\"1", ["\"a\"", "1"], true),
        ("1,2", ["1,2"], true),
        ("{\"a\":", [], false),
        ("\"abc", [], false),
        ("\"abc\\", [], false),
        ("[1,2", [], false),
        ("{} [", ["{}"], false),
        ("[[[]]] {\"a\":{\"b\":[1,{\"c\":\"}\"}]}}", ["[[[]]]", "{\"a\":{\"b\":[1,{\"c\":\"}\"}]}}"], true)
    ]

    static let elements: [(String, [String], Bool, Bool)] = [
        ("[]", [], true, false),
        (" [ ] ", [], true, false),
        ("[1]", ["1"], true, false),
        ("[1,2,3]", ["1", "2", "3"], true, false),
        (" [ 1 , 2 ,\n3 ]\n", ["1", "2", "3"], true, false),
        ("[12,345]", ["12", "345"], true, false),
        ("[true,false,null]", ["true", "false", "null"], true, false),
        ("[{\"a\":[1,2]},[3,[4]],\"x\"]", ["{\"a\":[1,2]}", "[3,[4]]", "\"x\""], true, false),
        ("[\"],[\",\"\\\"]\",\",\\\\\"]", ["\"],[\"", "\"\\\"]\"", "\",\\\\\""], true, false),
        ("[\"é😀\",{\"k\":\"😀\"}]", ["\"é😀\"", "{\"k\":\"😀\"}"], true, false),
        ("[}]", ["}"], true, false),
        ("[:]", [":"], true, false),
        ("", [], false, false),
        ("  ", [], false, false),
        ("[", [], false, false),
        ("[1", [], false, false),
        ("[1,", ["1"], false, false),
        ("[1 ", ["1"], false, false),
        ("[{\"a\":", [], false, false),
        ("[\"ab", [], false, false),
        ("[1,2", ["1"], false, false),
        ("[,1]", [], false, true),
        ("[1,,2]", ["1"], false, true),
        ("[1,]", ["1"], false, true),
        ("[1 2]", ["1"], false, true),
        ("[{}{}]", ["{}"], false, true),
        ("[\"a\"\"b\"]", ["\"a\""], false, true),
        ("[1]x", ["1"], true, true),
        ("[1] [2]", ["1"], true, true),
        ("[]]", [], true, true),
        ("x", [], false, true),
        ("{}", [], false, true),
        ("1", [], false, true),
        ("]", [], false, true)
    ]

    @Test("Frames Values", arguments: values)
    func framesValues(
        input: String,
        values: [String],
        canFinish: Bool
    ) {
        check(
            input,
            mode: .values,
            expected: Result(values: values, canFinish: canFinish, isMalformed: false)
        )
    }

    @Test("Frames Array Elements", arguments: elements)
    func framesArrayElements(
        input: String,
        values: [String],
        canFinish: Bool,
        isMalformed: Bool
    ) {
        check(
            input,
            mode: .arrayElements,
            expected: Result(values: values, canFinish: canFinish, isMalformed: isMalformed)
        )
    }

    private func check(
        _ input: String,
        mode: JSON.Framer.Mode,
        expected: Result
    ) {
        let bytes = Array(input.utf8)
        #expect(frame([bytes], mode: mode) == expected, "whole")
        #expect(frame(bytes.map { [$0] }, mode: mode) == expected, "byte at a time")
        for offset in 0 ... bytes.count {
            let chunks = [Array(bytes[..<offset]), Array(bytes[offset...])]
            #expect(frame(chunks, mode: mode) == expected, "split at \(offset)")
        }
    }

    private func frame(
        _ chunks: [[UInt8]],
        mode: JSON.Framer.Mode
    ) -> Result {
        var framer = JSON.Framer(mode: mode)
        var values: [String] = []
        var pending: [UInt8] = []
        for chunk in chunks where !framer.isMalformed {
            chunk.withUnsafeBufferPointer { bytes in
                var position = 0
                while position < bytes.count {
                    if framer.isIdle {
                        framer.skipSeparators(in: bytes, at: &position)
                        if framer.isMalformed || position == bytes.count {
                            break
                        }
                    }
                    let start = position
                    let finished = framer.scanValue(in: bytes, at: &position)
                    pending.append(contentsOf: bytes[start ..< position])
                    if finished {
                        values.append(String(decoding: pending, as: UTF8.self))
                        pending.removeAll()
                    }
                }
            }
        }
        if mode == .values, framer.canFinish, !framer.isIdle {
            values.append(String(decoding: pending, as: UTF8.self))
        }
        return Result(values: values, canFinish: framer.canFinish, isMalformed: framer.isMalformed)
    }

}
