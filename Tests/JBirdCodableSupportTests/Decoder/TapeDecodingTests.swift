// JBird
// TapeDecodingTests.swift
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

@Suite("Tape Decoding Tests")
struct TapeDecodingTests {

    struct AnyKey: CodingKey {

        init(_ stringValue: String) {
            self.stringValue = stringValue
        }

        init?(stringValue: String) {
            self.stringValue = stringValue
        }

        init?(intValue: Int) {
            nil
        }

        var stringValue: String

        var intValue: Int? {
            nil
        }

    }

    /// The members of an object, read in an order that is given, with the keys that the object says that it has.
    struct Members: Decodable {

        init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: AnyKey.self)
            keys = container.allKeys.map(\.stringValue).sorted()
            let order = decoder.userInfo[Members.order] as? [String] ?? keys
            var values: [String: Int] = [:]
            for key in order {
                values[key] = try container.decodeIfPresent(Int.self, forKey: AnyKey(key))
            }
            self.values = values
        }

        static let order = CodingUserInfoKey(rawValue: "order")!

        let keys: [String]
        let values: [String: Int]

    }

    private func members(
        of document: String,
        order: [String]? = nil
    ) throws -> Members {
        let decoder = JSON.Decoder()
        if let order {
            decoder.userInfo[Members.order] = order
        }
        return try decoder.decode(
            Members.self,
            from: Data(document.utf8)
        )
    }

    @Test("The last member with a key is the one that is decoded", arguments: [4, 16, 17, 40, 300])
    func duplicateKeys(_ count: Int) throws {
        let first = (0..<count).map { #""key\#($0)":\#($0)"# }
        let second = (0..<count).reversed().map { #""key\#($0)":\#($0 + 1000)"# }
        let third = stride(from: 0, to: count, by: 3).map { #""key\#($0)":\#($0 + 2000)"# }
        let document = "{" + (first + second + third).joined(separator: ",") + "}"
        let names = (0..<count).map { "key\($0)" }
        var expected: [String: Int] = [:]
        for index in 0..<count {
            expected["key\(index)"] = index % 3 == 0 ? index + 2000 : index + 1000
        }
        for order in [names, names.reversed(), names.shuffled(), names + names, ["missing"] + names + ["absent"]] {
            let members = try members(
                of: document,
                order: order
            )
            #expect(members.values == expected)
            #expect(members.keys == names.sorted())
        }
        let json = try JSON.value(for: document)
        #expect(try json.convert(into: [String: Int].self) == expected)
    }

    @Test("Members are found in any order, and members that an object does not have are not", arguments: [0, 1, 2, 15, 16, 17, 33, 64, 65, 1000])
    func lookup(_ count: Int) throws {
        let names = (0..<count).map { "member_\($0)_\(String(repeating: "x", count: $0 % 23))" }
        let document = "{" + names.enumerated().map { #""\#($1)":\#($0)"# }.joined(separator: ",") + "}"
        let expected = Dictionary(uniqueKeysWithValues: names.enumerated().map { ($1, $0) })
        let absent = ["", "member", "member_0", "member_\(count)_", "MEMBER_0_", "member_0_\u{0}"]
        for order in [names, names.reversed(), names.shuffled(), absent + names.shuffled() + absent] {
            let members = try members(
                of: document,
                order: order
            )
            #expect(members.values == expected)
            #expect(members.keys == names.sorted())
        }
    }

    @Test("Keys that are equal as strings are the same key, whatever their bytes are", arguments: [0, 20])
    func equalKeys(_ padding: Int) throws {
        let more = (0..<padding).map { #","pad\#($0)":\#($0)"# }.joined()
        let composed = "caf\u{e9}"
        let decomposed = "cafe\u{301}"
        for (document, expected) in [
            (#"{"\#(composed)":1,"x":3\#(more)}"#, 1),
            (#"{"\#(decomposed)":1,"x":3\#(more)}"#, 1),
            (#"{"\#(composed)":1,"\#(decomposed)":2\#(more)}"#, 2),
            (#"{"\#(decomposed)":1,"x":3,"\#(composed)":2\#(more)}"#, 2),
            (#"{"caf\u00e9":1,"x":3,"cafe\u0301":2\#(more)}"#, 2)
        ] {
            for key in [composed, decomposed] {
                let members = try members(
                    of: document,
                    order: [key, "x", key]
                )
                #expect(members.values[key] == expected)
                #expect(members.keys.filter { $0 == composed }.count == 1)
                #expect(members.keys.count == (document.contains(#""x""#) ? 2 : 1) + padding)
            }
        }
        // The Kelvin sign is equal to the letter that it looks like.
        for (document, key, expected) in [
            (#"{"K":1\#(more)}"#, "\u{212A}", 1),
            (#"{"\#u{212A}":1\#(more)}"#, "K", 1),
            (#"{"K":1,"\#u{212A}":2\#(more)}"#, "K", 2),
            (#"{"\#u{212A}":1,"K":2\#(more)}"#, "\u{212A}", 2),
            (#"{"K":1,"k":2\#(more)}"#, "\u{212A}", 1)
        ] {
            let members = try members(
                of: document,
                order: [key]
            )
            #expect(members.values[key] == expected)
        }
    }

    @Test("Keys are compared without their escapes")
    func escapedKeys() throws {
        let members = try members(
            of: #"{"\u0061":1,"b\nc":2,"\"":3,"":4,"a":5,"\ud83d\ude00":6}"#,
            order: ["a", "b\nc", "\"", "", "\u{1F600}", "\\u0061"]
        )
        #expect(members.values == ["a": 5, "b\nc": 2, "\"": 3, "": 4, "\u{1F600}": 6])
        #expect(members.keys == ["", "\"", "a", "b\nc", "\u{1F600}"])
    }

    @Test("Key decoding strategies see every key that is written")
    func keyStrategies() throws {
        struct Model: Decodable, Equatable {
            let firstName: String
            let lastName: String?
            let nestedValue: Nested

            struct Nested: Decodable, Equatable {
                let innerKey: [Int]
            }
        }
        let document = Data(#"{"first_name":"a","nested_value":{"inner_key":[1,2],"unused_key":null},"first_name":"b"}"#.utf8)
        let snake = JSON.Decoder()
        snake.keyDecodingStrategy = .convertFromSnakeCase
        #expect(try snake.decode(Model.self, from: document) == Model(firstName: "b", lastName: nil, nestedValue: .init(innerKey: [1, 2])))
        let custom = JSON.Decoder()
        custom.keyDecodingStrategy = .custom { path in
            AnyKey("\(path.count):\(path.last!.stringValue)")
        }
        let members = try custom.decode(
            [String: Members].self,
            from: Data(#"{"a":{"b":1,"c":2}}"#.utf8)
        )
        #expect(members["1:a"]?.values == ["2:b": 1, "2:c": 2])
        #expect(throws: DecodingError.self) {
            try JSON.Decoder().decode(Model.self, from: document)
        }
    }

    /// Something that keeps the decoder that it is decoded with.
    final class Keeper: Decodable {

        init(from decoder: any Decoder) throws {
            self.decoder = decoder
            keyed = try? decoder.container(keyedBy: AnyKey.self)
            unkeyed = try? decoder.unkeyedContainer()
            single = try decoder.singleValueContainer()
        }

        let decoder: any Decoder
        let keyed: KeyedDecodingContainer<AnyKey>?
        var unkeyed: (any UnkeyedDecodingContainer)?
        let single: any SingleValueDecodingContainer

    }

    @Test("A decoder that is kept can be used after the data that it decodes is gone")
    func keptDecoder() throws {
        func decode() throws -> Keeper {
            var bytes = Array(#"{"name":"a string that is too long to be kept in place","escaped":"line\nbreak","list":["first","second",{"deep":"third"}],"wide":"caf\#u{e9}"}"#.utf8)
            defer {
                // The bytes are not what they were when the decoder is used.
                bytes.withUnsafeMutableBufferPointer { buffer in
                    buffer.update(repeating: 0x58)
                }
            }
            return try bytes.withUnsafeMutableBufferPointer { buffer in
                let data = Data(
                    bytesNoCopy: buffer.baseAddress!,
                    count: buffer.count,
                    deallocator: .none
                )
                return try JSON.Decoder().decode(Keeper.self, from: data)
            }
        }
        let keeper = try decode()
        let keyed = try #require(keeper.keyed)
        #expect(keyed.allKeys.map(\.stringValue).sorted() == ["escaped", "list", "name", "wide"])
        #expect(try keyed.decode(String.self, forKey: AnyKey("name")) == "a string that is too long to be kept in place")
        #expect(try keyed.decode(String.self, forKey: AnyKey("escaped")) == "line\nbreak")
        #expect(try keyed.decode(String.self, forKey: AnyKey("wide")) == "caf\u{e9}")
        let list = try keyed.decode(Keeper.self, forKey: AnyKey("list"))
        var elements = try #require(list.unkeyed)
        #expect(try elements.decode(String.self) == "first")
        #expect(try elements.decode(String.self) == "second")
        #expect(try elements.decode([String: String].self) == ["deep": "third"])
        #expect(elements.isAtEnd)
        #expect(list.decoder.codingPath.map(\.stringValue) == ["list"])
        #expect(try keeper.decoder.container(keyedBy: AnyKey.self).decode(String.self, forKey: AnyKey("escaped")) == "line\nbreak")
        #expect(keeper.decoder.codingPath.isEmpty)
    }

    @Test("A decoder of an element that is kept is not used for the element after it")
    func keptElements() throws {
        let document = Data(#"[{"value":"zero"},{"value":"one"},["two"],"three",{"value":"four"}]"#.utf8)
        let keepers = try JSON.Decoder().decode([Keeper].self, from: document)
        #expect(keepers.count == 5)
        for (index, keeper) in keepers.enumerated() {
            #expect(keeper.decoder.codingPath.map(\.intValue) == [index])
        }
        #expect(try keepers[0].keyed?.decode(String.self, forKey: AnyKey("value")) == "zero")
        #expect(try keepers[1].keyed?.decode(String.self, forKey: AnyKey("value")) == "one")
        #expect(try keepers[2].unkeyed?.decode(String.self) == "two")
        #expect(try keepers[3].single.decode(String.self) == "three")
        #expect(try keepers[4].keyed?.decode(String.self, forKey: AnyKey("value")) == "four")
    }

    @Test("The path to an element is right when the decoder of the element before it is used again")
    func elementPaths() throws {
        struct Element: Decodable {
            let value: Int
            let nested: [Inner]?

            struct Inner: Decodable {
                let flag: Bool
            }
        }
        let document = Data(#"[{"value":0},{"value":1,"nested":[{"flag":true},{"flag":false},{"flag":"no"}]},{"value":2}]"#.utf8)
        do {
            _ = try JSON.Decoder().decode([Element].self, from: document)
            Issue.record("Expected an error")
        } catch let DecodingError.typeMismatch(_, context) {
            #expect(context.codingPath.map { $0.intValue.map(String.init) ?? $0.stringValue } == ["1", "nested", "2", "flag"])
        }
        do {
            _ = try JSON.Decoder().decode([Element].self, from: Data(#"[{"value":0},{"value":1},{"other":2}]"#.utf8))
            Issue.record("Expected an error")
        } catch let DecodingError.keyNotFound(key, context) {
            #expect(key.stringValue == "value")
            #expect(context.codingPath.map { $0.intValue.map(String.init) ?? $0.stringValue } == ["2", "value"])
        }
    }

    @Test("Text that is not UTF-8 is an error even if it is never decoded")
    func invalidText() throws {
        struct Model: Decodable {
            let used: Int
        }
        let document = Data(Array(#"{"used":1,"unused":""#.utf8) + [0xFF, 0xFE] + Array(#""}"#.utf8))
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try JSON.Decoder().decode(Model.self, from: document)
        }
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try JSON.Decoder().decode(Model.self, from: Data(Array(#"{"used":1,""#.utf8) + [0xC0, 0xAF] + Array(#"":2}"#.utf8)))
        }
        #expect(throws: JSON.DeserializationError.self) {
            try JSON.Decoder().decode(Model.self, from: Data())
        }
        #expect(throws: JSON.DeserializationError.self) {
            try JSON.Decoder().decode(Model.self, from: Data(#"{"used":1,}"#.utf8))
        }
    }

    @Test("Text that is not UTF-8 is the error, whatever is done with it and whatever else is wrong")
    func invalidDecodedText() throws {
        struct Forgiving: Decodable {
            init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: AnyKey.self)
                text = try? container.decode(String.self, forKey: AnyKey("text"))
                other = try? container.decode(String.self, forKey: AnyKey("other"))
            }

            let text: String?
            let other: String?
        }
        struct Strict: Decodable {
            let number: Int
            let text: String
        }
        func document(
            _ prefix: String,
            _ suffix: String
        ) -> Data {
            Data(Array(prefix.utf8) + [0xE9, 0x21] + Array(suffix.utf8))
        }
        let decoder = JSON.Decoder()
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try decoder.decode([String].self, from: document(#"["é",""#, #"","after"]"#))
        }
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try decoder.decode(String.self, from: document(#"""#, #"""#))
        }
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try decoder.decode(JSON.self, from: document(#"{"a":[""#, #""]}"#))
        }
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try decoder.decode([String: String].self, from: document(#"{"a":""#, #""}"#))
        }
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try decoder.decode(Forgiving.self, from: document(#"{"text":""#, #"","other":"é"}"#))
        }
        // The document is wrong before anything is decoded, so what is wrong with the document is the error, and not what the type finds.
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try decoder.decode(Strict.self, from: document(#"{"number":"one","text":""#, #""}"#))
        }
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try decoder.decode(Strict.self, from: document(#"{"text":""#, #"","number":"one"}"#))
        }
        #expect(throws: JSON.DeserializationError.invalidUnicode) {
            try decoder.decode(Strict.self, from: document(#"{"text":""#, #""}"#))
        }
        #expect(throws: DecodingError.self) {
            try decoder.decode(Strict.self, from: Data(#"{"number":"one","text":"é"}"#.utf8))
        }
    }

    @Test("Text that is not ASCII is decoded as it is written, wherever it is")
    func wideText() throws {
        struct Model: Decodable, Equatable {
            let raw: String
            let escaped: String
            let mixed: String
            let list: [String]
            let optional: String?
            let json: JSON
        }
        let document = #"{"raw":"日本語","escaped":"\u65e5\u672c\u8a9e","mixed":"é\u00e9\n😀","list":["Ω","\u03a9","plain"],"#
            + #""optional":"ж","json":{"k":["я","\u044f"]}}"#
        let decoder = JSON.Decoder()
        let model = try decoder.decode(Model.self, from: Data(document.utf8))
        #expect(
            model == Model(
                raw: "日本語",
                escaped: "日本語",
                mixed: "éé\n😀",
                list: ["Ω", "Ω", "plain"],
                optional: "ж",
                json: ["k": ["я", "я"]]
            )
        )
        #expect(try decoder.decode([String].self, from: Data(#"["日本語","\u65e5","é\u00e9"]"#.utf8)) == ["日本語", "日", "éé"])
        #expect(try decoder.decode([String?].self, from: Data(#"["日本語",null]"#.utf8)) == ["日本語", nil])
    }

    @Test("A super decoder decodes the member named super, or the object if there is none")
    func superDecoder() throws {
        struct Model: Decodable {
            init(from decoder: any Decoder) throws {
                let container = try decoder.container(keyedBy: AnyKey.self)
                let parent = try container.superDecoder()
                path = parent.codingPath.map(\.stringValue)
                keys = try parent.container(keyedBy: AnyKey.self).allKeys.map(\.stringValue).sorted()
            }

            let path: [String]
            let keys: [String]
        }
        let decoder = JSON.Decoder()
        var model = try decoder.decode(Model.self, from: Data(#"{"a":1,"super":{"b":2,"c":3}}"#.utf8))
        #expect(model.path == ["super"])
        #expect(model.keys == ["b", "c"])
        model = try decoder.decode(Model.self, from: Data(#"{"a":1,"other":{"b":2}}"#.utf8))
        #expect(model.keys == ["a", "other"])
        model = try decoder.decode(Model.self, from: Data(#"{"super":{"first":1},"super":{"last":2}}"#.utf8))
        #expect(model.keys == ["last"])
        decoder.keyDecodingStrategy = .custom { path in
            AnyKey(path.last!.stringValue.uppercased())
        }
        model = try decoder.decode(Model.self, from: Data(#"{"a":1,"super":{"b":2}}"#.utf8))
        #expect(model.keys == ["B"])
        let large = "{" + (0..<40).map { #""key\#($0)":\#($0)"# }.joined(separator: ",") + #","super":{"inside":1}}"#
        model = try JSON.Decoder().decode(Model.self, from: Data(large.utf8))
        #expect(model.keys == ["inside"])
    }

    @Test("Arrays of numbers, strings and booleans are decoded whether or not every element fits")
    func primitiveArrays() throws {
        let decoder = JSON.Decoder()
        #expect(try decoder.decode([Int].self, from: Data("[1,-2,3.0,4e2]".utf8)) == [1, -2, 3, 400])
        #expect(try decoder.decode([UInt8].self, from: Data("[0,255]".utf8)) == [0, 255])
        #expect(try decoder.decode([Double].self, from: Data("[1,2.5,-3e-2,18446744073709551616]".utf8)) == [1, 2.5, -3e-2, 18_446_744_073_709_551_616])
        #expect(try decoder.decode([Float].self, from: Data("[1,2.5]".utf8)) == [1, 2.5])
        #expect(try decoder.decode([String].self, from: Data(#"["a","b\nc","caf\u00e9",""]"#.utf8)) == ["a", "b\nc", "caf\u{e9}", ""])
        #expect(try decoder.decode([Bool].self, from: Data("[true,false]".utf8)) == [true, false])
        #expect(try decoder.decode([Int].self, from: Data("[]".utf8)).isEmpty)
        #expect(try decoder.decode([[Int]].self, from: Data("[[1],[],[2,3]]".utf8)) == [[1], [], [2, 3]])
        #expect(try decoder.decode([Int?].self, from: Data("[1,null,3]".utf8)) == [1, nil, 3])
        for document in ["[1,256]", "[1,-1]", "[1,2.5]", #"[1,"2"]"#, "[1,[2]]", "[1,{}]", "[1,null]", "[1,true]"] {
            do {
                _ = try decoder.decode([UInt8].self, from: Data(document.utf8))
                Issue.record("Expected an error for \(document)")
            } catch let error as DecodingError {
                guard case let .dataCorrupted(context) = error else {
                    guard case let .typeMismatch(_, context) = error else {
                        Issue.record("Unexpected error \(error)")
                        continue
                    }
                    #expect(context.codingPath.map(\.intValue) == [1])
                    continue
                }
                #expect(context.codingPath.map(\.intValue) == [1])
            }
        }
        decoder.nonConformingFloatDecodingStrategy = .convertFromString(positiveInfinity: "+inf", negativeInfinity: "-inf", nan: "nan")
        let doubles = try decoder.decode([Double].self, from: Data(#"[1,"+inf","-inf","nan"]"#.utf8))
        #expect(doubles[0] == 1)
        #expect(doubles[1] == .infinity)
        #expect(doubles[2] == -.infinity)
        #expect(doubles[3].isNaN)
    }

}
