// JBird
// Fuzzer.swift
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

private let stricterOptions: [JSON.DeserializationOptions] = [
    [],
    .default.union(.requireMinified),
    .default.union(.requireUniqueKeys)
]

private let unrelatedOptions: [JSON.DeserializationOptions] = [
    .default.union(.omitNullKeys),
    .default.union(.omitNullValues),
    .default.union([.omitNullKeys, .omitNullValues, .requireUniqueKeys])
]

private let serializationOptions: [JSON.SerializationOptions] = [
    .default,
    .default.union([.prettyPrinted, .sortedKeys]),
    .default.union([.escapeNonASCII, .escapeForwardSlash])
]

private func parse(
    _ data: Data,
    _ options: JSON.DeserializationOptions
) -> JSON? {
    try? JSON.value(
        for: data,
        options: options
    )
}

private func checkRoundTrip(
    _ value: JSON,
    _ options: JSON.SerializationOptions
) {
    let serialized: Data
    do {
        serialized = try JSON.data(
            from: value,
            options: options
        )
    } catch JSON.SerializationError.invalidFloat {
        return
    } catch {
        fatalError("Serialization with options \(options.rawValue) failed: \(error)")
    }
    guard let reparsed = parse(serialized, .default) else {
        fatalError("Output serialized with options \(options.rawValue) was rejected")
    }
    guard reparsed == value else {
        fatalError("Round trip with serialization options \(options.rawValue) changed the value")
    }
    guard reparsed.hashValue == value.hashValue else {
        fatalError("Round trip with serialization options \(options.rawValue) changed the hash value")
    }
}

private func convertNumbers(
    in value: JSON
) {
    switch value {
    case let .number(number):
        _ = number.unboxed()
        _ = try? number.convert(into: Int8.self)
        _ = try? number.convert(into: Int64.self)
        _ = try? number.convert(into: UInt64.self)
        _ = try? number.convert(into: Float.self)
        _ = try? number.convert(into: Decimal.self)
        guard let double = try? number.convert(into: Double.self) else {
            return
        }
        guard double.isFinite else {
            fatalError("A parsed number converted to a non-finite value")
        }
        guard number.hashValue == JSON.Number(double).hashValue else {
            fatalError("A number and its nearest double have different hash values")
        }
        guard JSON.Number(number.description) == number else {
            fatalError("A number is not equal to the number its description denotes")
        }
    case let .array(array):
        for element in array {
            convertNumbers(in: element)
        }
    case let .object(object):
        for element in object.values {
            convertNumbers(in: element)
        }
    case .null, .bool, .string:
        break
    }
}

private func references(
    _ data: Data,
    _ start: UnsafeRawPointer,
    _ count: Int
) -> Bool {
    data.withUnsafeBytes { buffer in
        buffer.baseAddress == start && buffer.count == count
    }
}

private func check(
    _ data: Data
) {
    let reference = parse(data, .default)

    for options in stricterOptions {
        guard let stricter = parse(data, options) else {
            continue
        }
        guard let reference else {
            fatalError("Accepted with options \(options.rawValue) but rejected with the default options")
        }
        guard stricter == reference else {
            fatalError("Options \(options.rawValue) produced a different value than the default options")
        }
    }

    let lenient = parse(data, .default.union(.allowInvalidUTF8))
    if let reference {
        guard let lenient else {
            fatalError("Accepted with the default options but rejected when invalid UTF-8 is allowed")
        }
        guard lenient == reference else {
            fatalError("Allowing invalid UTF-8 produced a different value than the default options")
        }
    }
    if let lenient {
        _ = lenient.description
        convertNumbers(in: lenient)
    }

    for options in unrelatedOptions {
        _ = parse(data, options)
    }

    let shallow = JSON.withRecursionDepthLimit(32) {
        parse(data, .default)
    }
    if let shallow {
        guard shallow == reference else {
            fatalError("A recursion depth limit produced a different value than the default options")
        }
    }

    guard let reference else {
        return
    }
    for options in serializationOptions {
        checkRoundTrip(reference, options)
    }
}

@_cdecl("LLVMFuzzerTestOneInput")
public func fuzz(
    _ start: UnsafePointer<UInt8>?,
    _ count: Int
) -> CInt {
    if let start, count > 0 {
        let direct = Data(
            bytesNoCopy: UnsafeMutableRawPointer(mutating: start),
            count: count,
            deallocator: .none
        )
        if references(direct, start, count) {
            check(direct)
            return 0
        }
    }

    // `Data` copies short inputs into inline storage even when asked not to, which would hide an over-read from
    // AddressSanitizer. A slice that does not start at zero keeps pointing at its buffer, so short inputs are placed
    // at the end of a padded allocation, where the first byte past the input is the first byte past the allocation.
    let padding = 16
    let buffer = UnsafeMutableRawPointer.allocate(
        byteCount: padding + count,
        alignment: 1
    )
    defer {
        buffer.deallocate()
    }
    buffer.initializeMemory(
        as: UInt8.self,
        repeating: 0,
        count: padding
    )
    if let start, count > 0 {
        (buffer + padding).copyMemory(
            from: start,
            byteCount: count
        )
    }
    let padded = Data(
        bytesNoCopy: buffer,
        count: padding + count,
        deallocator: .none
    )[padding...]
    guard references(padded, buffer + padding, count) else {
        fatalError("The input was copied out of its allocation")
    }
    check(padded)
    return 0
}
