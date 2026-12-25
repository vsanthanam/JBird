// JBird
// ConcurrentParserTests.swift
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

#if canImport(Dispatch) && !os(WASI)

    import Foundation
    @testable import JBirdCore
    import Testing

    /// Large documents are parsed in segments, on several threads, and objects that are written the same way share their storage.
    ///
    /// These tests compare all of that against the parser going through a document once, from start to finish, without sharing anything.
    @Suite("Concurrent Parser Tests")
    struct ConcurrentParserTests {

        // MARK: - Segments

        @Test(
            "Segments Join Into The Value Of The Document",
            arguments: [48, 257, 1000, 10000],
            [false, true]
        )
        func records(
            segmentSize: Int,
            pretty: Bool
        ) throws {
            let data = Documents.records(count: 300, seed: 1, pretty: pretty)
            let expected = try reference(data).get()
            expectJoined(data, expected, segmentSize: segmentSize)
        }

        @Test(
            "Segments Join When Strings Look Like Boundaries",
            arguments: [48, 257, 1000]
        )
        func misleadingStrings(
            segmentSize: Int
        ) throws {
            let data = Documents.misleading(count: 2000, seed: 2)
            let expected = try reference(data).get()
            expectJoined(data, expected, segmentSize: segmentSize)
        }

        @Test(
            "Segments Join Inside Of Nested Arrays",
            arguments: [48, 257, 1000, 10000]
        )
        func coordinates(
            segmentSize: Int
        ) throws {
            let data = Documents.coordinates(rings: 150, seed: 3)
            let expected = try reference(data).get()
            expectJoined(data, expected, segmentSize: segmentSize)
        }

        @Test(
            "Segments Join Inside Of An Object",
            arguments: [48, 257, 1000, 10000],
            [false, true]
        )
        func members(
            segmentSize: Int,
            pretty: Bool
        ) throws {
            let data = Documents.members(count: 400, seed: 4, pretty: pretty)
            let expected = try reference(data).get()
            expectJoined(data, expected, segmentSize: segmentSize)
        }

        @Test("Segments Join When A Key Is Repeated In Another Segment")
        func repeatedKeys() throws {
            var text = #"{"first":1,"second":[1,2,3],"#
            for index in 0..<2000 {
                text += #""key\#(index % 700)":{"index":\#(index),"values":[\#(index),null,true]},"#
            }
            text += #""first":2,"second":{"replaced":true}}"#
            let data = Data(text.utf8)
            let expected = try reference(data).get()
            #expect(try expected["first"] == 2)
            for segmentSize in [64, 300, 5000] {
                expectJoined(data, expected, segmentSize: segmentSize)
            }
        }

        @Test("Segments Join When Strings Are Longer Than Segments")
        func longStrings() throws {
            var generator = Generator(seed: 5)
            var elements = [String]()
            for _ in 0..<60 {
                var content = ""
                for _ in 0..<(200 + generator.int(600)) {
                    content += generator.fragment()
                }
                elements.append("\"" + content + "\"")
                elements.append(generator.number())
            }
            let data = Data(("[" + elements.joined(separator: ",") + "]").utf8)
            let expected = try reference(data).get()
            for segmentSize in [48, 500, 4000] {
                expectJoined(data, expected, segmentSize: segmentSize)
            }
        }

        @Test("A Document That Is One Value Is Not Divided")
        func scalars() throws {
            let string = Data(("\"" + String(repeating: "abc,\\\"def\\\",", count: 5000) + "\"").utf8)
            let expected = try reference(string).get()
            if let value = fragmented(string, segmentSize: 100) {
                #expect(value == expected)
            }
            if let value = threaded(string, segmentSize: 100) {
                #expect(value == expected)
            }
        }

        // MARK: - Errors

        @Test(
            "Documents That Are Damaged Fail The Same Way",
            arguments: [11, 12, 13]
        )
        func damagedRecords(
            seed: UInt64
        ) {
            let data = Documents.records(count: 90, seed: seed, pretty: seed == 12)
            expectDamageIsNoticed(in: data, seed: seed, segmentSize: 700)
        }

        @Test("Documents That Repeat Themselves And Are Damaged Fail The Same Way")
        func damagedRepeats() {
            let data = Documents.repeated(unique: 12, copies: 20, seed: 14, pretty: false)
            expectDamageIsNoticed(in: data, seed: 14, segmentSize: 900)
        }

        @Test("Documents With Nested Arrays That Are Damaged Fail The Same Way")
        func damagedCoordinates() {
            let data = Documents.coordinates(rings: 40, seed: 15)
            expectDamageIsNoticed(in: data, seed: 15, segmentSize: 400)
        }

        @Test("Values After The End Of The Document Are Rejected")
        func trailingValues() {
            let document = String(decoding: Documents.records(count: 60, seed: 16, pretty: false), as: UTF8.self)
            for suffix in [",1", "]", "}", " x", ",", "[]", ":1", ",\"a\":1"] {
                let data = Data((document + suffix).utf8)
                let expected = reference(data)
                #expect(expected.isFailure)
                expectSame(data, expected, segmentSize: 500)
            }
            let padded = Data((" \n\t" + document + " \n\t ").utf8)
            let expected = reference(padded)
            #expect(expected.isSuccess)
            #expect(fragmented(padded, segmentSize: 500) == expected.value)
        }

        @Test("Missing Values Are Rejected")
        func missingValues() {
            let document = String(decoding: Documents.records(count: 60, seed: 17, pretty: false), as: UTF8.self)
            let replacements = [
                ("},{", "},,{"),
                ("},{", "}{"),
                ("},{", "},"),
                ("},{", "}],[{"),
                ("},{", "},{},{"),
                ("\":", "\""),
                ("\":", "\"::"),
                ("\",\"", "\":\""),
                ("[", "[,"),
                ("]", ",]"),
                ("}", ",}")
            ]
            for (target, replacement) in replacements {
                let ranges = document.ranges(of: target)
                for position in [ranges.count / 5, ranges.count / 2, ranges.count - 2] {
                    let range = ranges[position]
                    let data = Data((document[..<range.lowerBound] + replacement + document[range.upperBound...]).utf8)
                    expectSame(data, reference(data), segmentSize: 300)
                }
            }
        }

        @Test("The Documents Of The JSONTestSuite Parse Or Fail The Same Way")
        func suite() throws {
            let directory = (Bundle.module.resourceURL ?? Bundle.module.bundleURL)
                .appendingPathComponent("JSONTestSuite", isDirectory: true)
                .appendingPathComponent("test_parsing", isDirectory: true)
            let files = try FileManager.default.contentsOfDirectory(atPath: directory.path).sorted()
            #expect(files.count > 300)
            for file in files {
                let data = try Data(contentsOf: directory.appendingPathComponent(file))
                guard !data.isEmpty else {
                    continue
                }
                for options in [JSON.DeserializationOptions.default, JSON.DeserializationOptions.default.union(.allowInvalidUTF8)] {
                    let expected = reference(data, options: options, maxDepth: 512)
                    #expect(reference(data, options: options, maxDepth: 512, sharesRepeats: true) == expected, "\(file)")
                    for segmentSize in [3, 16] {
                        for value in [
                            fragmented(data, segmentSize: segmentSize, options: options, maxDepth: 512),
                            threaded(data, segmentSize: segmentSize, options: options, maxDepth: 512)
                        ] {
                            if let value {
                                #expect(.success(value) == expected, "\(file)")
                            }
                        }
                    }
                }
            }
        }

        // MARK: - Sharing

        @Test(
            "Objects That Repeat Are The Same Value",
            arguments: [false, true]
        )
        func sharing(
            pretty: Bool
        ) throws {
            let data = Documents.repeated(unique: 40, copies: 30, seed: 21, pretty: pretty)
            let expected = try reference(data).get()
            #expect(try reference(data, sharesRepeats: true).get() == expected)
            #expect(try JSON(data) == expected)
            for segmentSize in [300, 5000, 100_000] {
                expectJoined(data, expected, segmentSize: segmentSize)
            }
        }

        @Test("Objects That Share Storage Are Independent Of Each Other")
        func sharedStorage() throws {
            let unique = 25
            let data = Documents.repeated(unique: unique, copies: 40, seed: 22, pretty: false)
            let expected = try reference(data).get()
            guard case var .array(elements) = try JSON(data),
                  case let .array(expectedElements) = expected,
                  case var .object(first) = elements[0] else {
                Issue.record("The document is an array of objects")
                return
            }
            first["added"] = "value"
            first["id"] = nil
            elements[0] = .object(first)
            #expect(elements[0] != expectedElements[0])
            #expect(Array(elements.dropFirst()) == Array(expectedElements.dropFirst()))
            #expect(elements[unique] == expectedElements[0])
        }

        @Test("Strings That Repeat Are The Same Value")
        func sharedStrings() throws {
            var generator = Generator(seed: 23)
            let strings = (0..<300).map { _ in
                "\"" + (0..<(4 + generator.int(12))).map { _ in generator.fragment() }.joined() + "\""
            }
            var elements = [String]()
            for index in 0..<12000 {
                elements.append(strings[generator.int(strings.count)])
                elements.append("{\"index\":\(index),\"text\":\(strings[generator.int(strings.count)])}")
            }
            let data = Data(("[" + elements.joined(separator: ",") + "]").utf8)
            let expected = try reference(data).get()
            #expect(try reference(data, sharesRepeats: true).get() == expected)
            #expect(try JSON(data) == expected)
        }

        // MARK: - Limits And Options

        @Test("The Depth Limit Is Enforced The Same Way")
        func depthLimit() {
            let nested = #"{"a":{"b":{"c":[1,[2,[3,{"d":null}]],{"e":[true,{"f":{}}]}]}},"g":[[[[]]]]}"#
            let shallow = #"{"a":[1,2,3],"b":{"c":"d"}}"#
            var elements = [String]()
            for index in 0..<900 {
                elements.append(index % 3 == 0 ? nested : shallow)
                elements.append("[\(index),[\(index)]]")
            }
            let data = Data(("[" + elements.joined(separator: ",") + "]").utf8)
            var failures = 0
            for limit in 1...12 {
                let expected = reference(data, maxDepth: limit)
                if expected.isFailure {
                    failures += 1
                    #expect(expected == .failure(.depthLimitExceeded))
                }
                #expect(reference(data, maxDepth: limit, sharesRepeats: true) == expected)
                for segmentSize in [100, 2000] {
                    expectSame(data, expected, maxDepth: limit, segmentSize: segmentSize)
                }
                let result = outcome {
                    try JSON.withRecursionDepthLimit(limit) {
                        try JSON(data)
                    }
                }
                #expect(result == expected)
            }
            #expect(failures > 2)
            #expect(failures < 12)
        }

        @Test(
            "Options That Change Values Are Applied To Large Documents",
            arguments: [
                JSON.DeserializationOptions.omitNullKeys,
                JSON.DeserializationOptions.omitNullValues,
                JSON.DeserializationOptions.requireUniqueKeys,
                JSON.DeserializationOptions.requireMinified,
                JSON.DeserializationOptions.allowInvalidUTF8
            ]
        )
        func options(
            option: JSON.DeserializationOptions
        ) {
            let options = JSON.DeserializationOptions.default.union(option)
            for pretty in [false, true] {
                for data in [
                    Documents.records(count: 900, seed: 31, pretty: pretty),
                    Documents.repeated(unique: 30, copies: 40, seed: 32, pretty: pretty)
                ] {
                    let expected = reference(data, options: options)
                    let result = outcome {
                        try JSON.value(for: data, options: options)
                    }
                    #expect(result == expected)
                    #expect(reference(data, options: options, sharesRepeats: true) == expected)
                    // Segments are parsed without knowing what they are inside of, which leaves no way to tell what these options apply to.
                    if options.isDisjoint(with: [.omitNullKeys, .omitNullValues, .requireUniqueKeys]) {
                        expectSame(data, expected, options: options, segmentSize: 3000)
                    } else {
                        #expect(threaded(data, segmentSize: 3000, options: options) == nil)
                    }
                }
            }
        }

        @Test("Duplicate Keys Are Rejected In Large Documents")
        func duplicateKeys() {
            let document = String(decoding: Documents.records(count: 900, seed: 33, pretty: false), as: UTF8.self)
            let data = Data((document.dropLast() + #",{"a":1,"b":2,"a":3}]"#).utf8)
            let options = JSON.DeserializationOptions.default.union(.requireUniqueKeys)
            #expect(reference(data, options: options) == .failure(.duplicateKey))
            #expect(throws: JSON.DeserializationError.duplicateKey) {
                try JSON.value(for: data, options: options)
            }
            #expect(throws: Never.self) {
                try JSON.value(for: data)
            }
        }

        @Test("Invalid Unicode Is Rejected In Large Documents")
        func invalidUnicode() throws {
            var data = Documents.records(count: 700, seed: 34, pretty: false).dropLast()
            data.append(contentsOf: [0x2C, 0x22, 0xC3, 0x28, 0x22, 0x2C])
            data.append(Documents.records(count: 250, seed: 36, pretty: false).dropFirst())
            #expect(reference(data) == .failure(.invalidUnicode))
            #expect(throws: JSON.DeserializationError.invalidUnicode) {
                try JSON(data)
            }
            expectSame(data, reference(data), segmentSize: 2000)
            let options = JSON.DeserializationOptions.default.union(.allowInvalidUTF8)
            let expected = reference(data, options: options)
            #expect(expected.isSuccess)
            #expect(try JSON.value(for: data, options: options) == expected.value)
            expectSame(data, expected, options: options, segmentSize: 2000)
        }

        @Test("A Byte Order Mark Is Skipped In Large Documents")
        func byteOrderMark() throws {
            let data = Data([0xEF, 0xBB, 0xBF]) + Documents.records(count: 900, seed: 35, pretty: false)
            let expected = try reference(data).get()
            #expect(try JSON(data) == expected)
            expectJoined(data, expected, segmentSize: 1000)
            let options = JSON.DeserializationOptions.default.subtracting(.allowByteOrderMark)
            #expect(reference(data, options: options) == .failure(.invalidCharacter))
            #expect(throws: JSON.DeserializationError.invalidCharacter) {
                try JSON.value(for: data, options: options)
            }
            expectSame(data, reference(data, options: options), options: options, segmentSize: 1000)
        }

        // MARK: - Large Documents

        @Test(
            "Large Documents Are Parsed On Several Threads",
            arguments: [false, true]
        )
        func largeRecords(
            pretty: Bool
        ) throws {
            let data = Documents.records(count: 3000, seed: 41, pretty: pretty)
            #expect(data.count > JSON.ConcurrentParser.minimumInputSize * 2)
            let expected = try reference(data).get()
            for _ in 0..<5 {
                #expect(try JSON(data) == expected)
            }
            #expect(threaded(data, segmentSize: 20000) == expected)
        }

        @Test("Large Documents Of Numbers Are Parsed On Several Threads")
        func largeCoordinates() throws {
            let data = Documents.coordinates(rings: 1500, seed: 42)
            #expect(data.count > JSON.ConcurrentParser.minimumInputSize * 2)
            let expected = try reference(data).get()
            for _ in 0..<5 {
                #expect(try JSON(data) == expected)
            }
            #expect(threaded(data, segmentSize: 20000) == expected)
        }

        @Test("Large Documents Are Parsed From Several Threads At Once")
        func manyCallers() async throws {
            let documents = [
                Documents.records(count: 1500, seed: 43, pretty: false),
                Documents.coordinates(rings: 700, seed: 44),
                Documents.repeated(unique: 40, copies: 60, seed: 45, pretty: true)
            ]
            let expected = try documents.map { try reference($0).get() }
            try await withThrowingTaskGroup(of: Bool.self) { group in
                for index in 0..<24 {
                    let data = documents[index % documents.count]
                    let value = expected[index % documents.count]
                    group.addTask {
                        try JSON(data) == value
                    }
                }
                for try await matches in group {
                    #expect(matches)
                }
            }
        }

        // MARK: - Private

        /// The value that parsing a document produced, or the error that it failed with.
        private func outcome(
            of parse: () throws -> JSON
        ) -> Result<JSON, JSON.DeserializationError> {
            do {
                return try .success(parse())
            } catch let error as JSON.DeserializationError {
                return .failure(error)
            } catch {
                preconditionFailure("Parsing throws deserialization errors")
            }
        }

        /// Parse a document once, from start to finish, on this thread.
        private func reference(
            _ data: Data,
            options: JSON.DeserializationOptions = .default,
            maxDepth: Int = 0,
            sharesRepeats: Bool = false
        ) -> Result<JSON, JSON.DeserializationError> {
            data.withUnsafeBytes { buffer in
                let parser = JSON.Parser(
                    buffer.baseAddress.unsafelyUnwrapped.assumingMemoryBound(to: UInt8.self),
                    buffer.count,
                    options,
                    maxDepth,
                    sharesRepeats: sharesRepeats
                )
                do {
                    return try .success(parser.parse())
                } catch let error as JSON.DeserializationError {
                    return .failure(error)
                } catch {
                    preconditionFailure("The parser throws deserialization errors")
                }
            }
        }

        /// Parse every segment of a document by itself, with a parser that knows nothing about the others, and join what they found.
        ///
        /// This is what happens when every segment is taken by another thread, without any of the timing.
        private func fragmented(
            _ data: Data,
            segmentSize: Int,
            options: JSON.DeserializationOptions = .default,
            maxDepth: Int = 0
        ) -> JSON? {
            data.withUnsafeBytes { buffer in
                let start = buffer.baseAddress.unsafelyUnwrapped.assumingMemoryBound(to: UInt8.self)
                let boundaries = JSON.ConcurrentParser.boundaries(
                    in: start,
                    buffer.count,
                    segments: buffer.count / segmentSize
                )
                let fragmentCount = boundaries.count + 1
                let fragments = UnsafeMutablePointer<JSON.Fragment?>.allocate(capacity: fragmentCount)
                fragments.initialize(
                    repeating: nil,
                    count: fragmentCount
                )
                defer {
                    fragments.deinitialize(count: fragmentCount)
                    fragments.deallocate()
                }
                boundaries.withUnsafeBufferPointer { boundaries in
                    for index in 0..<fragmentCount {
                        var parser = JSON.Parser(
                            end: start + buffer.count,
                            options: options,
                            maxDepth: maxDepth,
                            sharesRepeats: index % 2 == 0,
                            boundaries: boundaries.baseAddress,
                            boundaryCount: boundaries.count
                        )
                        fragments[index] = parser.parseFragment(
                            index,
                            from: index == 0 ? start : boundaries[index - 1]
                        )
                    }
                }
                return JSON.ConcurrentParser.join(
                    fragments,
                    fragmentCount,
                    maxDepth
                )
            }
        }

        /// Parse a document on several threads, which are started right away, however small the document is.
        private func threaded(
            _ data: Data,
            segmentSize: Int,
            options: JSON.DeserializationOptions = .default,
            maxDepth: Int = 0
        ) -> JSON? {
            var tuning = JSON.ConcurrentParser.Tuning()
            tuning.maximumWorkers = 4
            tuning.processorCount = 4
            tuning.minimumHelpers = 1
            tuning.minimumWorkerSize = 1
            tuning.segmentsPerWorker = 1 << 20
            tuning.minimumSegmentSize = segmentSize
            tuning.unsharedBudget = 0
            tuning.minimumObjectCount = 0
            return data.withUnsafeBytes { buffer in
                JSON.ConcurrentParser.parse(
                    buffer.baseAddress.unsafelyUnwrapped.assumingMemoryBound(to: UInt8.self),
                    buffer.count,
                    options,
                    maxDepth,
                    tuning: tuning
                )
            }
        }

        /// Expect that the segments of a document that is valid join into the value that is expected.
        private func expectJoined(
            _ data: Data,
            _ expected: JSON,
            segmentSize: Int,
            sourceLocation: SourceLocation = #_sourceLocation
        ) {
            #expect(fragmented(data, segmentSize: segmentSize) == expected, sourceLocation: sourceLocation)
            let value = threaded(data, segmentSize: segmentSize)
            if data.count >= segmentSize * 4 {
                #expect(value == expected, sourceLocation: sourceLocation)
            } else if let value {
                #expect(value == expected, sourceLocation: sourceLocation)
            }
        }

        /// Expect that a document either parses into the value that is expected, or is left to the parser that goes through it from start to finish.
        ///
        /// A document that does not parse is always left to that parser, which is what reports the error.
        private func expectSame(
            _ data: Data,
            _ expected: Result<JSON, JSON.DeserializationError>,
            options: JSON.DeserializationOptions = .default,
            maxDepth: Int = 0,
            segmentSize: Int,
            sourceLocation: SourceLocation = #_sourceLocation
        ) {
            let joined = [
                fragmented(data, segmentSize: segmentSize, options: options, maxDepth: maxDepth),
                threaded(data, segmentSize: segmentSize, options: options, maxDepth: maxDepth)
            ]
            for value in joined {
                if let value {
                    #expect(.success(value) == expected, sourceLocation: sourceLocation)
                }
            }
        }

        /// Damage a document in a lot of ways, one at a time, and expect that each one is noticed, and reported the way it is without segments or sharing.
        private func expectDamageIsNoticed(
            in data: Data,
            seed: UInt64,
            segmentSize: Int,
            sourceLocation: SourceLocation = #_sourceLocation
        ) {
            let letters = ["e", "E", "t", "f", "n", "u"].map { UInt8(ascii: $0) }
            let replacements = Array("{}[],:\"\\ \n0123456789-.".utf8) + letters + [0x00, 0x7F, 0xFF, 0xC3]
            var generator = Generator(seed: seed)
            var failures = 0
            for _ in 0..<160 {
                var bytes = [UInt8](data)
                let position = generator.int(bytes.count)
                switch generator.int(4) {
                case 0:
                    bytes.remove(at: position)
                case 1:
                    bytes.insert(replacements[generator.int(replacements.count)], at: position)
                case 2:
                    bytes.removeLast(bytes.count - position)
                default:
                    bytes[position] = replacements[generator.int(replacements.count)]
                }
                let damaged = Data(bytes)
                let expected = reference(damaged)
                if expected.isFailure {
                    failures += 1
                }
                #expect(reference(damaged, sharesRepeats: true) == expected, sourceLocation: sourceLocation)
                expectSame(damaged, expected, segmentSize: segmentSize, sourceLocation: sourceLocation)
            }
            #expect(failures > 80, sourceLocation: sourceLocation)
        }

    }

    /// A source of numbers that are the same every time the tests run.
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

        /// A piece of the content of a string, as it is written in a document.
        mutating func fragment() -> String {
            let fragments = [
                "a", "bc", "def", "Hello", "world", " ", " ", "0", "42", "-",
                ",", "1,2", "\\\",\\\"", "],[", "},{", "[", "{", ":", "\\\\", "\\\"",
                "\\n", "\\t", "\\/", "\\u00e9", "\\ud83d\\ude00", "é", "日本語", "😀", "ß", "\\\\\\\""
            ]
            return fragments[int(fragments.count)]
        }

        mutating func string() -> String {
            var content = ""
            for _ in 0..<int(14) {
                content += fragment()
            }
            return "\"" + content + "\""
        }

        mutating func number() -> String {
            switch int(8) {
            case 0:
                "0"
            case 1:
                "-\(int(1000))"
            case 2:
                "\(next() >> 1)"
            case 3:
                "\(int(100_000)).\(int(1_000_000))"
            case 4:
                "-\(int(180)).\(next() % 100_000_000_000_000)"
            case 5:
                "\(int(10)).\(int(1000))e\(int(40) - 20)"
            case 6:
                "\(next())\(next())"
            default:
                "\(int(1_000_000))"
            }
        }

        mutating func value(
            depth: Int
        ) -> String {
            switch int(depth > 0 ? 10 : 6) {
            case 0:
                "null"
            case 1:
                "true"
            case 2:
                "false"
            case 3, 4:
                number()
            case 5:
                string()
            case 6, 7:
                "[" + (0..<int(6)).map { _ in value(depth: depth - 1) }.joined(separator: ",") + "]"
            default:
                "{" + (0..<int(5)).map { index in "\"k\(index)\":" + value(depth: depth - 1) }.joined(separator: ",") + "}"
            }
        }

        mutating func record(
            _ index: Int
        ) -> String {
            var members = [
                "\"id\":\(index)",
                "\"name\":" + string(),
                "\"tags\":[" + (0..<int(5)).map { _ in string() }.joined(separator: ",") + "]",
                "\"location\":{\"lat\":" + number() + ",\"lon\":" + number() + "}",
                "\"payload\":" + value(depth: 3),
                "\"active\":" + (int(2) == 0 ? "true" : "false"),
                "\"parent\":null"
            ]
            if int(4) == 0 {
                members.append("\"extra\":" + value(depth: 2))
            }
            return "{" + members.joined(separator: ",") + "}"
        }

        private var state: UInt64

    }

    private enum Documents {

        /// An array of objects that are all different.
        static func records(
            count: Int,
            seed: UInt64,
            pretty: Bool
        ) -> Data {
            var generator = Generator(seed: seed)
            let records = (0..<count).map { generator.record($0) }
            return data("[" + records.joined(separator: ",") + "]", pretty: pretty)
        }

        /// An array of a few objects, over and over.
        static func repeated(
            unique: Int,
            copies: Int,
            seed: UInt64,
            pretty: Bool
        ) -> Data {
            var generator = Generator(seed: seed)
            let records = (0..<unique).map { generator.record($0) }
            let repeated = (0..<(unique * copies)).map { records[$0 % unique] }
            return data("[" + repeated.joined(separator: ",") + "]", pretty: pretty)
        }

        /// An array of strings that have the characters that are in between values inside of them.
        static func misleading(
            count: Int,
            seed: UInt64
        ) -> Data {
            var generator = Generator(seed: seed)
            let strings = (0..<count).map { index in
                index % 7 == 0 ? "[" + generator.string() + "," + generator.number() + "]" : generator.string()
            }
            return Data(("[" + strings.joined(separator: ",") + "]").utf8)
        }

        /// A few objects around deeply nested arrays of pairs of numbers.
        static func coordinates(
            rings: Int,
            seed: UInt64
        ) -> Data {
            var generator = Generator(seed: seed)
            let rings = (0..<rings).map { _ in
                "[" + (0..<(3 + generator.int(60))).map { _ in
                    "[-\(generator.int(180)).\(generator.next() % 1_000_000_000_000_000),\(generator.int(90)).\(generator.next() % 1_000_000_000_000_000)]"
                }.joined(separator: ",") + "]"
            }
            return Data((#"{"type":"FeatureCollection","features":[{"type":"Feature","properties":{"name":"Somewhere"},"geometry":{"type":"Polygon","coordinates":["# + rings.joined(separator: ",") + "]}}]}").utf8)
        }

        /// An object with a lot of members.
        static func members(
            count: Int,
            seed: UInt64,
            pretty: Bool
        ) -> Data {
            var generator = Generator(seed: seed)
            let members = (0..<count).map { index in
                "\"member\(index)\":" + generator.value(depth: 3)
            }
            return data("{" + members.joined(separator: ",") + "}", pretty: pretty)
        }

        /// Add whitespace in between the values of a document that has none.
        private static func data(
            _ document: String,
            pretty: Bool
        ) -> Data {
            guard pretty else {
                return Data(document.utf8)
            }
            var bytes = [UInt8]()
            var isInString = false
            var isEscaped = false
            var depth = 0
            for byte in document.utf8 {
                if isInString {
                    bytes.append(byte)
                    if isEscaped {
                        isEscaped = false
                    } else if byte == UInt8(ascii: "\\") {
                        isEscaped = true
                    } else if byte == UInt8(ascii: "\"") {
                        isInString = false
                    }
                    continue
                }
                switch byte {
                case UInt8(ascii: "\""):
                    isInString = true
                    bytes.append(byte)
                case UInt8(ascii: "{"), UInt8(ascii: "["):
                    depth += 1
                    bytes.append(byte)
                    bytes.append(UInt8(ascii: "\n"))
                    bytes.append(contentsOf: repeatElement(UInt8(ascii: " "), count: depth * 2))
                case UInt8(ascii: "}"), UInt8(ascii: "]"):
                    depth -= 1
                    bytes.append(UInt8(ascii: "\n"))
                    bytes.append(contentsOf: repeatElement(UInt8(ascii: " "), count: depth * 2))
                    bytes.append(byte)
                case UInt8(ascii: ","):
                    bytes.append(byte)
                    bytes.append(UInt8(ascii: "\n"))
                    bytes.append(contentsOf: repeatElement(UInt8(ascii: " "), count: depth * 2))
                case UInt8(ascii: ":"):
                    bytes.append(byte)
                    bytes.append(UInt8(ascii: " "))
                default:
                    bytes.append(byte)
                }
            }
            return Data(bytes)
        }

    }

    extension Result {

        fileprivate var isSuccess: Bool {
            value != nil
        }

        fileprivate var isFailure: Bool {
            value == nil
        }

        fileprivate var value: Success? {
            try? get()
        }

    }

#endif
