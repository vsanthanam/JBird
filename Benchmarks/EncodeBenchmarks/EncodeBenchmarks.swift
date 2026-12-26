// JBird
// EncodeBenchmarks.swift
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

import Benchmark
import BenchmarkSupport
import Foundation
import JBird

enum Library: String, CaseIterable {
    case foundation
    case jbird
}

func encode<Model>(
    _ type: Model.Type,
    with library: Library
) -> (Data) throws -> () throws -> Void where Model: Codable {
    { data in
        let value = try JSONDecoder().decode(type, from: data)
        switch library {
        case .foundation:
            let encoder = JSONEncoder()
            return { try blackHole(encoder.encode(value)) }
        case .jbird:
            let encoder = JBird.JSON.Encoder()
            return { try blackHole(encoder.encode(value)) }
        }
    }
}

nonisolated(unsafe) let benchmarks = {
    Benchmark.defaultConfiguration.maxIterations = 1_000_000_000

    let library: Library = selectedLibrary()

    let inputs: [(String, (Data) throws -> () throws -> Void)] = [
        ("64kb", encode([Record].self, with: library)),
        ("256kb", encode([Record].self, with: library)),
        ("512kb", encode([Record].self, with: library)),
        ("1mb", encode([Record].self, with: library)),
        ("5mb", encode([Record].self, with: library)),
        ("twitter", encode(Twitter.self, with: library)),
        ("canada", encode(Canada.self, with: library)),
        ("array", encode([Int].self, with: library)),
        ("integers", encode([Int].self, with: library)),
        ("numeric", encode([Double].self, with: library)),
        ("strings", encode([String].self, with: library)),
        ("small", encode(Profile.self, with: library)),
        ("events", encode([Event].self, with: library)),
        ("dictionary", encode(Lookup.self, with: library)),
        ("tree", encode(SyntaxNode.self, with: library)),
        ("unicode", encode([String].self, with: library))
    ]

    for (name, prepare) in inputs {
        Benchmark("Encode (\(name))") { benchmark, encode in
            for _ in benchmark.scaledIterations {
                try encode()
            }
        } setup: {
            try prepare(Fixture.data(named: name))
        }
    }
}
