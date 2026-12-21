// JBird
// EncodingBuffer.swift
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

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
final class EncodingBuffer {

    // MARK: - Initializers

    init(
        userInfo: [CodingUserInfoKey: any Sendable],
        escapesSlashes: Bool
    ) {
        self.userInfo = userInfo
        slash = escapesSlashes ? .slash : .quote
        var options: JSON.SerializationOptions = [.fragmentsAllowed, .truncateWholeFloatingPointValues]
        if escapesSlashes {
            options.insert(.escapeForwardSlash)
        }
        self.options = options
        let limit = JSON.currentRecursionDepthLimit
        self.limit = limit == 0 ? .max : limit
        capacity = 1024
        base = malloc(1024).unsafelyUnwrapped.assumingMemoryBound(to: UInt8.self)
        frameCapacity = 32
        frames = .allocate(capacity: 32)
        values = calloc(128, MemoryLayout<ValueSlot>.stride).unsafelyUnwrapped.assumingMemoryBound(to: ValueSlot.self)
        slots = calloc(64, MemoryLayout<TableSlot>.stride).unsafelyUnwrapped.assumingMemoryBound(to: TableSlot.self)
        slashes = 0x0101_0101_0101_0101 &* UInt64(slash)
    }

    // MARK: - API

    enum Container: UInt8 {
        case none
        case keyed
        case unkeyed
        case single
    }

    enum Value: UInt8 {
        case encodable
        case string
        case bool
        case double
        case float
        case int
        case int8
        case int16
        case int32
        case int64
        case int128
        case uint
        case uint8
        case uint16
        case uint32
        case uint64
        case uint128
        case number
        case date
        case data
        case url
        case decimal
        case elements
        case strings
        case bools
        case doubles
        case nestedDoubles
        case deeplyNestedDoubles
        case floats
        case ints
        case int8s
        case int16s
        case int32s
        case int64s
        case unsignedIntegers
        case uint8s
        case uint16s
        case uint32s
        case uint64s
    }

    struct KeyEntry {
        var hash: UInt64
        var offset: UInt32
        var length: UInt32
    }

    struct KeyTable {
        var type: ObjectIdentifier
        var entries: UnsafeMutablePointer<KeyEntry>
        var bytes: UnsafeMutablePointer<UInt8>
        var used: Int
        var capacity: Int
        var resolved: Int
        var isDisabled: Bool
        var box: AnyObject?
        var handle: BufferHandle?
    }

    struct Mark {
        var bytes: Int
        var hashes: Int
        var count: Int
        var mask: UInt64
        var table: UnsafeMutablePointer<KeyTable>?
        var isGeneral: Bool
        var hash: UInt64
    }

    let userInfo: [CodingUserInfoKey: Any]

    private(set) var top: UInt = 0

    private(set) var claimed: UInt64 = 0

    var position: Int {
        count
    }

    func data<T>(
        encoding value: T
    ) throws -> Data where T: Encodable {
        let kind = kind(of: T.self)
        defer {
            release()
        }
        if !write(
            value,
            as: kind
        ) {
            try nest(
                value,
                as: kind,
                index: -1,
                keyType: nil,
                key: nil
            )
        }
        return try finish()
    }

    func data(
        _ body: (BufferEncoder) throws -> Void
    ) throws -> Data {
        defer {
            release()
        }
        let index = push(
            index: -1,
            keyType: nil,
            key: nil
        )
        try body(
            BufferEncoder(
                buffer: self,
                index: index,
                serial: top
            )
        )
        close(index)
        return try finish()
    }

    @inline(__always)
    func kind<T>(
        of type: T.Type
    ) -> Value {
        slot(for: type).pointee.kind
    }

    func nest<T>(
        _ value: T,
        as kind: Value,
        index: Int,
        keyType: (any CodingKey.Type)?,
        key: UnsafeRawPointer?
    ) throws where T: Encodable {
        guard kind != .encodable else {
            let frame = push(
                index: index,
                keyType: keyType,
                key: key
            )
            try value.encode(
                to: BufferEncoder(
                    buffer: self,
                    index: frame,
                    serial: top
                )
            )
            close(frame)
            return
        }
        if kind == .elements,
           let elements = slot(for: T.self).pointee.elements {
            try withUnsafePointer(to: value) { pointer in
                try elements.encode(
                    elementsAt: UnsafeRawPointer(pointer),
                    into: self,
                    index: index,
                    keyType: keyType,
                    key: key
                )
            }
            return
        }
        try nest(
            converting: value,
            as: kind,
            index: index,
            keyType: keyType,
            key: key
        )
    }

    func nest<Element>(
        _ elements: UnsafeBufferPointer<Element>,
        index: Int,
        keyType: (any CodingKey.Type)?,
        key: UnsafeRawPointer?
    ) throws where Element: Encodable {
        let frame = push(
            index: index,
            keyType: keyType,
            key: key
        )
        (frames + frame).pointee.container = .unkeyed
        append(.openBracket)
        let kind = kind(of: Element.self)
        let isRoot = frame == 0
        if isRoot {
            expected = elements.count
        }
        if kind == .encodable,
           let first = elements.baseAddress {
            for position in 0..<elements.count {
                if isRoot {
                    completed = position
                }
                let child = push(
                    index: position,
                    keyType: nil,
                    key: nil
                )
                try (first + position).pointee.encode(
                    to: BufferEncoder(
                        buffer: self,
                        index: child,
                        serial: top
                    )
                )
                close(child)
            }
        } else {
            for position in elements.indices {
                if isRoot {
                    completed = position
                }
                if !write(
                    elements[position],
                    as: kind
                ) {
                    try nest(
                        elements[position],
                        as: kind,
                        index: position,
                        keyType: nil,
                        key: nil
                    )
                }
            }
        }
        if isRoot {
            expected = 0
        }
        (frames + frame).pointee.count = elements.count
        close(frame)
    }

    @inline(never)
    private func nest<T>(
        converting value: T,
        as kind: Value,
        index: Int,
        keyType: (any CodingKey.Type)?,
        key: UnsafeRawPointer?
    ) throws where T: Encodable {
        let frame = push(
            index: index,
            keyType: keyType,
            key: key
        )
        let encoder = BufferEncoder(
            buffer: self,
            index: frame,
            serial: top
        )
        switch kind {
        case .date:
            try JSON.Encoder.encodeDate(
                unsafeBitCast(
                    value,
                    to: Date.self
                ),
                to: encoder
            )
        case .data:
            try JSON.Encoder.encodeData(
                unsafeBitCast(
                    value,
                    to: Data.self
                ),
                to: encoder
            )
        case .url:
            try JSON.Encoder.encodeURL(
                unsafeBitCast(
                    value,
                    to: URL.self
                ),
                to: encoder
            )
        case .decimal:
            try JSON.Encoder.encodeDecimal(
                unsafeBitCast(
                    value,
                    to: Decimal.self
                ),
                to: encoder
            )
        default:
            try value.encode(to: encoder)
        }
        close(frame)
    }

    func open(
        _ container: Container,
        at index: Int,
        serial: UInt
    ) {
        validate(
            index,
            serial
        )
        let frame = frames + index
        let current = frame.pointee.container
        if current == container {
            return
        }
        guard current == .none else {
            switch container {
            case .keyed:
                preconditionFailure("Attempted to create a keyed container at coding path \(path(of: index)) where a non-keyed container already exists")
            case .unkeyed:
                preconditionFailure("Attempted to create an unkeyed container at coding path \(path(of: index)) where a non-unkeyed container already exists")
            case .none,
                 .single:
                preconditionFailure("Attempted to create a single value container at coding path \(path(of: index)) where a non-single-value container already exists")
            }
        }
        frame.pointee.container = container
        switch container {
        case .keyed:
            append(.openBrace)
        case .unkeyed:
            append(.openBracket)
        case .none,
             .single:
            break
        }
    }

    func table<Key>(
        for type: Key.Type,
        at index: Int
    ) -> UnsafeMutablePointer<KeyTable>? where Key: CodingKey {
        let table = table(for: type)
        let frame = frames + index
        if frame.pointee.count == 0,
           frame.pointee.table == nil,
           !frame.pointee.isGeneral,
           !frame.pointee.isLegacy {
            frame.pointee.table = table
            frame.pointee.isGeneral = table == nil
        }
        return table
    }

    func path(
        of index: Int,
        serial: UInt
    ) -> [any CodingKey] {
        validate(
            index,
            serial
        )
        return path(of: index)
    }

    func legacy(
        at index: Int,
        serial: UInt
    ) -> InternalEncoder {
        validate(
            index,
            serial
        )
        if let encoder = encoders[index] {
            return encoder
        }
        let frame = frames + index
        let encoder = InternalEncoder(
            storage: .init(),
            codingPath: path(of: index),
            userInfo: userInfo,
            autoPopContainers: false,
            onValueChange: nil
        )
        switch frame.pointee.container {
        case .keyed:
            encoder.pushContainer(.object(JSON.Object()))
        case .unkeyed:
            encoder.pushContainer(
                .array(
                    JSON.Array(
                        repeating: .null,
                        count: frame.pointee.count
                    )
                )
            )
        case .none,
             .single:
            preconditionFailure("Expected a keyed or unkeyed container at coding path \(path(of: index))")
        }
        encoders[index] = encoder
        frame.pointee.isLegacy = true
        if index == frameCount - 1 {
            top = 0
        }
        return encoder
    }

    func count(
        at index: Int,
        serial: UInt
    ) -> Int {
        validate(
            index,
            serial
        )
        if let encoder = encoders[index] {
            return encoder.array(at: 0).count
        }
        return frames[index].count
    }

    @inline(__always)
    func mark(
        at index: Int
    ) -> Mark {
        let frame = frames + index
        claimed = 0
        return Mark(
            bytes: count,
            hashes: hashCount,
            count: frame.pointee.count,
            mask: frame.pointee.mask,
            table: frame.pointee.table,
            isGeneral: frame.pointee.isGeneral,
            hash: 0
        )
    }

    func restore(
        _ mark: Mark,
        at index: Int
    ) {
        if frameCount > index + 1 {
            if !encoders.isEmpty {
                encoders = encoders.filter { $0.key <= index }
            }
            if !elements.isEmpty {
                elements = elements.filter { $0.key <= index }
            }
            if hasSets {
                sets = sets.filter { $0.key <= index }
                hasSets = !sets.isEmpty
            }
            frameCount = index + 1
        }
        count = mark.bytes
        hashCount = mark.hashes
        if mark.hash != 0,
           hasSets {
            sets[index]?.remove(mark.hash)
        }
        let frame = frames + index
        frame.pointee.count = mark.count
        frame.pointee.mask = mark.mask
        frame.pointee.table = mark.table
        frame.pointee.isGeneral = mark.isGeneral
        top = frame.pointee.isLegacy ? 0 : frame.pointee.serial
    }

    func isLegacy(
        at index: Int
    ) -> Bool {
        frames[index].isLegacy
    }

    func supersede(
        _ name: String,
        at index: Int
    ) {
        guard let encoder = encoders[index] else {
            return
        }
        var object = encoder.object(at: 0)
        guard object[name] != nil else {
            return
        }
        object[name] = nil
        encoder.store(
            container: .object(object),
            at: 0
        )
    }

    func relocate(
        from start: Int,
        at index: Int
    ) {
        guard let encoder = encoders[index] else {
            return
        }
        let bytes = [UInt8](
            UnsafeBufferPointer(
                start: base + start,
                count: count - start - 1
            )
        )
        count = start
        let position = encoder.append(
            .null,
            toArrayAt: 0
        )
        elements[index, default: [:]][position] = bytes
    }

    @inline(__always)
    func increment(
        at index: Int
    ) {
        (frames + index).pointee.count &+= 1
    }

    @inline(__always)
    func element(
        at index: Int
    ) -> Int {
        frames[index].count
    }

    @inline(__always)
    func prepare(
        at index: Int,
        serial: UInt
    ) {
        if top != serial {
            reject(
                at: index,
                serial: serial
            )
        }
    }

    @inline(__always)
    func fill(
        at index: Int
    ) {
        let frame = frames + index
        if frame.pointee.hasValue {
            reject(
                at: index,
                serial: frame.pointee.serial
            )
        }
        frame.pointee.hasValue = true
    }

    @inline(__always)
    func writeKey(
        _ tag: UInt8,
        in table: UnsafeMutablePointer<KeyTable>
    ) -> Bool {
        let frame = frames + (frameCount &- 1)
        let entry = table.pointee.entries[Int(tag)]
        let bit: UInt64 = 1 &<< UInt64(tag)
        guard tag < 64,
              entry.length != 0,
              frame.pointee.table == table,
              frame.pointee.mask & bit == 0 else {
            return false
        }
        frame.pointee.mask |= bit
        frame.pointee.count &+= 1
        append(
            entry,
            from: table
        )
        return true
    }

    @inline(never)
    func writeKey(
        _ name: @autoclosure () -> String,
        tag: UInt8,
        in table: UnsafeMutablePointer<KeyTable>?
    ) -> Bool {
        let frame = frames + (frameCount - 1)
        if let table,
           !table.pointee.isDisabled {
            if table.pointee.entries[Int(tag)].length == 0 {
                resolve(
                    tag,
                    in: table,
                    as: name()
                )
            }
            let entry = table.pointee.entries[Int(tag)]
            if entry.length != 0,
               tag < 64,
               frame.pointee.table == table {
                let bit: UInt64 = 1 &<< UInt64(tag)
                if frame.pointee.mask & bit != 0 {
                    return false
                }
                frame.pointee.mask |= bit
                frame.pointee.count &+= 1
                append(
                    entry,
                    from: table
                )
                return true
            }
        }
        if !frame.pointee.isGeneral {
            if let table = frame.pointee.table {
                var mask = frame.pointee.mask
                while mask != 0 {
                    remember(table.pointee.entries[mask.trailingZeroBitCount].hash)
                    mask &= mask &- 1
                }
            }
            frame.pointee.table = nil
            frame.pointee.mask = 0
            frame.pointee.isGeneral = true
        }
        let name = name()
        let (hash, isASCII) = EncodingBuffer.hash(name)
        guard isASCII,
              claim(
                  hash,
                  at: frameCount - 1
              ) else {
            return false
        }
        claimed = hash
        frame.pointee.count &+= 1
        append(name)
        append(.colon)
        return true
    }

    @inline(__always)
    func write(
        _ value: String
    ) {
        append(value)
        base[count] = .comma
        count &+= 1
    }

    @inline(__always)
    func write(
        _ value: Bool
    ) {
        ensure(8)
        let word: UInt64 = value ? 0x0000_002C_6575_7274 : 0x0000_2C65_736C_6166
        UnsafeMutableRawPointer(base + count).storeBytes(
            of: word.littleEndian,
            as: UInt64.self
        )
        count &+= value ? 5 : 6
    }

    @inline(__always)
    func writeNull() {
        ensure(8)
        UnsafeMutableRawPointer(base + count).storeBytes(
            of: UInt64(0x0000_002C_6C6C_756E).littleEndian,
            as: UInt64.self
        )
        count &+= 5
    }

    @inline(__always)
    func write(
        _ value: Int64
    ) {
        ensure(NumberWriter.capacity)
        count &+= NumberWriter.write(
            value,
            to: base + count
        )
        base[count] = .comma
        count &+= 1
    }

    @inline(__always)
    func write(
        _ value: UInt64
    ) {
        ensure(NumberWriter.capacity)
        count &+= NumberWriter.write(
            value,
            to: base + count
        )
        base[count] = .comma
        count &+= 1
    }

    @inline(__always)
    func write(
        _ value: Double
    ) {
        ensure(NumberWriter.capacity)
        count &+= NumberWriter.write(
            value,
            to: base + count
        )
        base[count] = .comma
        count &+= 1
    }

    func write(
        _ json: JSON
    ) {
        write(
            json,
            depth: depth
        )
    }

    func write<T>(
        _ value: T,
        as kind: Value
    ) -> Bool {
        switch kind {
        case .encodable,
             .date,
             .data,
             .url,
             .decimal,
             .elements:
            return false
        case .string:
            write(
                unsafeBitCast(
                    value,
                    to: String.self
                )
            )
        case .bool:
            write(
                unsafeBitCast(
                    value,
                    to: Bool.self
                )
            )
        case .double:
            let double = unsafeBitCast(
                value,
                to: Double.self
            )
            guard double.isFinite else {
                return false
            }
            write(double)
        case .float:
            let float = unsafeBitCast(
                value,
                to: Float.self
            )
            guard float.isFinite else {
                return false
            }
            write(JSON(float))
        case .int:
            write(
                Int64(
                    unsafeBitCast(
                        value,
                        to: Int.self
                    )
                )
            )
        case .int8:
            write(
                Int64(
                    unsafeBitCast(
                        value,
                        to: Int8.self
                    )
                )
            )
        case .int16:
            write(
                Int64(
                    unsafeBitCast(
                        value,
                        to: Int16.self
                    )
                )
            )
        case .int32:
            write(
                Int64(
                    unsafeBitCast(
                        value,
                        to: Int32.self
                    )
                )
            )
        case .int64:
            write(
                unsafeBitCast(
                    value,
                    to: Int64.self
                )
            )
        case .uint:
            write(
                UInt64(
                    unsafeBitCast(
                        value,
                        to: UInt.self
                    )
                )
            )
        case .uint8:
            write(
                UInt64(
                    unsafeBitCast(
                        value,
                        to: UInt8.self
                    )
                )
            )
        case .uint16:
            write(
                UInt64(
                    unsafeBitCast(
                        value,
                        to: UInt16.self
                    )
                )
            )
        case .uint32:
            write(
                UInt64(
                    unsafeBitCast(
                        value,
                        to: UInt32.self
                    )
                )
            )
        case .uint64:
            write(
                unsafeBitCast(
                    value,
                    to: UInt64.self
                )
            )
        case .int128,
             .uint128:
            guard #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *) else {
                return false
            }
            if kind == .int128 {
                write(
                    JSON(
                        unsafeBitCast(
                            value,
                            to: Int128.self
                        )
                    )
                )
            } else {
                write(
                    JSON(
                        unsafeBitCast(
                            value,
                            to: UInt128.self
                        )
                    )
                )
            }
        case .number:
            let number = unsafeBitCast(
                value,
                to: JSON.Number.self
            )
            guard !number.isNonConformingFloatingPointValue else {
                return false
            }
            write(JSON.number(number))
        case .strings:
            let strings = unsafeBitCast(
                value,
                to: [String].self
            )
            var length = 2
            for string in strings {
                length &+= string.utf8.count &+ 3
            }
            ensure(length)
            write(
                strings,
                depth: depth
            ) { string in
                write(string)
            }
        case .bools:
            write(
                unsafeBitCast(
                    value,
                    to: [Bool].self
                ),
                depth: depth
            ) { bool in
                write(bool)
            }
        case .doubles:
            return write(
                unsafeBitCast(
                    value,
                    to: [Double].self
                ),
                depth: depth
            )
        case .nestedDoubles:
            return write(
                unsafeBitCast(
                    value,
                    to: [[Double]].self
                ),
                depth: depth
            )
        case .deeplyNestedDoubles:
            let arrays = unsafeBitCast(
                value,
                to: [[[Double]]].self
            )
            let level = depth
            let start = count
            append(.openBracket)
            for array in arrays {
                guard write(
                    array,
                    depth: level + 1
                ) else {
                    count = start
                    return false
                }
            }
            seal(
                .closeBracket,
                isEmpty: arrays.isEmpty,
                depth: level
            )
        case .floats:
            let floats = unsafeBitCast(
                value,
                to: [Float].self
            )
            guard floats.allSatisfy(\.isFinite) else {
                return false
            }
            let level = depth
            write(
                floats,
                depth: level
            ) { float in
                write(
                    JSON(float),
                    depth: level + 1
                )
            }
        case .ints:
            let integers = unsafeBitCast(
                value,
                to: [Int].self
            )
            if MemoryLayout<Int>.size == MemoryLayout<Int64>.size {
                integers.withUnsafeBufferPointer { integers in
                    integers.withMemoryRebound(to: Int64.self) { integers in
                        write(
                            integers,
                            depth: depth
                        )
                    }
                }
            } else {
                write(
                    integers,
                    depth: depth
                ) { integer in
                    write(Int64(integer))
                }
            }
        case .int8s:
            write(
                unsafeBitCast(
                    value,
                    to: [Int8].self
                ),
                depth: depth
            ) { integer in
                write(Int64(integer))
            }
        case .int16s:
            write(
                unsafeBitCast(
                    value,
                    to: [Int16].self
                ),
                depth: depth
            ) { integer in
                write(Int64(integer))
            }
        case .int32s:
            write(
                unsafeBitCast(
                    value,
                    to: [Int32].self
                ),
                depth: depth
            ) { integer in
                write(Int64(integer))
            }
        case .int64s:
            unsafeBitCast(
                value,
                to: [Int64].self
            ).withUnsafeBufferPointer { integers in
                write(
                    integers,
                    depth: depth
                )
            }
        case .unsignedIntegers:
            write(
                unsafeBitCast(
                    value,
                    to: [UInt].self
                ),
                depth: depth
            ) { integer in
                write(UInt64(integer))
            }
        case .uint8s:
            write(
                unsafeBitCast(
                    value,
                    to: [UInt8].self
                ),
                depth: depth
            ) { integer in
                write(UInt64(integer))
            }
        case .uint16s:
            write(
                unsafeBitCast(
                    value,
                    to: [UInt16].self
                ),
                depth: depth
            ) { integer in
                write(UInt64(integer))
            }
        case .uint32s:
            write(
                unsafeBitCast(
                    value,
                    to: [UInt32].self
                ),
                depth: depth
            ) { integer in
                write(UInt64(integer))
            }
        case .uint64s:
            unsafeBitCast(
                value,
                to: [UInt64].self
            ).withUnsafeBufferPointer { integers in
                write(
                    integers,
                    depth: depth
                )
            }
        }
        return true
    }

    @inline(__always)
    private func slot<T>(
        for type: T.Type
    ) -> UnsafeMutablePointer<ValueSlot> {
        let identifier = unsafeBitCast(
            ObjectIdentifier(type),
            to: UInt.self
        )
        let position = Int(truncatingIfNeeded: (UInt64(identifier) &* 0x9E37_79B9_7F4A_7C15) &>> 57)
        let slot = values + position
        if slot.pointee.type == identifier {
            return slot
        }
        let alternate = values + (position ^ 1)
        if alternate.pointee.type == identifier {
            return alternate
        }
        return classify(
            type,
            into: slot.pointee.type == 0 || alternate.pointee.type != 0 ? slot : alternate
        )
    }

    // MARK: - Private

    private struct Frame {
        var serial: UInt
        var start: Int
        var count: Int
        var depth: Int
        var mask: UInt64
        var table: UnsafeMutablePointer<KeyTable>?
        var hashes: Int
        var index: Int
        var keyType: (any CodingKey.Type)?
        var key: UnsafeRawPointer?
        var container: Container
        var isGeneral: Bool
        var isLegacy: Bool
        var hasValue: Bool
    }

    private struct ValueSlot {
        var type: UInt
        var kind: Value
        var elements: (any BufferElementsEncodable.Type)?
    }

    private struct TableSlot {
        var type: UInt
        var table: UnsafeMutablePointer<KeyTable>?
    }

    private let slash: UInt8
    private let options: JSON.SerializationOptions
    private let limit: Int
    private var base: UnsafeMutablePointer<UInt8>
    private var count = 0
    private var capacity: Int
    private var isOwned = true
    private var frames: UnsafeMutablePointer<Frame>
    private var frameCount = 0
    private var frameCapacity: Int
    private var serials: UInt = 0
    private var deferred: (any Error)?
    private let values: UnsafeMutablePointer<ValueSlot>
    private let slots: UnsafeMutablePointer<TableSlot>
    private let slashes: UInt64
    private var tables: [UnsafeMutablePointer<KeyTable>] = []
    private var hashes: UnsafeMutablePointer<UInt64>?
    private var hashCount = 0
    private var hashCapacity = 0
    private var sets: [Int: Set<UInt64>] = [:]
    private var hasSets = false
    private var expected = 0
    private var completed = 0
    private var encoders: [Int: InternalEncoder] = [:]
    private var elements: [Int: [Int: [UInt8]]] = [:]

    private var depth: Int {
        guard frameCount > 0 else {
            return 0
        }
        let frame = frames + (frameCount - 1)
        switch frame.pointee.container {
        case .keyed,
             .unkeyed:
            return frame.pointee.depth + 1
        case .none,
             .single:
            return frame.pointee.depth
        }
    }

    private static func hash(
        _ name: String
    ) -> (UInt64, Bool) {
        var hash: UInt64 = 0xCBF2_9CE4_8422_2325
        var bits: UInt8 = 0
        for byte in name.utf8 {
            hash = (hash ^ UInt64(byte)) &* 0x0000_0100_0000_01B3
            bits |= byte
        }
        hash ^= hash &>> 32
        return (hash == 0 ? 1 : hash, bits < 0x80)
    }

    private static func key<Key>(
        _ type: Key.Type,
        at pointer: UnsafeRawPointer
    ) -> any CodingKey where Key: CodingKey {
        pointer.assumingMemoryBound(to: Key.self).pointee
    }

    @inline(never)
    private func reject(
        at index: Int,
        serial: UInt
    ) -> Never {
        validate(
            index,
            serial
        )
        preconditionFailure("Attempted to encode multiple values into a single value container at coding path \(path(of: index))")
    }

    private func release() {
        for table in tables {
            table.pointee.box = nil
            table.pointee.handle = nil
        }
    }

    private func finish() throws -> Data {
        frameCount = 0
        top = 0
        if let deferred {
            throw deferred
        }
        isOwned = false
        return Data(
            bytesNoCopy: UnsafeMutableRawPointer(base),
            count: count - 1,
            deallocator: .free
        )
    }

    @inline(__always)
    private func validate(
        _ index: Int,
        _ serial: UInt
    ) {
        guard index < frameCount,
              frames[index].serial == serial else {
            preconditionFailure("Attempted to use an encoding container after its value finished encoding")
        }
    }

    private func path(
        of index: Int
    ) -> [any CodingKey] {
        var path: [any CodingKey] = []
        for position in 0...index {
            let frame = frames + position
            if let type = frame.pointee.keyType,
               let key = frame.pointee.key {
                path.append(
                    EncodingBuffer.key(
                        type,
                        at: key
                    )
                )
            } else if frame.pointee.index >= 0 {
                path.append(IndexCodingKey(frame.pointee.index))
            }
        }
        return path
    }

    @inline(__always)
    private func push(
        index: Int,
        keyType: (any CodingKey.Type)?,
        key: UnsafeRawPointer?
    ) -> Int {
        let position = frameCount
        if position == frameCapacity {
            growFrames()
        }
        var depth = 0
        if position > 0 {
            let parent = frames + (position &- 1)
            depth = parent.pointee.depth
            if parent.pointee.container == .keyed || parent.pointee.container == .unkeyed {
                depth &+= 1
            }
        }
        serials &+= 1
        (frames + position).initialize(
            to: Frame(
                serial: serials,
                start: count,
                count: 0,
                depth: depth,
                mask: 0,
                table: nil,
                hashes: hashCount,
                index: index,
                keyType: keyType,
                key: key,
                container: .none,
                isGeneral: false,
                isLegacy: false,
                hasValue: false
            )
        )
        frameCount = position &+ 1
        top = serials
        return position
    }

    @inline(never)
    private func growFrames() {
        let capacity = frameCapacity * 2
        let grown = UnsafeMutablePointer<Frame>.allocate(capacity: capacity)
        grown.moveInitialize(
            from: frames,
            count: frameCount
        )
        frames.deallocate()
        frames = grown
        frameCapacity = capacity
    }

    @inline(__always)
    private func close(
        _ index: Int
    ) {
        let frame = frames + index
        switch frame.pointee.container {
        case .none:
            abandon(index)
        case .keyed:
            if frame.pointee.isLegacy {
                mergeObject(at: index)
            } else {
                seal(
                    .closeBrace,
                    isEmpty: frame.pointee.count == 0,
                    depth: frame.pointee.depth
                )
            }
        case .unkeyed:
            if frame.pointee.isLegacy {
                mergeArray(at: index)
            } else {
                seal(
                    .closeBracket,
                    isEmpty: frame.pointee.count == 0,
                    depth: frame.pointee.depth
                )
            }
        case .single:
            if !frame.pointee.hasValue {
                writeNull()
            }
        }
        hashCount = frame.pointee.hashes
        if hasSets {
            forget(index)
        }
        frameCount = index
        if index > 0 {
            let parent = frames + (index &- 1)
            top = parent.pointee.isLegacy ? 0 : parent.pointee.serial
        } else {
            top = 0
        }
    }

    @inline(never)
    private func abandon(
        _ index: Int
    ) -> Never {
        if index == 0 {
            preconditionFailure("No value encoded at coding path \(path(of: index))")
        }
        preconditionFailure("Attempted to pop container at coding path \(path(of: index)) with empty stack.")
    }

    @inline(never)
    private func forget(
        _ index: Int
    ) {
        sets[index] = nil
        hasSets = !sets.isEmpty
    }

    @inline(__always)
    private func seal(
        _ closer: UInt8,
        isEmpty: Bool,
        depth: Int
    ) {
        ensure(2)
        if isEmpty {
            base[count] = closer
            count &+= 1
        } else {
            base[count &- 1] = closer
            if depth &+ 1 >= limit {
                exceed()
            }
        }
        base[count] = .comma
        count &+= 1
    }

    @inline(never)
    private func exceed() {
        if deferred == nil {
            deferred = JSON.SerializationError.depthLimitExceeded
        }
    }

    private func container(
        at index: Int
    ) -> JSON {
        guard let encoder = encoders.removeValue(forKey: index) else {
            preconditionFailure("Expected a container at coding path \(path(of: index))")
        }
        guard encoder.storage.count == 1 else {
            preconditionFailure("Unbalanced container stack at coding path \(encoder.codingPath)")
        }
        return encoder.storage.popContainer()
    }

    private func mergeObject(
        at index: Int
    ) {
        let frame = frames + index
        guard case let .object(object) = container(at: index) else {
            preconditionFailure("Expected object container at coding path \(path(of: index))")
        }
        var source = frame.pointee.start + 1
        var destination = source
        var kept = 0
        let end = count
        while source < end {
            let (name, next) = entry(at: source)
            if object[name] == nil {
                if destination != source {
                    (base + destination).update(
                        from: base + source,
                        count: next - source
                    )
                }
                destination += next - source
                kept += 1
            }
            source = next
        }
        count = destination
        let depth = frame.pointee.depth
        for (name, value) in object {
            append(name)
            append(.colon)
            write(
                value,
                depth: depth + 1
            )
        }
        seal(
            .closeBrace,
            isEmpty: kept + object.count == 0,
            depth: depth
        )
    }

    private func mergeArray(
        at index: Int
    ) {
        let frame = frames + index
        guard case let .array(array) = container(at: index) else {
            preconditionFailure("Expected array container at coding path \(path(of: index))")
        }
        let relocated = elements.removeValue(forKey: index)
        let depth = frame.pointee.depth
        for position in frame.pointee.count..<array.count {
            if let bytes = relocated?[position] {
                ensure(bytes.count + 1)
                bytes.withUnsafeBufferPointer { bytes in
                    if let address = bytes.baseAddress {
                        (base + count).update(
                            from: address,
                            count: bytes.count
                        )
                    }
                }
                count += bytes.count
                base[count] = .comma
                count += 1
            } else {
                write(
                    array[position],
                    depth: depth + 1
                )
            }
        }
        seal(
            .closeBracket,
            isEmpty: array.isEmpty,
            depth: depth
        )
    }

    private func entry(
        at start: Int
    ) -> (String, Int) {
        var position = start + 1
        var isEscaped = false
        while base[position] != .quote {
            if base[position] == .backslash {
                isEscaped = true
                position += 1
            }
            position += 1
        }
        let name = name(
            from: start + 1,
            to: position,
            isEscaped: isEscaped
        )
        position += 2
        var depth = 0
        var isString = false
        while true {
            let byte = base[position]
            position += 1
            if isString {
                if byte == .backslash {
                    position += 1
                } else if byte == .quote {
                    isString = false
                }
                continue
            }
            switch byte {
            case .quote:
                isString = true
            case .openBrace,
                 .openBracket:
                depth += 1
            case .closeBrace,
                 .closeBracket:
                depth -= 1
            case .comma where depth == 0:
                return (name, position)
            default:
                break
            }
        }
    }

    private func name(
        from start: Int,
        to end: Int,
        isEscaped: Bool
    ) -> String {
        let bytes = UnsafeBufferPointer(
            start: base + start,
            count: end - start
        )
        guard isEscaped else {
            return String(
                decoding: bytes,
                as: UTF8.self
            )
        }
        var unescaped = [UInt8]()
        unescaped.reserveCapacity(bytes.count)
        var position = 0
        while position < bytes.count {
            let byte = bytes[position]
            guard byte == .backslash else {
                unescaped.append(byte)
                position += 1
                continue
            }
            switch bytes[position + 1] {
            case UInt8(ascii: "b"):
                unescaped.append(0x08)
            case UInt8(ascii: "f"):
                unescaped.append(0x0C)
            case UInt8(ascii: "n"):
                unescaped.append(0x0A)
            case UInt8(ascii: "r"):
                unescaped.append(0x0D)
            case UInt8(ascii: "t"):
                unescaped.append(0x09)
            case UInt8(ascii: "u"):
                unescaped.append(EncodingBuffer.nibble(bytes[position + 4]) << 4 | EncodingBuffer.nibble(bytes[position + 5]))
                position += 4
            case let escaped:
                unescaped.append(escaped)
            }
            position += 2
        }
        return String(
            decoding: unescaped,
            as: UTF8.self
        )
    }

    private static func nibble(
        _ digit: UInt8
    ) -> UInt8 {
        digit <= UInt8(ascii: "9") ? digit &- UInt8(ascii: "0") : digit &- UInt8(ascii: "A") &+ 10
    }

    private func table<Key>(
        for type: Key.Type
    ) -> UnsafeMutablePointer<KeyTable>? where Key: CodingKey {
        guard MemoryLayout<Key>.size <= 1 else {
            return nil
        }
        let identifier = unsafeBitCast(
            ObjectIdentifier(type),
            to: UInt.self
        )
        let slot = slots + Int(truncatingIfNeeded: (identifier &>> 4) & 63)
        if slot.pointee.type == identifier {
            return slot.pointee.table
        }
        return register(
            ObjectIdentifier(type),
            in: slot
        )
    }

    @inline(never)
    private func register(
        _ type: ObjectIdentifier,
        in slot: UnsafeMutablePointer<TableSlot>
    ) -> UnsafeMutablePointer<KeyTable> {
        var table = tables.first { $0.pointee.type == type }
        if table == nil {
            let created = UnsafeMutablePointer<KeyTable>.allocate(capacity: 1)
            created.initialize(
                to: KeyTable(
                    type: type,
                    entries: calloc(256, MemoryLayout<KeyEntry>.stride).unsafelyUnwrapped.assumingMemoryBound(to: KeyEntry.self),
                    bytes: .allocate(capacity: 512),
                    used: 0,
                    capacity: 512,
                    resolved: 0,
                    isDisabled: false,
                    box: nil,
                    handle: nil
                )
            )
            tables.append(created)
            table = created
        }
        slot.pointee = TableSlot(
            type: unsafeBitCast(
                type,
                to: UInt.self
            ),
            table: table
        )
        return table.unsafelyUnwrapped
    }

    @inline(never)
    private func classify<T>(
        _ type: T.Type,
        into slot: UnsafeMutablePointer<ValueSlot>
    ) -> UnsafeMutablePointer<ValueSlot> {
        var kind = Value(type)
        var elements: (any BufferElementsEncodable.Type)?
        if kind == .encodable,
           let type = type as? any BufferElementsEncodable.Type {
            kind = .elements
            elements = type
        }
        slot.pointee = ValueSlot(
            type: unsafeBitCast(
                ObjectIdentifier(type),
                to: UInt.self
            ),
            kind: kind,
            elements: elements
        )
        return slot
    }

    private func remember(
        _ hash: UInt64
    ) {
        if hashCount == hashCapacity {
            let capacity = Swift.max(hashCapacity * 2, 64)
            let grown = UnsafeMutablePointer<UInt64>.allocate(capacity: capacity)
            if let hashes {
                grown.update(
                    from: hashes,
                    count: hashCount
                )
                hashes.deallocate()
            }
            hashes = grown
            hashCapacity = capacity
        }
        hashes.unsafelyUnwrapped[hashCount] = hash
        hashCount += 1
    }

    private func resolve(
        _ tag: UInt8,
        in table: UnsafeMutablePointer<KeyTable>,
        as name: String
    ) {
        let (hash, isASCII) = EncodingBuffer.hash(name)
        let entries = table.pointee.entries
        var isUnique = isASCII
        for position in 0..<table.pointee.resolved where entries[position].length != 0 && entries[position].hash == hash {
            isUnique = false
        }
        guard isUnique else {
            table.pointee.isDisabled = true
            for position in 0..<256 {
                entries[position].length = 0
            }
            return
        }
        let start = count
        append(name)
        append(.colon)
        let length = count - start
        count = start
        let used = table.pointee.used
        if used + length + 16 > table.pointee.capacity {
            let capacity = Swift.max(table.pointee.capacity * 2, used + length + 16)
            let grown = UnsafeMutablePointer<UInt8>.allocate(capacity: capacity)
            grown.update(
                from: table.pointee.bytes,
                count: used
            )
            table.pointee.bytes.deallocate()
            table.pointee.bytes = grown
            table.pointee.capacity = capacity
        }
        (table.pointee.bytes + used).update(
            from: base + start,
            count: length
        )
        entries[Int(tag)] = KeyEntry(
            hash: hash,
            offset: UInt32(used),
            length: UInt32(length)
        )
        table.pointee.used = used + length
        table.pointee.resolved = Swift.max(table.pointee.resolved, Int(tag) + 1)
    }

    private func claim(
        _ hash: UInt64,
        at index: Int
    ) -> Bool {
        if hasSets,
           let inserted = sets[index]?.insert(hash).inserted {
            return inserted
        }
        let start = frames[index].hashes
        var position = start
        while position < hashCount {
            if hashes.unsafelyUnwrapped[position] == hash {
                return false
            }
            position += 1
        }
        if hashCount - start >= 16 {
            var set = Set(
                UnsafeBufferPointer(
                    start: hashes.unsafelyUnwrapped + start,
                    count: hashCount - start
                )
            )
            set.insert(hash)
            sets[index] = set
            hasSets = true
        } else {
            remember(hash)
        }
        return true
    }

    @inline(__always)
    private func ensure(
        _ needed: Int
    ) {
        if capacity &- count < needed {
            grow(needed)
        }
    }

    @inline(never)
    private func grow(
        _ needed: Int
    ) {
        var target = capacity * 2
        if expected > 0,
           completed >= 8 {
            let projected = count / completed * expected
            target = Swift.max(target, projected + projected / 8)
        }
        while target - count < needed {
            target *= 2
        }
        base = realloc(base, target).unsafelyUnwrapped.assumingMemoryBound(to: UInt8.self)
        capacity = target
    }

    @inline(__always)
    private func append(
        _ byte: UInt8
    ) {
        ensure(1)
        base[count] = byte
        count &+= 1
    }

    @inline(__always)
    private func append(
        _ entry: KeyEntry,
        from table: UnsafeMutablePointer<KeyTable>
    ) {
        let length = Int(entry.length)
        ensure(length &+ 16)
        let source = UnsafeRawPointer(table.pointee.bytes + Int(entry.offset))
        let destination = UnsafeMutableRawPointer(base + count)
        var offset = 0
        repeat {
            (destination + offset).storeBytes(
                of: (source + offset).loadUnaligned(as: SIMD16<UInt8>.self),
                as: SIMD16<UInt8>.self
            )
            offset &+= 16
        } while offset < length
        count &+= length
    }

    @inline(__always)
    private func append(
        _ string: String
    ) {
        if string.utf8.withContiguousStorageIfAvailable({ utf8 in
            append(utf8)
        }) == nil {
            var string = string
            string.withUTF8 { utf8 in
                append(utf8)
            }
        }
    }

    private func append(
        _ utf8: UnsafeBufferPointer<UInt8>
    ) {
        let length = utf8.count
        ensure(length &+ 20)
        var output = base + count
        output.pointee = .quote
        output += 1
        guard let source = utf8.baseAddress else {
            output.pointee = .quote
            count &+= 2
            return
        }
        var position = 0
        var isReserved = false
        while true {
            if length &- position >= 16 {
                let quotes = SIMD16<UInt8>(repeating: .quote)
                let backslashes = SIMD16<UInt8>(repeating: .backslash)
                let slashes = SIMD16<UInt8>(repeating: slash)
                let spaces = SIMD16<UInt8>(repeating: .space)
                while length &- position >= 32 {
                    let first = UnsafeRawPointer(source + position).loadUnaligned(as: SIMD16<UInt8>.self)
                    let second = UnsafeRawPointer(source + position + 16).loadUnaligned(as: SIMD16<UInt8>.self)
                    UnsafeMutableRawPointer(output).storeBytes(
                        of: first,
                        as: SIMD16<UInt8>.self
                    )
                    UnsafeMutableRawPointer(output + 16).storeBytes(
                        of: second,
                        as: SIMD16<UInt8>.self
                    )
                    let stops = (first .== quotes) .| (first .== backslashes) .| (first .== slashes) .| (first .< spaces)
                        .| (second .== quotes) .| (second .== backslashes) .| (second .== slashes) .| (second .< spaces)
                    if any(stops) {
                        break
                    }
                    position &+= 32
                    output += 32
                }
                while length &- position >= 16 {
                    let chunk = UnsafeRawPointer(source + position).loadUnaligned(as: SIMD16<UInt8>.self)
                    UnsafeMutableRawPointer(output).storeBytes(
                        of: chunk,
                        as: SIMD16<UInt8>.self
                    )
                    let stops = (chunk .== quotes) .| (chunk .== backslashes) .| (chunk .== slashes) .| (chunk .< spaces)
                    if any(stops) {
                        break
                    }
                    position &+= 16
                    output += 16
                }
            }
            if length &- position >= 8 {
                let word = UnsafeRawPointer(source + position).loadUnaligned(as: UInt64.self)
                UnsafeMutableRawPointer(output).storeBytes(
                    of: word,
                    as: UInt64.self
                )
                let ones: UInt64 = 0x0101_0101_0101_0101
                let quoted = word ^ (ones &* 0x22)
                let escaped = word ^ (ones &* 0x5C)
                let slashed = word ^ slashes
                let controls = (word &- ones &* 0x20) & ~word
                let stops = controls | (quoted &- ones) & ~quoted | (escaped &- ones) & ~escaped | (slashed &- ones) & ~slashed
                if stops & 0x8080_8080_8080_8080 == 0 {
                    position &+= 8
                    output += 8
                }
            }
            var byte: UInt8 = 0
            while position < length {
                byte = source[position]
                if byte < .space || byte == .quote || byte == .backslash || byte == slash {
                    break
                }
                output.pointee = byte
                output += 1
                position &+= 1
            }
            if position == length {
                break
            }
            if !isReserved {
                count = output - base
                ensure((length &- position) &* 6 &+ 20)
                output = base + count
                isReserved = true
            }
            output.pointee = .backslash
            switch byte {
            case 0x08:
                output[1] = UInt8(ascii: "b")
                output += 2
            case 0x0C:
                output[1] = UInt8(ascii: "f")
                output += 2
            case 0x0A:
                output[1] = UInt8(ascii: "n")
                output += 2
            case 0x0D:
                output[1] = UInt8(ascii: "r")
                output += 2
            case 0x09:
                output[1] = UInt8(ascii: "t")
                output += 2
            case 0x00...0x1F:
                let high = byte &>> 4
                let low = byte & 0x0F
                output[1] = UInt8(ascii: "u")
                output[2] = .digitZero
                output[3] = .digitZero
                output[4] = .digitZero &+ high
                output[5] = low < 10 ? .digitZero &+ low : UInt8(ascii: "A") &+ low &- 10
                output += 6
            default:
                output[1] = byte
                output += 2
            }
            position &+= 1
        }
        output.pointee = .quote
        count = output - base &+ 1
    }

    private func write(
        _ json: JSON,
        depth: Int
    ) {
        var bytes = [UInt8]()
        do {
            try JSON.serialize(
                json,
                into: &bytes,
                depth: depth,
                limit: limit,
                options: options
            )
        } catch {
            if deferred == nil {
                deferred = error
            }
            bytes = [0x6E, 0x75, 0x6C, 0x6C]
        }
        ensure(bytes.count + 1)
        bytes.withUnsafeBufferPointer { bytes in
            if let address = bytes.baseAddress {
                (base + count).update(
                    from: address,
                    count: bytes.count
                )
            }
        }
        count += bytes.count
        base[count] = .comma
        count += 1
    }

    @inline(__always)
    private func write<Element>(
        _ array: [Element],
        depth: Int,
        _ body: (Element) -> Void
    ) {
        append(.openBracket)
        for element in array {
            body(element)
        }
        seal(
            .closeBracket,
            isEmpty: array.isEmpty,
            depth: depth
        )
    }

    private func write(
        _ integers: UnsafeBufferPointer<Int64>,
        depth: Int
    ) {
        append(.openBracket)
        let isRoot = frameCount == 0
        if isRoot {
            expected = integers.count
        }
        var position = 0
        while position < integers.count {
            if isRoot {
                completed = position
            }
            let length = Swift.min(integers.count - position, 64)
            ensure(length * NumberWriter.capacity)
            count += NumberWriter.write(
                UnsafeBufferPointer(rebasing: integers[position..<position + length]),
                to: base + count
            )
            position += length
        }
        if isRoot {
            expected = 0
        }
        seal(
            .closeBracket,
            isEmpty: integers.isEmpty,
            depth: depth
        )
    }

    private func write(
        _ integers: UnsafeBufferPointer<UInt64>,
        depth: Int
    ) {
        append(.openBracket)
        let isRoot = frameCount == 0
        if isRoot {
            expected = integers.count
        }
        var position = 0
        while position < integers.count {
            if isRoot {
                completed = position
            }
            let length = Swift.min(integers.count - position, 64)
            ensure(length * NumberWriter.capacity)
            count += NumberWriter.write(
                UnsafeBufferPointer(rebasing: integers[position..<position + length]),
                to: base + count
            )
            position += length
        }
        if isRoot {
            expected = 0
        }
        seal(
            .closeBracket,
            isEmpty: integers.isEmpty,
            depth: depth
        )
    }

    private func write(
        _ doubles: [Double],
        depth: Int
    ) -> Bool {
        guard doubles.allSatisfy(\.isFinite) else {
            return false
        }
        append(.openBracket)
        let isRoot = frameCount == 0
        doubles.withUnsafeBufferPointer { doubles in
            if isRoot {
                expected = doubles.count
            }
            var position = 0
            while position < doubles.count {
                if isRoot {
                    completed = position
                }
                let length = Swift.min(doubles.count - position, 64)
                ensure(length * NumberWriter.capacity)
                count += NumberWriter.write(
                    UnsafeBufferPointer(rebasing: doubles[position..<position + length]),
                    to: base + count
                )
                position += length
            }
            if isRoot {
                expected = 0
            }
        }
        seal(
            .closeBracket,
            isEmpty: doubles.isEmpty,
            depth: depth
        )
        return true
    }

    private func write(
        _ arrays: [[Double]],
        depth: Int
    ) -> Bool {
        let start = count
        append(.openBracket)
        for array in arrays {
            guard write(
                array,
                depth: depth + 1
            ) else {
                count = start
                return false
            }
        }
        seal(
            .closeBracket,
            isEmpty: arrays.isEmpty,
            depth: depth
        )
        return true
    }

    deinit {
        if isOwned {
            free(base)
        }
        frames.deallocate()
        free(values)
        free(slots)
        hashes?.deallocate()
        for table in tables {
            free(table.pointee.entries)
            table.pointee.bytes.deallocate()
            table.deinitialize(count: 1)
            table.deallocate()
        }
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension EncodingBuffer.Value {

    fileprivate init<T>(
        _ type: T.Type
    ) {
        switch ObjectIdentifier(type) {
        case ObjectIdentifier(String.self):
            self = .string
        case ObjectIdentifier(Bool.self):
            self = .bool
        case ObjectIdentifier(Double.self):
            self = .double
        case ObjectIdentifier(Float.self):
            self = .float
        case ObjectIdentifier(Int.self):
            self = .int
        case ObjectIdentifier(Int8.self):
            self = .int8
        case ObjectIdentifier(Int16.self):
            self = .int16
        case ObjectIdentifier(Int32.self):
            self = .int32
        case ObjectIdentifier(Int64.self):
            self = .int64
        case ObjectIdentifier(UInt.self):
            self = .uint
        case ObjectIdentifier(UInt8.self):
            self = .uint8
        case ObjectIdentifier(UInt16.self):
            self = .uint16
        case ObjectIdentifier(UInt32.self):
            self = .uint32
        case ObjectIdentifier(UInt64.self):
            self = .uint64
        case ObjectIdentifier(JSON.Number.self):
            self = .number
        case ObjectIdentifier(Date.self):
            self = .date
        case ObjectIdentifier(Data.self):
            self = .data
        case ObjectIdentifier(URL.self):
            self = .url
        case ObjectIdentifier(Decimal.self):
            self = .decimal
        case ObjectIdentifier([String].self):
            self = .strings
        case ObjectIdentifier([Bool].self):
            self = .bools
        case ObjectIdentifier([Double].self):
            self = .doubles
        case ObjectIdentifier([[Double]].self):
            self = .nestedDoubles
        case ObjectIdentifier([[[Double]]].self):
            self = .deeplyNestedDoubles
        case ObjectIdentifier([Float].self):
            self = .floats
        case ObjectIdentifier([Int].self):
            self = .ints
        case ObjectIdentifier([Int8].self):
            self = .int8s
        case ObjectIdentifier([Int16].self):
            self = .int16s
        case ObjectIdentifier([Int32].self):
            self = .int32s
        case ObjectIdentifier([Int64].self):
            self = .int64s
        case ObjectIdentifier([UInt].self):
            self = .unsignedIntegers
        case ObjectIdentifier([UInt8].self):
            self = .uint8s
        case ObjectIdentifier([UInt16].self):
            self = .uint16s
        case ObjectIdentifier([UInt32].self):
            self = .uint32s
        case ObjectIdentifier([UInt64].self):
            self = .uint64s
        default:
            if MemoryLayout<T>.size == 16,
               MemoryLayout<T>.alignment == 16,
               #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *) {
                if T.self == Int128.self {
                    self = .int128
                    return
                } else if T.self == UInt128.self {
                    self = .uint128
                    return
                }
            }
            self = .encodable
        }
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
protocol BufferElementsEncodable {

    static func encode(
        elementsAt pointer: UnsafeRawPointer,
        into buffer: EncodingBuffer,
        index: Int,
        keyType: (any CodingKey.Type)?,
        key: UnsafeRawPointer?
    ) throws

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Array: BufferElementsEncodable where Element: Encodable {

    static func encode(
        elementsAt pointer: UnsafeRawPointer,
        into buffer: EncodingBuffer,
        index: Int,
        keyType: (any CodingKey.Type)?,
        key: UnsafeRawPointer?
    ) throws {
        try pointer.assumingMemoryBound(to: [Element].self).pointee.withUnsafeBufferPointer { elements in
            try buffer.nest(
                elements,
                index: index,
                keyType: keyType,
                key: key
            )
        }
    }

}

extension UInt8 {

    fileprivate static let quote: UInt8 = 0x22
    fileprivate static let backslash: UInt8 = 0x5C
    fileprivate static let slash: UInt8 = 0x2F
    fileprivate static let space: UInt8 = 0x20
    fileprivate static let comma: UInt8 = 0x2C
    fileprivate static let colon: UInt8 = 0x3A
    fileprivate static let digitZero: UInt8 = 0x30
    fileprivate static let openBrace: UInt8 = 0x7B
    fileprivate static let closeBrace: UInt8 = 0x7D
    fileprivate static let openBracket: UInt8 = 0x5B
    fileprivate static let closeBracket: UInt8 = 0x5D

}
