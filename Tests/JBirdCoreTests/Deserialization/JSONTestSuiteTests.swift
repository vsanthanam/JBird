// JBird
// JSONTestSuiteTests.swift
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

@Suite("JSONTestSuite Tests")
struct JSONTestSuiteTests {

    @Test("Every File Is Present")
    func inventory() {
        #expect(Self.files.count { $0.hasPrefix("y_") } == 95)
        #expect(Self.files.count { $0.hasPrefix("n_") } == 188)
        #expect(Set(Self.files.filter { $0.hasPrefix("i_") }) == Set(Self.implementationDefined.keys))
        #expect(Self.files.count == 318)
    }

    @Test("Default Options", arguments: files)
    func defaultOptions(
        file: String
    ) throws {
        try expect(file, options: .default, differsFromDefault: [])
    }

    @Test("Allowing Invalid UTF-8", arguments: files)
    func allowInvalidUTF8(
        file: String
    ) throws {
        try expect(
            file,
            options: .default.union(.allowInvalidUTF8),
            differsFromDefault: [
                "i_string_UTF-8_invalid_sequence.json",
                "i_string_UTF8_surrogate_U+D800.json",
                "i_string_invalid_utf-8.json",
                "i_string_iso_latin_1.json",
                "i_string_lone_utf8_continuation_byte.json",
                "i_string_not_in_unicode_range.json",
                "i_string_overlong_sequence_2_bytes.json",
                "i_string_overlong_sequence_6_bytes.json",
                "i_string_overlong_sequence_6_bytes_null.json",
                "i_string_truncated-utf-8.json"
            ]
        )
    }

    @Test("Without A Byte Order Mark", arguments: files)
    func withoutByteOrderMark(
        file: String
    ) throws {
        try expect(
            file,
            options: .default.subtracting(.allowByteOrderMark),
            differsFromDefault: [
                "i_structure_UTF-8_BOM_empty_object.json"
            ]
        )
    }

    @Test("Without Fragments", arguments: files)
    func withoutFragments(
        file: String
    ) throws {
        try expect(
            file,
            options: .default.subtracting(.fragmentsAllowed),
            differsFromDefault: [
                "y_string_space.json",
                "y_structure_lonely_false.json",
                "y_structure_lonely_int.json",
                "y_structure_lonely_negative_real.json",
                "y_structure_lonely_null.json",
                "y_structure_lonely_string.json",
                "y_structure_lonely_true.json",
                "y_structure_string_empty.json"
            ]
        )
    }

    @Test("Requiring Minified Input", arguments: files)
    func requireMinified(
        file: String
    ) throws {
        try expect(
            file,
            options: .default.union(.requireMinified),
            differsFromDefault: [
                "y_array_arraysWithSpaces.json",
                "y_array_heterogeneous.json",
                "y_array_with_1_and_newline.json",
                "y_array_with_leading_space.json",
                "y_array_with_trailing_space.json",
                "y_number_after_space.json",
                "y_number_double_close_to_zero.json",
                "y_object.json",
                "y_object_escaped_null_in_key.json",
                "y_object_extreme_numbers.json",
                "y_object_long_strings.json",
                "y_object_string_unicode.json",
                "y_object_with_newlines.json",
                "y_string_in_array_with_leading_space.json",
                "y_structure_trailing_newline.json",
                "y_structure_whitespace_array.json"
            ]
        )
    }

    @Test("Requiring Unique Keys", arguments: files)
    func requireUniqueKeys(
        file: String
    ) throws {
        try expect(
            file,
            options: .default.union(.requireUniqueKeys),
            differsFromDefault: [
                "y_object_duplicated_key.json",
                "y_object_duplicated_key_and_value.json"
            ]
        )
    }

    @Test("Omitting Null Values", arguments: files)
    func omitNullValues(
        file: String
    ) throws {
        try expect(
            file,
            options: .default.union(.omitNullValues),
            differsFromDefault: [
                "y_structure_lonely_null.json"
            ]
        )
    }

    @Test("Ignoring The Recursion Depth Limit", arguments: files)
    func ignoreRecursionDepthLimit(
        file: String
    ) throws {
        try expect(
            file,
            options: .default.union(.ignoreRecursionDepthLimit),
            differsFromDefault: [
                "i_structure_500_nested_arrays.json"
            ]
        )
    }

    @Test("Tape Matches The Parser", arguments: files)
    func tape(
        file: String
    ) throws {
        let data = try Data(contentsOf: Self.directory.appendingPathComponent(file))
        DeserializationTests.expectTapeParity(data)
    }

    @Test("Tape Matches The Parser On Mutated Files", arguments: files)
    func mutatedTape(
        file: String
    ) throws {
        let original = try Data(contentsOf: Self.directory.appendingPathComponent(file))
        guard !original.isEmpty,
              original.count < 4096 else {
            return
        }
        var generator = DeserializationTests.SplitMix(seed: original.reduce(UInt64(original.count)) { ($0 ^ UInt64($1)) &* 0x100_0000_01B3 })
        let alphabet = Array("[]{}:,\"\\ \n\t0123456789.-+eE/bx\u{7F}".utf8) + Array("true false null".utf8) + [0x00, 0x1F, 0x80, 0xBF, 0xC2, 0xE0, 0xED, 0xF0, 0xF4, 0xFF]
        for _ in 0..<200 {
            var bytes = [UInt8](original)
            for _ in 0..<Int(generator.next() % 3 + 1) {
                let position = bytes.isEmpty ? 0 : Int(generator.next() % UInt64(bytes.count))
                let replacement = alphabet[Int(generator.next() % UInt64(alphabet.count))]
                switch generator.next() % 4 {
                case 0:
                    if !bytes.isEmpty {
                        bytes[position] = replacement
                    }
                case 1:
                    bytes.insert(replacement, at: position)
                case 2:
                    if !bytes.isEmpty {
                        bytes.remove(at: position)
                    }
                default:
                    bytes.removeLast(min(bytes.count, Int(generator.next() % 4)))
                }
            }
            DeserializationTests.expectTapeParity(Data(bytes))
        }
    }

    private static let directory: URL = {
        #if os(WASI)
            // `Bundle.main` traps on WASI, so the files are read from the checkout, which `swift test` maps into the sandbox.
            URL(
                fileURLWithPath: "Tests/JBirdCoreTests/Resources/JSONTestSuite/test_parsing",
                isDirectory: true
            )
        #else
            (Bundle.module.resourceURL ?? Bundle.module.bundleURL)
                .appendingPathComponent("JSONTestSuite", isDirectory: true)
                .appendingPathComponent("test_parsing", isDirectory: true)
        #endif
    }()

    private static let files = ((try? FileManager.default.contentsOfDirectory(atPath: directory.path)) ?? []).sorted()

    private static let implementationDefined = [
        "i_number_double_huge_neg_exp.json": true,
        "i_number_huge_exp.json": false,
        "i_number_neg_int_huge_exp.json": true,
        "i_number_pos_double_huge_exp.json": true,
        "i_number_real_neg_overflow.json": true,
        "i_number_real_pos_overflow.json": true,
        "i_number_real_underflow.json": true,
        "i_number_too_big_neg_int.json": true,
        "i_number_too_big_pos_int.json": true,
        "i_number_very_big_negative_int.json": true,
        "i_object_key_lone_2nd_surrogate.json": false,
        "i_string_1st_surrogate_but_2nd_missing.json": false,
        "i_string_1st_valid_surrogate_2nd_invalid.json": false,
        "i_string_UTF-16LE_with_BOM.json": false,
        "i_string_UTF-8_invalid_sequence.json": false,
        "i_string_UTF8_surrogate_U+D800.json": false,
        "i_string_incomplete_surrogate_and_escape_valid.json": false,
        "i_string_incomplete_surrogate_pair.json": false,
        "i_string_incomplete_surrogates_escape_valid.json": false,
        "i_string_invalid_lonely_surrogate.json": false,
        "i_string_invalid_surrogate.json": false,
        "i_string_invalid_utf-8.json": false,
        "i_string_inverted_surrogates_U+1D11E.json": false,
        "i_string_iso_latin_1.json": false,
        "i_string_lone_second_surrogate.json": false,
        "i_string_lone_utf8_continuation_byte.json": false,
        "i_string_not_in_unicode_range.json": false,
        "i_string_overlong_sequence_2_bytes.json": false,
        "i_string_overlong_sequence_6_bytes.json": false,
        "i_string_overlong_sequence_6_bytes_null.json": false,
        "i_string_truncated-utf-8.json": false,
        "i_string_utf16BE_no_BOM.json": false,
        "i_string_utf16LE_no_BOM.json": false,
        "i_structure_500_nested_arrays.json": false,
        "i_structure_UTF-8_BOM_empty_object.json": true
    ]

    private func expect(
        _ file: String,
        options: JSON.DeserializationOptions,
        differsFromDefault differences: Set<String>
    ) throws {
        let acceptedByDefault = if file.hasPrefix("y_") {
            true
        } else if file.hasPrefix("n_") {
            false
        } else {
            try #require(Self.implementationDefined[file] as Bool?)
        }
        let data = try Data(contentsOf: Self.directory.appendingPathComponent(file))
        let accepted: Bool
        do {
            _ = try JSON.value(for: data, options: options)
            accepted = true
        } catch is JSON.DeserializationError {
            accepted = false
        }
        #expect(accepted == (acceptedByDefault != differences.contains(file)))
    }

}
