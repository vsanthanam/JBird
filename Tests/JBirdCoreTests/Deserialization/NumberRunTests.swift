// JBird
// NumberRunTests.swift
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

/// A long list of numbers in an array is parsed many numbers at a time, as long as the numbers follow each other closely.
/// If the list goes on for long enough, the rest of the array is parsed straight into the array that it becomes.
///
/// These tests compare that against the same elements with a line break after every comma, which are parsed one at a time.
@Suite("Number Run Tests")
struct NumberRunTests {

    // MARK: - Numbers

    @Test(
        "Integers Of Every Length Are The Same Values",
        arguments: [", ", ","]
    )
    func integers(
        separator: String
    ) {
        var generator = Generator(seed: 1)
        var elements = [String]()
        for index in 0..<4000 {
            elements.append(generator.integer(digits: 1 + index % 22))
        }
        expectSame(elements, separator: separator)
    }

    @Test(
        "Decimals Of Every Length Are The Same Values",
        arguments: [", ", ","]
    )
    func decimals(
        separator: String
    ) {
        var generator = Generator(seed: 2)
        var elements = [String]()
        for whole in 1...21 {
            for fraction in 1...23 {
                elements.append(generator.decimal(whole: whole, fraction: fraction))
                elements.append("0." + generator.digits(fraction))
                elements.append("-0." + String(repeating: "0", count: fraction - 1) + generator.digits(1))
            }
        }
        expectSame(elements, separator: separator)
    }

    @Test(
        "Numbers With Exponents Are The Same Values",
        arguments: [", ", ","]
    )
    func exponents(
        separator: String
    ) {
        var generator = Generator(seed: 3)
        var elements = [String]()
        for _ in 0..<3000 {
            elements.append(generator.exponent())
        }
        expectSame(elements, separator: separator)
    }

    @Test("Numbers Of Every Kind Are The Same Values When They Are Mixed")
    func mixed() {
        for seed in UInt64(10)..<UInt64(40) {
            var generator = Generator(seed: seed)
            var elements = [String]()
            for _ in 0..<(1 + generator.int(600)) {
                elements.append(generator.number())
            }
            expectSame(elements, separator: seed.isMultiple(of: 2) ? "," : ", ")
        }
    }

    @Test(
        "Numbers At The Limits Of What Fits Are The Same Values",
        arguments: [
            "0", "-0", "-0.0", "0.0", "-0e5", "0e0", "1", "-1",
            "9223372036854775807", "9223372036854775808", "-9223372036854775808", "-9223372036854775809",
            "18446744073709551615", "18446744073709551616", "9999999999999999999", "-9999999999999999999",
            "99999999999999999999", "1234567890123456789", "12345678901234567890", "0.1234567890123456789",
            "0.12345678901234567890", "1.234567890123456789", "12345678901234567.89", "123456789012345678.9",
            "1234567890123456789.0", "1e308", "1e309", "1e-400", "1.5e999", "1.5e1000", "1e0000", "1E+7", "1e-07",
            "123456789012345678901234567890123456789012345678901234567890",
            "0.000000000000000000000000000000000000000000000000000000000001"
        ]
    )
    func limits(
        number: String
    ) {
        for separator in [",", ", "] {
            for position in [0, 1, 7, 30] {
                var elements = (0..<40).map { String($0 * 37) }
                elements.insert(number, at: position)
                expectSame(elements, separator: separator)
            }
            // A list that is long enough for the rest of it to be parsed in one piece.
            for position in [0, 1, 7, 30, 200, 398, 399, 400] {
                var elements = (0..<400).map { String($0 * 37) }
                elements.insert(number, at: position)
                expectSame(elements, separator: separator)
            }
        }
    }

    // MARK: - Everything Else

    @Test(
        "Elements That Are Not Numbers Are The Same Values, Or Fail The Same Way",
        arguments: [
            "01", "00", "-01", "-", "+1", "1.", ".5", "-.5", "1e", "1e+", "1e-", "e5", "--1", "1.2.3", "1..2", "0x10", "1a", "a1",
            "1 ", " 1", "  1", "\t1", "1\t", "- 1", "1 2", "1e5.5", "1.e3", "1.5e", "1.5ee3", "1e5e5", "1.5e+-3", "", " ",
            "NaN", "Infinity", "true", "false", "null", "\"1\"", "\"1,2\"", "\"\\\",1,\"", "[1,2]", "[1,2,3,4,5,6,7,8,9]", "[]", "{}",
            "{\"a\":1,\"b\":[1,2,3,4,5,6,7,8]}", "1]", "]", "[", "1}", "1,", ",", "1:", "'1'", "1_000", "1,000", "١", "１"
        ]
    )
    func others(
        element: String
    ) {
        for separator in [",", ", "] {
            for position in [0, 3, 4, 5, 6, 20, 39, 40] {
                var elements = (0..<40).map { "\($0 * 1001).\($0)" }
                elements.insert(element, at: position)
                expectSame(elements, separator: separator)
            }
            // A list that is long enough for the rest of it to be parsed in one piece.
            for position in [0, 5, 90, 150, 151, 152, 250, 398, 399, 400] {
                var elements = (0..<400).map { "\($0 * 1001).\($0)" }
                elements.insert(element, at: position)
                expectSame(elements, separator: separator)
                // The same, but with integers, and with the element in the list twice.
                var integers = (0..<400).map { String($0 &* 7919) }
                integers.insert(element, at: position)
                integers.insert(element, at: 200)
                expectSame(integers, separator: separator)
            }
        }
    }

    @Test(
        "Documents That Are Damaged Fail The Same Way",
        arguments: [5, 150]
    )
    func damaged(
        minimum: Int
    ) {
        var generator = Generator(seed: 50 + UInt64(minimum))
        // A quote would start a string that has line breaks in it in one of the two documents, which is a different error.
        let letters = ["e", "E", "a", "x", "n"].map { UInt8(ascii: $0) }
        let replacements = Array("{}[],: 0123456789-+.".utf8) + letters + [0x00, 0x7F, 0xFF]
        var failures = 0
        for _ in 0..<600 {
            var elements = [String]()
            for _ in 0..<(minimum + generator.int(minimum * 12)) {
                elements.append(generator.number())
            }
            let index = generator.int(elements.count)
            var bytes = Array(elements[index].utf8)
            switch generator.int(3) {
            case 0:
                bytes.remove(at: generator.int(bytes.count))
            case 1:
                bytes.insert(replacements[generator.int(replacements.count)], at: generator.int(bytes.count + 1))
            default:
                bytes[generator.int(bytes.count)] = replacements[generator.int(replacements.count)]
            }
            let prefix = elements[..<index].joined(separator: ",")
            let suffix = elements[(index + 1)...].joined(separator: ",")
            let close = Data((index + 1 < elements.count ? "," : "").utf8) + Data(suffix.utf8) + Data("]".utf8)
            let open = Data("[".utf8) + Data(prefix.utf8) + Data((index > 0 ? "," : "").utf8)
            let spread = Data("[\n".utf8) + Data(elements[..<index].joined(separator: ",\n").utf8) + Data((index > 0 ? ",\n" : "").utf8)
            let spreadClose = Data((index + 1 < elements.count ? ",\n" : "").utf8) + Data(elements[(index + 1)...].joined(separator: ",\n").utf8) + Data("\n]".utf8)
            let expected = outcome(of: spread + Data(bytes) + spreadClose)
            #expect(outcome(of: open + Data(bytes) + close) == expected, "\(String(decoding: bytes, as: UTF8.self))")
            if case .failure = expected {
                failures += 1
            }
        }
        #expect(failures > 100)
    }

    @Test("Documents That End In The Middle Of A List Of Numbers Fail The Same Way")
    func truncated() {
        var generator = Generator(seed: 60)
        var elements = [String]()
        for _ in 0..<120 {
            elements.append(generator.number())
        }
        let document = Array(("[" + elements.joined(separator: ",") + "]").utf8)
        for count in 0..<document.count {
            let data = Data(document[..<count])
            #expect(throws: JSON.DeserializationError.self) {
                try JSON(data)
            }
        }
        for count in stride(from: 1, to: elements.count, by: 7) {
            let kept = Array(elements[..<count])
            let expected = outcome(of: Data(("[\n" + kept.joined(separator: ",\n")).utf8))
            #expect(outcome(of: Data(("[" + kept.joined(separator: ",")).utf8)) == expected)
            #expect(outcome(of: Data(("[" + kept.joined(separator: ",") + ",").utf8)) == expected)
        }
    }

    @Test(
        "Lists Of Every Length Are The Same Values, However They End",
        arguments: [
            ("[", "]"), ("[", " ]"), ("[", "\n]"), ("[", "]\n"), ("[", "  ]  "), ("[[", "],7]"), ("[[", "] , [1,2,3,4,5,6,7,8]]"), ("{\"a\":[", "]}"),
            ("{\"a\":[", "],\"b\":\"]\"}"), ("[\"]\",", "]"), ("[[[", "]]]"), ("[", ",\"]\"]"), ("[", ",[]]"), ("[", "]]"), ("[", "],"), ("[", "]1"),
            ("[", ""), ("[", ","), ("[", ",]"), ("[", "}"), ("[", " "), ("[", "\n")
        ]
    )
    func endings(
        open: String,
        close: String
    ) {
        var generator = Generator(seed: 65)
        // The lists end in every position of the blocks that they are looked at in, and within fewer bytes of the end of the input than a block has.
        for count in 55..<200 {
            var elements = [String]()
            for index in 0..<count {
                elements.append(count.isMultiple(of: 3) ? String(index % 97) : generator.number())
            }
            expectSame(
                elements,
                separator: count.isMultiple(of: 2) ? "," : ", ",
                open: open,
                close: close
            )
        }
    }

    @Test("Lists Of Numbers Inside Of Other Values Are The Same Values")
    func nested() throws {
        var generator = Generator(seed: 70)
        var close = [String]()
        var spread = [String]()
        for index in 0..<200 {
            var elements = [String]()
            for _ in 0..<generator.int(90) {
                elements.append(generator.number())
            }
            switch index % 4 {
            case 0:
                close.append("[" + elements.joined(separator: ",") + "]")
                spread.append("[" + elements.joined(separator: ",\n") + "]")
            case 1:
                close.append("{\"numbers\":[" + elements.joined(separator: ", ") + "],\"count\":\(elements.count),\"name\":\"1,2,3,4,5,6,7,8,9,10,11,12\"}")
                spread.append("{\"numbers\":[" + elements.joined(separator: ",\n") + "],\"count\":\(elements.count),\"name\":\"1,2,3,4,5,6,7,8,9,10,11,12\"}")
            case 2:
                close.append("[[" + elements.joined(separator: ",") + "],\"1,2,3,4,5,6,7,8\",[" + elements.joined(separator: ",") + "]]")
                spread.append("[[" + elements.joined(separator: ",\n") + "],\"1,2,3,4,5,6,7,8\",[" + elements.joined(separator: ",\n") + "]]")
            default:
                close.append(elements.isEmpty ? "null" : elements.joined(separator: ",") + ",null,true," + elements.joined(separator: ","))
                spread.append(elements.isEmpty ? "null" : elements.joined(separator: ",\n") + ",\nnull,\ntrue,\n" + elements.joined(separator: ",\n"))
            }
        }
        let expected = try JSON(Data(("[" + spread.joined(separator: ",\n") + "]").utf8))
        let value = try JSON(Data(("[" + close.joined(separator: ",") + "]").utf8))
        #expect(value == expected)
        #expect(try JSON.string(from: value, options: .sortedKeys) == JSON.string(from: expected, options: .sortedKeys))
    }

    @Test("Spaces Between Numbers Are Rejected In Documents That Have To Be Minified")
    func minified() throws {
        var generator = Generator(seed: 80)
        var elements = [String]()
        for _ in 0..<300 {
            elements.append(generator.number())
        }
        let minified = Data(("[" + elements.joined(separator: ",") + "]").utf8)
        let expected = try JSON(Data(("[\n" + elements.joined(separator: ",\n") + "\n]").utf8))
        #expect(try JSON.value(for: minified, options: .requireMinified) == expected)
        for index in [1, 5, 6, 150, 299] {
            let spaced = Data(("[" + elements[..<index].joined(separator: ",") + ", " + elements[index...].joined(separator: ",") + "]").utf8)
            #expect(try JSON(spaced) == expected)
            #expect(outcome(of: spaced, options: .requireMinified) == outcome(of: Data("[1, 2]".utf8), options: .requireMinified))
        }
    }

    @Test("Large Lists Of Numbers Are The Same Values")
    func large() throws {
        for seed in UInt64(90)..<UInt64(94) {
            var generator = Generator(seed: seed)
            var elements = [String]()
            var size = 0
            while size < 400_000 {
                let element = generator.number()
                size += element.utf8.count + 1
                elements.append(element)
            }
            if seed.isMultiple(of: 2) {
                // A list that is inside of an object, and that other lists follow.
                let close = "{\"first\":[" + elements.joined(separator: ",") + "],\"second\":[[" + elements.joined(separator: ", ") + "]]}"
                let spread = "{\"first\":[" + elements.joined(separator: ",\n") + "],\"second\":[[" + elements.joined(separator: ",\n") + "]]}"
                let value = try JSON(Data(close.utf8))
                let expected = try JSON(Data(spread.utf8))
                #expect(value == expected)
                #expect(try JSON.string(from: value, options: .sortedKeys) == JSON.string(from: expected, options: .sortedKeys))
            } else {
                expectSame(elements, separator: ",")
            }
        }
    }

    // MARK: - Private

    /// The value that parsing a document produced, or the error that it failed with.
    private func outcome(
        of data: Data,
        options: JSON.DeserializationOptions = .default
    ) -> Result<JSON, JSON.DeserializationError> {
        do {
            return try .success(JSON.value(for: data, options: options))
        } catch let error as JSON.DeserializationError {
            return .failure(error)
        } catch {
            preconditionFailure("Parsing throws deserialization errors")
        }
    }

    /// Expect that an array of the provided elements parses into the same value, or fails with the same error, whether its elements follow each other closely or are on a line each.
    private func expectSame(
        _ elements: [String],
        separator: String,
        open: String = "[",
        close: String = "]",
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        let expected = outcome(of: Data((open + "\n" + elements.joined(separator: ",\n") + "\n" + close).utf8))
        let result = outcome(of: Data((open + elements.joined(separator: separator) + close).utf8))
        #expect(result == expected, sourceLocation: sourceLocation)
        // Numbers that are equal can still be stored differently, which shows in how they are written.
        if case let .success(value) = result,
           case let .success(expected) = expected {
            let options: JSON.SerializationOptions = [.sortedKeys, .allowNonConformingFloatingPointValues]
            #expect((try? JSON.string(from: value, options: options)) == (try? JSON.string(from: expected, options: options)), sourceLocation: sourceLocation)
        }
    }

}

/// A generator of numbers that are the same on every run.
private struct Generator {

    init(
        seed: UInt64
    ) {
        state = seed &* 0x9E37_79B9_7F4A_7C15
    }

    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var value = state
        value = (value ^ (value >> 30)) &* 0xBF58_476D_1CE4_E5B9
        value = (value ^ (value >> 27)) &* 0x94D0_49BB_1331_11EB
        return value ^ (value >> 31)
    }

    mutating func int(
        _ bound: Int
    ) -> Int {
        Int(next() % UInt64(bound))
    }

    /// Digits that do not start with a zero, unless there is only one of them.
    mutating func digits(
        _ count: Int
    ) -> String {
        var digits = ""
        for index in 0..<count {
            digits += String(index == 0 && count > 1 ? 1 + int(9) : int(10))
        }
        return digits
    }

    mutating func integer(
        digits count: Int
    ) -> String {
        (int(2) == 0 ? "-" : "") + digits(count)
    }

    mutating func decimal(
        whole: Int,
        fraction: Int
    ) -> String {
        var digits = ""
        for _ in 0..<fraction {
            digits += String(int(10))
        }
        return integer(digits: whole) + "." + digits
    }

    mutating func exponent() -> String {
        let mantissa = int(2) == 0 ? integer(digits: 1 + int(20)) : decimal(whole: 1 + int(18), fraction: 1 + int(18))
        let marker = int(2) == 0 ? "e" : "E"
        let sign = ["", "+", "-"][int(3)]
        var digits = ""
        for _ in 0..<(1 + int(4)) {
            digits += String(int(10))
        }
        return mantissa + marker + sign + digits
    }

    /// A number of any kind.
    mutating func number() -> String {
        switch int(10) {
        case 0..<4:
            integer(digits: 1 + int(int(4) == 0 ? 21 : 6))
        case 4..<8:
            decimal(whole: 1 + int(int(4) == 0 ? 19 : 4), fraction: 1 + int(int(4) == 0 ? 21 : 16))
        case 8:
            exponent()
        default:
            ["0", "-0", "0.0", "-0.0", "1e5", "0.5", "-1", "9223372036854775807", "-9223372036854775808", "18446744073709551615"][int(10)]
        }
    }

    private var state: UInt64

}
