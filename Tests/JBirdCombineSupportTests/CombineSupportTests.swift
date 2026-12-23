// JBird
// CombineSupportTests.swift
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

#if canImport(Combine)
    import Combine
    import Foundation
    import JBirdCodableSupport
    import JBirdCombineSupport
    import JBirdCore
    import Testing

    @Suite("Combine Support Tests")
    struct CombineSupportTests {

        struct Model: Codable, Equatable {
            let name: String
            let count: Int
        }

        static func output<P>(
            of publisher: P
        ) throws -> P.Output where P: Publisher {
            var result: Result<P.Output, any Error>?
            let cancellable = publisher.sink(
                receiveCompletion: { completion in
                    if case let .failure(error) = completion {
                        result = .failure(error)
                    }
                },
                receiveValue: { value in
                    result = .success(value)
                }
            )
            cancellable.cancel()
            return try #require(result).get()
        }

        static func encoded<Encoder>(
            _ value: some Encodable,
            using encoder: Encoder
        ) throws -> Data where Encoder: TopLevelEncoder, Encoder.Output == Data {
            try encoder.encode(value)
        }

        static func decoded<T, Decoder>(
            _ type: T.Type,
            from data: Data,
            using decoder: Decoder
        ) throws -> T where T: Decodable, Decoder: TopLevelDecoder, Decoder.Input == Data {
            try decoder.decode(type, from: data)
        }

        @Test("TopLevelEncoder Conformance")
        func topLevelEncoder() throws {
            let encoder = JSON.Encoder()
            encoder.outputFormatting = .sortedKeys
            let data = try Self.encoded(Model(name: "jbird", count: 3), using: encoder)
            #expect(String(decoding: data, as: UTF8.self) == #"{"count":3,"name":"jbird"}"#)
        }

        @Test("TopLevelDecoder Conformance")
        func topLevelDecoder() throws {
            let data = Data(#"{"name":"jbird","count":3}"#.utf8)
            let model = try Self.decoded(Model.self, from: data, using: JSON.Decoder())
            #expect(model == Model(name: "jbird", count: 3))
        }

        @Test("Encode Operator")
        func encodeOperator() throws {
            let encoder = JSON.Encoder()
            encoder.outputFormatting = .sortedKeys
            let data = try Self.output(of: Just(Model(name: "jbird", count: 3)).encode(encoder: encoder))
            #expect(String(decoding: data, as: UTF8.self) == #"{"count":3,"name":"jbird"}"#)
        }

        @Test("Decode Operator")
        func decodeOperator() throws {
            let data = Data(#"{"name":"jbird","count":3}"#.utf8)
            let model = try Self.output(of: Just(data).decode(type: Model.self, decoder: JSON.Decoder()))
            #expect(model == Model(name: "jbird", count: 3))
        }

        @Test("Round Trip Through A Pipeline")
        func roundTrip() throws {
            let models = [Model(name: "a", count: 1), Model(name: "b", count: 2)]
            let publisher = Just(models)
                .encode(encoder: JSON.Encoder())
                .decode(type: [Model].self, decoder: JSON.Decoder())
            #expect(try Self.output(of: publisher) == models)
        }

        @Test("Encode Operator Publishes Encoding Failures")
        func encodeFailure() {
            #expect(throws: EncodingError.self) {
                try Self.output(of: Just(Double.nan).encode(encoder: JSON.Encoder()))
            }
        }

        @Test("Decode Operator Publishes Decoding Failures")
        func decodeFailure() {
            let data = Data(#"{"name":1,"count":3}"#.utf8)
            #expect(throws: DecodingError.self) {
                try Self.output(of: Just(data).decode(type: Model.self, decoder: JSON.Decoder()))
            }
        }

    }
#endif
