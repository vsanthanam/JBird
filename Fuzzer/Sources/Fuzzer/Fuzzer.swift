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
import JBirdCodableSupport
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

private struct Key: CodingKey {

    init(
        _ stringValue: String
    ) {
        self.stringValue = stringValue
    }

    init?(
        stringValue: String
    ) {
        self.stringValue = stringValue
    }

    init?(
        intValue: Int
    ) {
        nil
    }

    let stringValue: String

    var intValue: Int? {
        nil
    }

}

private struct Numbers {

    init(
        from container: any SingleValueDecodingContainer
    ) {
        signed = try? container.decode(Int64.self)
        unsigned = try? container.decode(UInt64.self)
        double = try? container.decode(Double.self)
        decimal = try? container.decode(Decimal.self)
    }

    let signed: Int64?
    let unsigned: UInt64?
    let double: Double?
    let decimal: Decimal?

    func agrees(
        with number: JSON.Number
    ) -> Bool {
        signed == (try? number.convert(into: Int64.self))
            && unsigned == (try? number.convert(into: UInt64.self))
            && double == (try? number.convert(into: Double.self))
            && decimal == (try? number.convert(into: Decimal.self))
    }

}

private indirect enum Decoded: Decodable {

    case null
    case bool(Bool)
    case string(String)
    case number(Numbers)
    case array([Decoded])
    case object([String: Decoded])

    init(
        from decoder: any Swift.Decoder
    ) throws {
        if let container = try? decoder.container(keyedBy: Key.self) {
            self = try .object(Decoded.members(of: container))
        } else if var container = try? decoder.unkeyedContainer() {
            let elements = try Decoded.elements(of: &container)
            var second = try decoder.unkeyedContainer()
            try Decoded.checkElements(elements, of: &second)
            self = .array(elements)
        } else {
            let container = try decoder.singleValueContainer()
            if container.decodeNil() {
                self = .null
            } else if let bool = try? container.decode(Bool.self) {
                self = .bool(bool)
            } else if let string = try? container.decode(String.self) {
                self = .string(string)
            } else {
                self = .number(Numbers(from: container))
            }
        }
    }

    private static func members(
        of container: KeyedDecodingContainer<Key>
    ) throws -> [String: Decoded] {
        let keys = container.allKeys
        guard !container.contains(Key("\u{0}\u{1}")) || keys.contains(where: { $0.stringValue == "\u{0}\u{1}" }) else {
            fatalError("An object contains a key that is not one of its keys")
        }
        var members = [String: Decoded](minimumCapacity: keys.count)
        for key in keys.count.isMultiple(of: 2) ? keys : keys.reversed() {
            guard container.contains(key) else {
                fatalError("An object does not contain one of its keys")
            }
            if try container.decodeNil(forKey: key) {
                members[key.stringValue] = .null
            } else if let bool = try? container.decode(Bool.self, forKey: key) {
                members[key.stringValue] = .bool(bool)
            } else if let string = try? container.decode(String.self, forKey: key) {
                members[key.stringValue] = .string(string)
            } else {
                members[key.stringValue] = try container.decode(Decoded.self, forKey: key)
            }
        }
        return members
    }

    private static func elements(
        of container: inout any UnkeyedDecodingContainer
    ) throws -> [Decoded] {
        var elements = [Decoded]()
        if let count = container.count {
            elements.reserveCapacity(count)
        }
        while !container.isAtEnd {
            let index = container.currentIndex
            if try container.decodeNil() {
                elements.append(.null)
            } else {
                try elements.append(container.decode(Decoded.self))
            }
            guard container.currentIndex == index + 1 else {
                fatalError("Decoding an element moved an unkeyed container by \(container.currentIndex - index) elements")
            }
        }
        guard container.count == nil || container.count == elements.count else {
            fatalError("An unkeyed container has a count that is not the number of its elements")
        }
        return elements
    }

    private static func checkElements(
        _ elements: [Decoded],
        of container: inout any UnkeyedDecodingContainer
    ) throws {
        for element in elements {
            switch element {
            case .null:
                guard try container.decodeNil() else {
                    fatalError("An element that is null was not decoded as one the second time")
                }
            case let .bool(bool):
                guard try container.decode(Bool.self) == bool else {
                    fatalError("An element was decoded as a different boolean the second time")
                }
            case let .string(string):
                guard try container.decode(String.self) == string else {
                    fatalError("An element was decoded as a different string the second time")
                }
            case let .number(numbers):
                guard let double = numbers.double else {
                    _ = try container.decode(Decoded.self)
                    continue
                }
                guard try container.decode(Double.self) == double else {
                    fatalError("An element was decoded as a different number the second time")
                }
            case let .array(array):
                let nested = try container.nestedUnkeyedContainer()
                guard nested.count == nil || nested.count == array.count else {
                    fatalError("A nested unkeyed container has a count that is not the number of its elements")
                }
            case let .object(object):
                let nested = try container.nestedContainer(keyedBy: Key.self)
                guard Set(nested.allKeys.map(\.stringValue)).count == object.count else {
                    fatalError("A nested keyed container has keys that are not the keys of its object")
                }
            }
        }
        guard container.isAtEnd else {
            fatalError("An unkeyed container is not at its end after every element is decoded")
        }
    }

    func agrees(
        with value: JSON
    ) -> Bool {
        switch (self, value) {
        case (.null, .null):
            true
        case let (.bool(decoded), .bool(parsed)):
            decoded == parsed
        case let (.string(decoded), .string(parsed)):
            decoded == parsed
        case let (.number(decoded), .number(parsed)):
            decoded.agrees(with: parsed)
        case let (.array(decoded), .array(parsed)):
            decoded.count == parsed.count && zip(decoded, parsed).allSatisfy { $0.agrees(with: $1) }
        case let (.object(decoded), .object(parsed)):
            decoded.count == parsed.count && decoded.allSatisfy { key, member in
                parsed[key].map(member.agrees) ?? false
            }
        default:
            false
        }
    }

}

private let decoders: [JSON.Decoder] = {
    let mapped = JSON.Decoder()
    mapped.keyDecodingStrategy = .custom { path in
        path[path.count - 1]
    }
    return [JSON.Decoder(), mapped]
}()

private let snakeCaseDecoder: JSON.Decoder = {
    let decoder = JSON.Decoder()
    decoder.keyDecodingStrategy = .convertFromSnakeCase
    return decoder
}()

private func checkDecoding(
    _ data: Data
) {
    JSON.withRecursionDepthLimit(64) {
        let reference = parse(data, [.fragmentsAllowed, .allowByteOrderMark])
        for (index, decoder) in decoders.enumerated() {
            let decoded = try? decoder.decode(Decoded.self, from: data)
            guard let reference else {
                guard decoded == nil else {
                    fatalError("Decoder \(index) decoded a document that is rejected when it is parsed")
                }
                continue
            }
            guard let decoded else {
                fatalError("Decoder \(index) rejected a document that is accepted when it is parsed")
            }
            guard decoded.agrees(with: reference) else {
                fatalError("Decoder \(index) decoded a different value than the one that is parsed")
            }
        }
        let converted = try? snakeCaseDecoder.decode(Decoded.self, from: data)
        guard (converted == nil) == (reference == nil) else {
            fatalError("Converting keys from snake case changed whether a document is decoded")
        }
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

    checkDecoding(data)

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
