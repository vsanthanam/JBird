// JBird
// ParserParityTests.swift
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

@Suite("Parser Parity Tests")
struct ParserParityTests {

    @Test("Handwritten Documents", arguments: ParityCorpus.optionSets)
    func handwritten(
        options: JSON.DeserializationOptions
    ) {
        for document in ParityCorpus.handwritten {
            ParityCorpus.compare(Data(document.utf8), options)
        }
        for document in ParityCorpus.rawDocuments {
            ParityCorpus.compare(Data(document), options)
        }
    }

    @Test("Fixture Documents", arguments: ParityCorpus.optionSets)
    func fixtures(
        options: JSON.DeserializationOptions
    ) throws {
        let fixtures = try ParityCorpus.fixtures()
        #expect(fixtures.count > 80)
        for fixture in fixtures {
            ParityCorpus.compare(fixture, options.union(.ignoreInputSizeLimit))
        }
    }

    @Test("Depth Limits", arguments: 1...6)
    func depthLimits(
        limit: Int
    ) {
        JSON.withRecursionDepthLimit(limit) {
            for document in ParityCorpus.handwritten {
                ParityCorpus.compare(Data(document.utf8), .default)
            }
        }
    }

    @Test("Truncated Documents")
    func truncated() throws {
        for fixture in try ParityCorpus.fixtures() {
            let prefix = fixture.prefix(1500)
            for length in 0...prefix.count {
                ParityCorpus.compare(Data(prefix.prefix(length)), .default)
            }
        }
    }

    @Test("Random Numbers", arguments: 0..<8)
    func randomNumbers(
        seed: Int
    ) {
        var generator = ParityCorpus.Generator(seed: UInt64(seed) &+ 0xA11CE)
        for _ in 0..<60 {
            var document = "["
            for index in 0..<50 {
                if index > 0 {
                    document += ","
                }
                document += generator.number()
            }
            document += "]"
            ParityCorpus.compare(Data(document.utf8), .default)
        }
    }

    @Test("Mutated Documents", arguments: 0..<8)
    func mutated(
        seed: Int
    ) throws {
        var generator = ParityCorpus.Generator(seed: UInt64(seed) &+ 0xFEED)
        var seeds = ParityCorpus.handwritten.map { Data($0.utf8) }
        seeds += ParityCorpus.rawDocuments.map { Data($0) }
        seeds += try ParityCorpus.fixtures().map { Data($0.prefix(600)) }
        for _ in 0..<2500 {
            let document = generator.mutate(seeds[generator.next(seeds.count)], seeds)
            let options = ParityCorpus.optionSets[generator.next(ParityCorpus.optionSets.count)]
            ParityCorpus.compare(document, options)
        }
    }

}

enum ParityCorpus {

    static let optionSets: [JSON.DeserializationOptions] = [
        .default,
        [],
        [.fragmentsAllowed],
        [.fragmentsAllowed, .allowByteOrderMark, .requireMinified],
        [.fragmentsAllowed, .allowByteOrderMark, .requireUniqueKeys],
        [.fragmentsAllowed, .allowByteOrderMark, .allowInvalidUTF8],
        [.fragmentsAllowed, .allowByteOrderMark, .omitNullKeys],
        [.fragmentsAllowed, .allowByteOrderMark, .omitNullValues],
        [.fragmentsAllowed, .allowByteOrderMark, .omitNullValues, .requireUniqueKeys],
        [.fragmentsAllowed, .allowByteOrderMark, .omitNullKeys, .requireUniqueKeys, .allowInvalidUTF8],
        [.allowByteOrderMark, .omitNullValues, .requireMinified, .allowInvalidUTF8],
        [.fragmentsAllowed, .allowByteOrderMark, .ignoreRecursionDepthLimit]
    ]

    static let handwritten: [String] = [
        "", " ", "\n", "{}", "[]", "{ }", "[ ]", " {} ", "\t[\r\n]\n", "null", "true", "false", "0", "-0", "1", "\"\"", "\"a\"",
        "nul", "tru", "fals", "nulll", "truee", "falsee", "n", "t", "f", "nULL", "True", "NaN", "Infinity", "-Infinity", "undefined",
        "[null]", "[null,null]", "[null,1,null]", "{\"a\":null}", "{\"a\":null,\"b\":1}", "{\"a\":1,\"a\":null}", "{\"a\":null,\"a\":1}",
        "{\"a\":1,\"a\":2}", "{\"a\":1,\"b\":2,\"a\":3}", "{\"a\":{\"a\":1},\"b\":{\"a\":2}}", "[{\"a\":1,\"a\":2},{\"a\":3}]",
        "{\"a\":1,\"\\u0061\":2}", "{\"\\u0061\":1,\"a\":2}", "{\"a\\n\":1,\"a\\n\":2}", "{\"\":1,\"\":2}", "{\"\":null}",
        "[1,2,3]", "[1, 2, 3]", "[1 ,2 ,3 ]", "[ 1,2,3]", "[1,2,3,]", "[,1]", "[1,,2]", "[1 2]", "[1", "[1,", "[", "]", "[]]", "[[]", "[[]]",
        "{\"a\":1}", "{\"a\" :1}", "{\"a\": 1}", "{ \"a\":1}", "{\"a\":1 }", "{\"a\":1,}", "{,\"a\":1}", "{\"a\"}", "{\"a\":}", "{\"a\" 1}",
        "{a:1}", "{'a':1}", "{1:1}", "{\"a\":1 \"b\":2}", "{\"a\":1,\"b\"}", "{", "}", "{}}", "{{}", "{\"a\":{}", "{\"a\":[}", "[{]", "[}",
        "{\"a\":1}{\"b\":2}", "[] []", "1 2", "1,2", "\"a\" \"b\"", "{} x", "[]x", "nullx", "1x", "\"a\"x", "x", "/", "//", "/**/1", "#",
        "0", "00", "01", "-", "--1", "-01", "+1", "1.", ".1", "1.e1", "1e", "1e+", "1e-", "1E1", "1e01", "1e+01", "1.0e-0", "0.0", "-0.0",
        "0e0", "0e999999999999", "-0e-999999999999", "1e999999999999", "1e-999999999999", "0x10", "1_000", "1e1.5", "1.2.3", "1ee1",
        "9223372036854775807", "9223372036854775808", "-9223372036854775808", "-9223372036854775809", "18446744073709551615",
        "18446744073709551616", "999999999999999999", "1000000000000000000", "9999999999999999999", "10000000000000000000",
        "99999999999999999999", "123456789012345678901234567890", "1234567890123456789012345678901234567890e-20",
        "0.1", "0.2", "0.3", "0.30000000000000004", "1.7976931348623157e308", "1.7976931348623159e308", "1.8e308", "2e308",
        "4.9e-324", "2.4e-324", "2.5e-324", "5e-324", "2.2250738585072014e-308", "2.2250738585072011e-308", "2.2250738585072012e-308",
        "9007199254740993", "9007199254740993.0", "9007199254740992.5", "9007199254740993e0", "1e22", "1e23", "1e24", "123e22",
        "9007199254740992e22", "8.5", "1e-22", "1e-23", "0.000001", "123456789.123456789", "-65.613616999999977", "1.0000000000000002",
        "0.9999999999999999", "0.99999999999999994", "0.99999999999999995", "17976931348623157e292", "1e400", "-1e400", "1e-400",
        "3.14159265358979323846264338327950288419716939937510", "0.00000000000000000000000000000000000000000000001",
        "8.98846567431158e307", "4.4501477170144023e-308", "6.6312368714697282e-316", "7.2057594037927933e16",
        "1.00000000000000011102230246251565404236316680908203125", "1.00000000000000011102230246251565404236316680908203124",
        "1.00000000000000011102230246251565404236316680908203126", "9007199254740993.00000000000000000000000000000000000001",
        "100000000000000000000000000000000000000000000000000000000000000000000000000000000e-80",
        "\"abc\"", "\"abc", "abc\"", "\"a\\\"b\"", "\"a\\\\\"", "\"\\\"", "\"\\", "\"\\/\\b\\f\\n\\r\\t\"", "\"\\a\"", "\"\\x41\"", "\"\\0\"",
        "\"\\u0041\"", "\"\\u004\"", "\"\\u00\"", "\"\\u\"", "\"\\u004G\"", "\"\\U0041\"", "\"\\u0000\"", "\"a\\u0000b\"", "\"\\u00e9\"",
        "\"\\u20AC\"", "\"\\uFFFF\"", "\"\\uD83D\\uDE00\"", "\"\\uD83D\"", "\"\\uD83D\\u0041\"", "\"\\uD83D\\n\"", "\"\\uDE00\"",
        "\"\\uDE00\\uD83D\"", "\"\\uD83D\\uD83D\\uDE00\"", "\"\\uD83Dx\"", "\"\\uD83D\\\"", "\"\\uD83D\\u\"", "\"\\uD83D\\uDE0\"",
        "\"\\uDBFF\\uDFFF\"", "\"\\uD800\\uDC00\"", "\"\\ud83d\\ude00\"", "\"é\"", "\"日本語\"", "\"😀\"", "\"a😀b\\n😀\"",
        "\"tab\there\"", "\"line\nbreak\"", "\"nul\u{0}here\"", "\"\u{1F}\"", "\"\u{7F}\"", "\"\u{80}\"", "\"\u{FEFF}\"",
        "\"0123456\"", "\"01234567\"", "\"012345678\"", "\"0123456789abcde\"", "\"0123456789abcdef\"", "\"0123456789abcdefg\"",
        "\"0123456789abcdef0123456789abcdef\"", "\"0123456789abcdef0123456789abcde\\n\"", "\"0123456\\n\"", "\"01234567\\n89\"",
        "\"0123456789abcdef01234567\u{1}\"", "\"0123456789abcdef0123456789abcdef0123456789é\"", "\"é123456789abcdef0123456789abcdef0123456789\"",
        "\"0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef\\u00e9tail\"",
        "{\"0123456789abcdef0123456789abcdef\":1,\"0123456789abcdef0123456789abcdeg\":2}", "{\"é\":1,\"e\\u0301\":2,\"\\u00e9\":3}",
        "{\"a\":1,\"b\":2,\"c\":3}", "[{\"a\":1,\"b\":2},{\"a\":3,\"b\":4},{\"b\":5,\"a\":6},{\"a\":7,\"b\":8,\"c\":9},{\"a\":null,\"b\":1}]",
        "[{\"a\":1,\"b\":2},{\"a\":1,\"b\":2,\"a\":3},{\"a\":1,\"b\":2}]", "[{\"a\":1,\"a\":2},{\"a\":1,\"a\":2}]",
        "[{\"k\\n\":1,\"j\":2},{\"k\\n\":3,\"j\":4}]", "[[],[[]],[[],[]],{},{\"a\":{}},{\"a\":[]}]", "[[[[[[1]]]]]]", "[[[[[[]]]]]]",
        "{\"a\":{\"b\":{\"c\":{\"d\":{\"e\":{\"f\":1}}}}}}", "{\"a\":{\"b\":{\"c\":{\"d\":{\"e\":{}}}}}}", "[[[[[[", "]]]]]]", "[1,[2,[3,[4,[5,[6]]]]]]",
        "[true,false,null,0,\"\",[],{}]", "[true ,false ,null ,0 ,\"\" ,[] ,{} ]", "  [  true  ,  false  ,  null  ]  ",
        "[\n    1,\n    2,\n    {\n        \"a\": [\n            null\n        ]\n    }\n]\n", "[1,\u{B}2]", "[1,\u{C}2]", "[1,\u{A0}2]", "\u{FEFF}{}", "\u{FEFF}", "\u{FEFF} 1",
        " \u{FEFF}1", "{\"a\":\t1,\r\n\"b\":                                  2}", "[                                 ]",
        "[1,                 2,                3,               \t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t4]"
    ]

    static let rawDocuments: [[UInt8]] = [
        [0x22, 0xFF, 0x22], [0x22, 0xC0, 0x80, 0x22], [0x22, 0xC2, 0x22], [0x22, 0xC2, 0xA9, 0x22], [0x22, 0xE0, 0x80, 0x80, 0x22],
        [0x22, 0xE0, 0xA0, 0x80, 0x22], [0x22, 0xED, 0xA0, 0x80, 0x22], [0x22, 0xED, 0x9F, 0xBF, 0x22], [0x22, 0xF0, 0x80, 0x80, 0x80, 0x22],
        [0x22, 0xF0, 0x90, 0x80, 0x80, 0x22], [0x22, 0xF4, 0x8F, 0xBF, 0xBF, 0x22], [0x22, 0xF4, 0x90, 0x80, 0x80, 0x22],
        [0x22, 0xF5, 0x80, 0x80, 0x80, 0x22], [0x22, 0xF0, 0x90, 0x80, 0x22], [0x22, 0xE2, 0x82, 0x22], [0x22, 0x80, 0x22],
        [0x22, 0x61, 0x62, 0x63, 0x64, 0x65, 0x66, 0x67, 0x68, 0x69, 0xF0, 0x90, 0x80, 0x22], [0x22, 0xC2, 0xA9, 0x5C, 0x6E, 0xFF, 0x22],
        [0x22, 0x5C, 0x6E, 0xC2, 0xA9, 0x22], [0x22, 0x5C, 0x6E, 0xC2, 0x22], [0x7B, 0x22, 0xFF, 0x22, 0x3A, 0x31, 0x7D],
        [0x7B, 0x22, 0xFF, 0x22, 0x3A, 0x31, 0x2C, 0x22, 0xFE, 0x22, 0x3A, 0x32, 0x7D],
        [0x7B, 0x22, 0xFF, 0x22, 0x3A, 0x31, 0x2C, 0x22, 0xFF, 0x22, 0x3A, 0x32, 0x7D],
        [0x7B, 0x22, 0xFF, 0x22, 0x3A, 0x31, 0x2C, 0x22, 0xEF, 0xBF, 0xBD, 0x22, 0x3A, 0x32, 0x7D],
        [0x7B, 0x22, 0xC3, 0xA9, 0x22, 0x3A, 0x31, 0x2C, 0x22, 0xC3, 0xA9, 0x22, 0x3A, 0x32, 0x7D],
        [0xEF, 0xBB, 0xBF], [0xEF, 0xBB, 0xBF, 0x31], [0xEF, 0xBB, 0x7B, 0x7D], [0xEF, 0xBB, 0xBF, 0xEF, 0xBB, 0xBF, 0x31],
        [0xFF], [0x00], [0x31, 0x00], [0x5B, 0x31, 0x2C, 0xC2, 0xA0, 0x32, 0x5D], [0x22, 0x61, 0x00, 0x62, 0x22],
        [0x22, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x61, 0x62, 0x63, 0x64, 0x65, 0x66, 0x30, 0x31, 0xFF, 0x22],
        [0x22, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0xE2, 0x82, 0xAC, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x22]
    ]

    static func fixtures(
        file: String = #filePath
    ) throws -> [Data] {
        let root = URL(fileURLWithPath: file)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .deletingLastPathComponent()
        var fixtures = [Data]()
        for directory in ["Fuzzer/corpus", "Benchmarks/JBirdBenchmark"] {
            let url = root.appendingPathComponent(directory)
            let files = try FileManager.default.contentsOfDirectory(at: url, includingPropertiesForKeys: nil)
                .filter { $0.pathExtension == "json" }
                .sorted { $0.lastPathComponent < $1.lastPathComponent }
            for file in files {
                try fixtures.append(Data(contentsOf: file))
            }
        }
        return fixtures
    }

    static func compare(
        _ data: Data,
        _ options: JSON.DeserializationOptions,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        let expected = Result { try JSON.value(for: data, options: options) }
        let actual = Result { try JSON.NativeDeserialization.parse(data, options, cancellable: false) }
        switch (expected, actual) {
        case let (.success(lhs), .success(rhs)):
            if !identical(lhs, rhs) {
                Issue.record("Values differ for \(describe(data)) with options \(options.rawValue)", sourceLocation: sourceLocation)
            }
        case let (.failure(lhs), .failure(rhs)):
            let lhs = lhs as? JSON.DeserializationError
            let rhs = rhs as? JSON.DeserializationError
            if lhs != rhs, lhs != .duplicateKey {
                Issue.record("Errors differ for \(describe(data)) with options \(options.rawValue): \(String(describing: lhs)) and \(String(describing: rhs))", sourceLocation: sourceLocation)
            }
        case let (.success, .failure(error)):
            Issue.record("Previously accepted \(describe(data)) with options \(options.rawValue), now rejected with \(error)", sourceLocation: sourceLocation)
        case let (.failure(error), .success):
            Issue.record("Previously rejected \(describe(data)) with options \(options.rawValue) with \(error), now accepted", sourceLocation: sourceLocation)
        }
    }

    static func identical(
        _ lhs: JSON,
        _ rhs: JSON
    ) -> Bool {
        switch (lhs, rhs) {
        case (.null, .null):
            return true
        case let (.bool(lhs), .bool(rhs)):
            return lhs == rhs
        case let (.string(lhs), .string(rhs)):
            return lhs.utf8.elementsEqual(rhs.utf8)
        case let (.number(lhs), .number(rhs)):
            switch (lhs.storage, rhs.storage) {
            case let (.int(lhs), .int(rhs)):
                return lhs == rhs
            case let (.double(lhs), .double(rhs)):
                return lhs.bitPattern == rhs.bitPattern
            default:
                return false
            }
        case let (.array(lhs), .array(rhs)):
            return lhs.count == rhs.count && zip(lhs, rhs).allSatisfy(identical)
        case let (.object(lhs), .object(rhs)):
            guard lhs.count == rhs.count else {
                return false
            }
            for (key, value) in lhs {
                guard let index = rhs.index(forKey: key), rhs.keys[index].utf8.elementsEqual(key.utf8), identical(value, rhs.values[index]) else {
                    return false
                }
            }
            return true
        default:
            return false
        }
    }

    static func describe(
        _ data: Data
    ) -> String {
        let bytes = data.prefix(120).map { byte in
            byte >= 0x20 && byte < 0x7F && byte != 0x5C ? String(UnicodeScalar(byte)) : "\\x" + String(byte, radix: 16)
        }
        return "`" + bytes.joined() + (data.count > 120 ? "…` (\(data.count) bytes)" : "`")
    }

    struct Generator {

        init(
            seed: UInt64
        ) {
            state = seed
        }

        mutating func next() -> UInt64 {
            state &+= 0x9E37_79B9_7F4A_7C15
            var value = state
            value = (value ^ (value >> 30)) &* 0xBF58_476D_1CE4_E5B9
            value = (value ^ (value >> 27)) &* 0x94D0_49BB_1331_11EB
            return value ^ (value >> 31)
        }

        mutating func next(
            _ bound: Int
        ) -> Int {
            Int(next() % UInt64(bound))
        }

        mutating func digits(
            _ maximum: Int
        ) -> String {
            var digits = ""
            let count = 1 + next(maximum)
            let style = next(8)
            for index in 0..<count {
                switch style {
                case 0:
                    digits += "9"
                case 1:
                    digits += index == 0 ? "1" : "0"
                case 2:
                    digits += index == count - 1 ? String(1 + next(9)) : "0"
                default:
                    digits += String(next(10))
                }
            }
            return digits
        }

        mutating func number() -> String {
            var number = next(3) == 0 ? "-" : ""
            let lengths = [3, 10, 17, 19, 20, 25, 40, 400]
            var integer = digits(lengths[next(lengths.count)])
            if next(6) != 0 {
                while integer.count > 1, integer.hasPrefix("0") {
                    integer.removeFirst()
                }
            }
            number += integer
            if next(3) != 0 {
                number += "." + digits(lengths[next(lengths.count)])
            }
            if next(2) == 0 {
                number += ["e", "E"][next(2)] + ["", "+", "-"][next(3)]
                switch next(6) {
                case 0:
                    number += digits(1)
                case 1:
                    number += String(280 + next(60))
                case 2:
                    number += digits(8)
                default:
                    number += String(next(40))
                }
            }
            return number
        }

        mutating func mutate(
            _ data: Data,
            _ seeds: [Data]
        ) -> Data {
            var bytes = [UInt8](data)
            let interesting: [UInt8] = [
                0x22, 0x5C, 0x7B, 0x7D, 0x5B, 0x5D, 0x2C, 0x3A, 0x20, 0x0A, 0x09, 0x0D, 0x30, 0x31, 0x39, 0x2D, 0x2B, 0x2E, 0x65, 0x45,
                0x74, 0x66, 0x6E, 0x75, 0x00, 0x1F, 0x7F, 0x80, 0xBF, 0xC2, 0xE0, 0xED, 0xF0, 0xF4, 0xFF, 0x61, 0x44, 0x38
            ]
            for _ in 0...next(4) {
                switch next(8) {
                case 0 where !bytes.isEmpty:
                    bytes[next(bytes.count)] = interesting[next(interesting.count)]
                case 1:
                    bytes.insert(interesting[next(interesting.count)], at: next(bytes.count + 1))
                case 2 where !bytes.isEmpty:
                    bytes.remove(at: next(bytes.count))
                case 3 where !bytes.isEmpty:
                    bytes.removeLast(next(bytes.count))
                case 4 where !bytes.isEmpty:
                    bytes[next(bytes.count)] = UInt8(truncatingIfNeeded: next())
                case 5:
                    let other = [UInt8](seeds[next(seeds.count)])
                    if !other.isEmpty {
                        let lower = next(other.count)
                        let upper = lower + next(other.count - lower + 1)
                        bytes.insert(contentsOf: other[lower..<upper], at: next(bytes.count + 1))
                    }
                case 6 where !bytes.isEmpty:
                    let lower = next(bytes.count)
                    let upper = lower + next(bytes.count - lower + 1)
                    bytes.insert(contentsOf: bytes[lower..<upper], at: next(bytes.count + 1))
                default:
                    bytes = [0x5B] + bytes + [0x2C] + bytes + [0x5D]
                }
            }
            return Data(bytes)
        }

        private var state: UInt64

    }

}
