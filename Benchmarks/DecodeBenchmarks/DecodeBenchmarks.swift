// JBird
// DecodeBenchmarks.swift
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

import Benchmark
import BenchmarkSupport
import Foundation
import JBird
import ReerJSON

enum Library: String, CaseIterable {
    case foundation
    case jbird
    case reerjson
}

func decode<Model>(
    _ type: Model.Type,
    with library: Library
) -> (Data) throws -> Void where Model: Decodable {
    switch library {
    case .foundation:
        let decoder = JSONDecoder()
        return {
            data in try blackHole(
                decoder.decode(
                    type,
                    from: data
                )
            )
        }
    case .jbird:
        let decoder = JBird.JSON.Decoder()
        return {
            data in try blackHole(
                decoder.decode(
                    type,
                    from: data
                )
            )
        }
    case .reerjson:
        let decoder = ReerJSONDecoder()
        return {
            data in try blackHole(
                decoder.decode(
                    type,
                    from: data
                )
            )
        }
    }
}

nonisolated(unsafe) let benchmarks = {
    Benchmark.defaultConfiguration.maxIterations = 1_000_000_000

    let library: Library = selectedLibrary()

    let inputs: [(String, (Data) throws -> Void)] = [
        ("64kb", decode([Record].self, with: library)),
        ("256kb", decode([Record].self, with: library)),
        ("512kb", decode([Record].self, with: library)),
        ("1mb", decode([Record].self, with: library)),
        ("5mb", decode([Record].self, with: library)),
        ("twitter", decode(Twitter.self, with: library)),
        ("canada", decode(Canada.self, with: library)),
        ("array", decode([Int].self, with: library)),
        ("integers", decode([Int].self, with: library)),
        ("numeric", decode([Double].self, with: library)),
        ("strings", decode([String].self, with: library))
    ]

    let setup: (() -> Void)? = switch library {
    case .foundation, .reerjson:
        nil
    case .jbird:
        { JBird.JSON.warmLimits() }
    }

    for (name, decode) in inputs {
        let data = Fixture.data(named: name)
        Benchmark("Decode (\(name))") { benchmark in
            for _ in benchmark.scaledIterations {
                try decode(data)
            }
        } setup: {
            setup?()
        }
    }
}
