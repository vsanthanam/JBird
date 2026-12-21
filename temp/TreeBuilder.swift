// JBird
// TreeBuilder.swift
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

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON {

    struct TreeBuilder: ~Copyable {

        init(
            _ nodes: UnsafeMutablePointer<UInt64>,
            _ count: Int,
            _ source: UnsafePointer<UInt8>,
            _ options: DeserializationOptions
        ) {
            self.nodes = nodes
            nodeCount = count
            self.source = source
            requireUniqueKeys = options.contains(.requireUniqueKeys)
            omitNullValues = options.contains(.omitNullValues)
            omitNullObjectValues = omitNullValues || options.contains(.omitNullKeys)

            valueCapacity = min(
                count,
                .largestInitialValueCapacity
            )
            values = .allocate(capacity: valueCapacity)
            keyIDCapacity = .initialKeyIDCapacity
            keyIDs = .allocate(capacity: keyIDCapacity)
            frameCapacity = .initialFrameCapacity
            frames = .allocate(capacity: frameCapacity)
            slotCapacity = .initialSlotCapacity
            slots = allocate_slots(slotCapacity)
        }

        consuming func build() throws(DeserializationError) -> JSON {
            let nodes = UnsafePointer(nodes)
            let source = source
            let count = nodeCount
            var index = 0
            var end = -1
            var isObject = false
            var slot = values
            var limit = values + valueCapacity

            while index < count {
                if isObject {
                    internKey(at: index)
                    index &+= 1
                }
                let head = nodes[index &<< 1]
                let payload = nodes[(index &<< 1) &+ 1]
                index &+= 1

                if slot == limit {
                    valueCount = slot - values
                    growValues()
                    slot = values + valueCount
                    limit = values + valueCapacity
                }

                switch Tape.kind(head) {
                case Tape.string:
                    slot.initialize(to: .string(Tape.string(head, payload, source)))
                    slot += 1
                case Tape.int:
                    slot.initialize(to: .number(Number(.int(Int64(bitPattern: payload)))))
                    slot += 1
                case Tape.uint:
                    slot.initialize(to: .number(Number(.uint(payload))))
                    slot += 1
                case Tape.decimal:
                    slot.initialize(to: .number(Number(.decimal(significand: payload, exponent: Tape.exponent(head), isNegative: head & Tape.negative != 0))))
                    slot += 1
                case Tape.wide:
                    slot.initialize(to: .number(Tape.number(head, payload, source)))
                    slot += 1
                case Tape.trueValue:
                    slot.initialize(to: .bool(true))
                    slot += 1
                case Tape.falseValue:
                    slot.initialize(to: .bool(false))
                    slot += 1
                case Tape.null:
                    if !omitNullValues || isObject || end < 0 {
                        slot.initialize(to: .null)
                        slot += 1
                    }
                case Tape.array:
                    if Tape.length(head) == 0 {
                        slot.initialize(to: .array([]))
                        slot += 1
                    } else {
                        end = Int(truncatingIfNeeded: payload)
                        isObject = false
                        push(
                            frame: .init(
                                valueStart: slot - values,
                                keyStart: -1,
                                end: end
                            )
                        )
                        continue
                    }
                default:
                    if Tape.length(head) == 0 {
                        slot.initialize(to: .object([:]))
                        slot += 1
                    } else {
                        end = Int(truncatingIfNeeded: payload)
                        isObject = true
                        push(
                            frame: .init(
                                valueStart: slot - values,
                                keyStart: keyIDCount,
                                end: end
                            )
                        )
                        continue
                    }
                }

                while index == end {
                    valueCount = slot - values
                    if isObject {
                        try closeObject()
                    } else {
                        closeArray()
                    }
                    slot = values + valueCount
                    limit = values + valueCapacity
                    if frameCount > 0 {
                        let frame = frames[frameCount &- 1]
                        end = frame.end
                        isObject = frame.keyStart >= 0
                    } else {
                        end = -1
                        isObject = false
                    }
                }
            }

            valueCount = 0
            return values.move()
        }

        private struct Frame {
            var valueStart: Int
            var keyStart: Int
            var end: Int
        }

        fileprivate struct KeySlot {
            var bytes: UnsafePointer<UInt8>?
            var count: Int
            var hash: UInt32
            var id: UInt32
        }

        private final class Shape {

            init(
                ids: [UInt32],
                template: [String: Int]
            ) {
                self.ids = ids
                self.template = template
            }

            let ids: [UInt32]
            let template: [String: Int]

        }

        private struct Members: Sequence, IteratorProtocol {

            init(
                keys: UnsafePointer<String>,
                ids: UnsafePointer<UInt32>,
                values: UnsafeMutablePointer<JSON>,
                count: Int
            ) {
                self.keys = keys
                self.ids = ids
                self.values = values
                self.count = count
            }

            var underestimatedCount: Int {
                count &- index
            }

            @inline(__always)
            mutating func next() -> (String, JSON)? {
                guard index < count else {
                    return nil
                }
                let member = (keys[Int(ids[index])], (values + index).move())
                index &+= 1
                return member
            }

            private let keys: UnsafePointer<String>
            private let ids: UnsafePointer<UInt32>
            private let values: UnsafeMutablePointer<JSON>
            private let count: Int
            private var index = 0

        }

        private let nodes: UnsafeMutablePointer<UInt64>
        private let nodeCount: Int
        private let source: UnsafePointer<UInt8>
        private let requireUniqueKeys: Bool
        private let omitNullValues: Bool
        private let omitNullObjectValues: Bool

        private var values: UnsafeMutablePointer<JSON>
        private var valueCount = 0
        private var valueCapacity: Int
        private var keyIDs: UnsafeMutablePointer<UInt32>
        private var keyIDCount = 0
        private var keyIDCapacity: Int
        private var frames: UnsafeMutablePointer<Frame>
        private var frameCount = 0
        private var frameCapacity: Int
        private var scratch: UnsafeMutablePointer<UInt8>?
        private var scratchCapacity = 0

        private var keys = ContiguousArray<String>()
        private var slots: UnsafeMutablePointer<KeySlot>
        private var slotCapacity: Int
        private var ownedKeyBytes = ContiguousArray<UnsafeMutablePointer<UInt8>>()
        private var stamps: UnsafeMutablePointer<Int>?
        private var stampCapacity = 0
        private var stamp = 0
        private var shapes = ContiguousArray<Shape?>()
        private var shapeCount = 0

        @inline(__always)
        private mutating func push(
            _ value: consuming JSON
        ) {
            if valueCount == valueCapacity {
                growValues()
            }
            (values + valueCount).initialize(to: value)
            valueCount &+= 1
        }

        @inline(never)
        private mutating func growValues() {
            let capacity = valueCapacity * 2
            let grown = UnsafeMutablePointer<JSON>.allocate(capacity: capacity)
            grown.moveInitialize(
                from: values,
                count: valueCount
            )
            values.deallocate()
            values = grown
            valueCapacity = capacity
        }

        @inline(__always)
        private mutating func push(
            keyID id: UInt32
        ) {
            if keyIDCount == keyIDCapacity {
                growKeyIDs()
            }
            keyIDs[keyIDCount] = id
            keyIDCount &+= 1
        }

        @inline(never)
        private mutating func growKeyIDs() {
            let capacity = keyIDCapacity * 2
            let grown = UnsafeMutablePointer<UInt32>.allocate(capacity: capacity)
            grown.moveInitialize(
                from: keyIDs,
                count: keyIDCount
            )
            keyIDs.deallocate()
            keyIDs = grown
            keyIDCapacity = capacity
        }

        @inline(__always)
        private mutating func push(
            frame: Frame
        ) {
            if frameCount == frameCapacity {
                growFrames()
            }
            frames[frameCount] = frame
            frameCount &+= 1
        }

        @inline(never)
        private mutating func growFrames() {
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
        private mutating func internKey(
            at index: Int
        ) {
            let head = nodes[index &<< 1]
            let count = Tape.length(head)
            let bytes = source + Int(truncatingIfNeeded: nodes[(index &<< 1) &+ 1])
            if head & Tape.escaped == 0 {
                push(
                    keyID: intern(
                        bytes,
                        count,
                        at: index,
                        owned: false
                    )
                )
            } else {
                push(
                    keyID: internEscaped(
                        bytes,
                        count,
                        at: index
                    )
                )
            }
        }

        @inline(never)
        private mutating func internEscaped(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            at index: Int
        ) -> UInt32 {
            if scratchCapacity < count {
                scratch?.deallocate()
                scratchCapacity = max(
                    count,
                    scratchCapacity * 2,
                    .minimumScratchCapacity
                )
                scratch = .allocate(capacity: scratchCapacity)
            }
            let buffer = scratch.unsafelyUnwrapped
            var isASCII = true
            let written = Tape.unescape(
                bytes,
                count,
                into: buffer,
                isASCII: &isASCII
            )
            return intern(
                UnsafePointer(buffer),
                written,
                at: index,
                owned: true
            )
        }

        @inline(__always)
        private mutating func intern(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            at index: Int,
            owned: Bool
        ) -> UInt32 {
            let hash = hash_key(
                bytes,
                count
            )
            let mask = slotCapacity &- 1
            var position = Int(truncatingIfNeeded: hash) & mask
            while true {
                let slot = slots[position]
                guard let existing = slot.bytes else {
                    break
                }
                if slot.hash == hash, slot.count == count,
                   memcmp(existing, bytes, count) == 0 {
                    return slot.id
                }
                position = (position &+ 1) & mask
            }
            return insertKey(
                bytes,
                count,
                hash,
                at: index,
                owned: owned
            )
        }

        @inline(never)
        private mutating func insertKey(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            _ hash: UInt32,
            at index: Int,
            owned: Bool
        ) -> UInt32 {
            let string = Tape.string(
                nodes[index &<< 1],
                nodes[(index &<< 1) &+ 1],
                source
            )
            var stored = bytes
            if owned {
                let copy = UnsafeMutablePointer<UInt8>.allocate(capacity: max(count, 1))
                copy.update(
                    from: bytes,
                    count: count
                )
                ownedKeyBytes.append(copy)
                stored = UnsafePointer(copy)
            }
            if (keys.count + 1) * 2 > slotCapacity {
                growSlots()
            }
            let id = UInt32(keys.count)
            keys.append(string)
            let mask = slotCapacity &- 1
            var position = Int(truncatingIfNeeded: hash) & mask
            while slots[position].bytes != nil {
                position = (position &+ 1) & mask
            }
            slots[position] = KeySlot(
                bytes: stored,
                count: count,
                hash: hash,
                id: id
            )
            return id
        }

        private mutating func growSlots() {
            let capacity = slotCapacity * 2
            let grown = allocate_slots(capacity)
            let mask = capacity &- 1
            for index in 0..<slotCapacity {
                let slot = slots[index]
                guard slot.bytes != nil else {
                    continue
                }
                var target = Int(truncatingIfNeeded: slot.hash) & mask
                while grown[target].bytes != nil {
                    target = (target &+ 1) & mask
                }
                grown[target] = slot
            }
            slots.deallocate()
            slots = grown
            slotCapacity = capacity
        }

        @inline(__always)
        private mutating func closeArray() {
            frameCount &-= 1
            let first = frames[frameCount].valueStart
            let count = valueCount - first
            let source = values + first
            var array: [JSON]
            switch count {
            case 1:
                array = [source.move()]
            case 2:
                array = [
                    source.move(),
                    (source + 1).move()
                ]
            case 3:
                array = [
                    source.move(),
                    (source + 1).move(),
                    (source + 2).move()
                ]
            case 4:
                array = [
                    source.move(),
                    (source + 1).move(),
                    (source + 2).move(),
                    (source + 3).move()
                ]
            case ...Int.appendedArrayLimit:
                array = []
                array.reserveCapacity(count)
                for index in 0..<count {
                    array.append((source + index).move())
                }
            default:
                array = [JSON](unsafeUninitializedCapacity: count) { buffer, initialized in
                    buffer.baseAddress.unsafelyUnwrapped.moveInitialize(from: source, count: count)
                    initialized = count
                }
            }
            valueCount = first
            push(.array(array))
        }

        private mutating func closeObject() throws(DeserializationError) {
            let frame = frames[frameCount - 1]
            let count = valueCount - frame.valueStart
            let source = values + frame.valueStart
            let ids = keyIDs + frame.keyStart

            if requireUniqueKeys,
               count > 1 {
                try checkUnique(
                    ids,
                    count
                )
            }

            frameCount &-= 1
            valueCount = frame.valueStart
            keyIDCount = frame.keyStart

            let canUseShape = count >= 2 && !omitNullObjectValues
            var signature: UInt64 = 0
            if canUseShape {
                signature = UInt64(truncatingIfNeeded: count) &* .hashSeed
                for index in 0..<count {
                    signature = (signature ^ UInt64(ids[index])) &* .signaturePrime
                }
                if let shape = shape(matching: signature, ids, count) {
                    push(.object(shape.template.mapValues { (source + $0).move() }))
                    return
                }
            }

            var kept = count
            if omitNullObjectValues {
                kept = 0
                for index in 0..<count {
                    if (source + index).pointee.isNull {
                        continue
                    }
                    if kept != index {
                        (source + kept).moveInitialize(
                            from: source + index,
                            count: 1
                        )
                        ids[kept] = ids[index]
                    }
                    kept &+= 1
                }
            }

            let object = keys.withUnsafeBufferPointer { keys in
                Object(
                    Members(
                        keys: keys.baseAddress.unsafelyUnwrapped,
                        ids: ids,
                        values: source,
                        count: kept
                    )
                ) { _, value in
                    value
                }
            }

            if canUseShape,
               object.count == count,
               shapeCount < .maxShapes {
                cacheShape(signature, ids, count)
            }
            push(.object(object))
        }

        private mutating func checkUnique(
            _ ids: UnsafeMutablePointer<UInt32>,
            _ count: Int
        ) throws(DeserializationError) {
            if stampCapacity < keys.count {
                let capacity = max(
                    keys.count,
                    stampCapacity * 2
                )
                let grown = UnsafeMutablePointer<Int>.allocate(capacity: capacity)
                grown.initialize(
                    repeating: 0,
                    count: capacity
                )
                if let stamps {
                    grown.update(
                        from: stamps,
                        count: stampCapacity
                    )
                    stamps.deallocate()
                }
                stamps = grown
                stampCapacity = capacity
            }
            stamp += 1
            let stamps = stamps.unsafelyUnwrapped
            for index in 0..<count {
                let id = Int(ids[index])
                if stamps[id] == stamp {
                    throw .duplicateKey
                }
                stamps[id] = stamp
            }
        }

        @inline(__always)
        private func shape(
            matching signature: UInt64,
            _ ids: UnsafeMutablePointer<UInt32>,
            _ count: Int
        ) -> Shape? {
            guard shapeCount > 0 else {
                return nil
            }
            let mask = .shapeSlots &- 1
            var index = Int(truncatingIfNeeded: signature >> 40) & mask
            while let shape = shapes[index] {
                if shape.ids.count == count {
                    let matches = shape.ids.withUnsafeBufferPointer { buffer in
                        #if canImport(Darwin)
                            memcmp(
                                buffer.baseAddress,
                                ids,
                                count &* 4
                            ) == 0
                        #else
                            memcmp(
                                buffer.baseAddress.unsafelyUnwrapped,
                                ids,
                                count &* 4
                            ) == 0
                        #endif
                    }
                    if matches {
                        return shape
                    }
                }
                index = (index &+ 1) & mask
            }
            return nil
        }

        @inline(never)
        private mutating func cacheShape(
            _ signature: UInt64,
            _ ids: UnsafeMutablePointer<UInt32>,
            _ count: Int
        ) {
            var template = [String: Int]()
            for index in 0..<count {
                template[keys[Int(ids[index])]] = index
            }
            let shape = Shape(
                ids: [UInt32](
                    UnsafeBufferPointer(
                        start: ids,
                        count: count
                    )
                ),
                template: template
            )
            if shapes.isEmpty {
                shapes = ContiguousArray(
                    repeating: nil,
                    count: .shapeSlots
                )
            }
            let mask = .shapeSlots &- 1
            var index = Int(truncatingIfNeeded: signature >> 40) & mask
            while shapes[index] != nil {
                index = (index &+ 1) & mask
            }
            shapes[index] = shape
            shapeCount += 1
        }

        deinit {
            values.deinitialize(count: valueCount)
            values.deallocate()
            keyIDs.deallocate()
            frames.deallocate()
            slots.deallocate()
            scratch?.deallocate()
            stamps?.deallocate()
            for bytes in ownedKeyBytes {
                bytes.deallocate()
            }
            nodes.deallocate()
        }

    }

}

extension Int {

    fileprivate static let maxShapes = 256
    fileprivate static let shapeSlots = 512
    fileprivate static let appendedArrayLimit = 32
    fileprivate static let largestInitialValueCapacity = 16384
    fileprivate static let initialKeyIDCapacity = 64
    fileprivate static let initialFrameCapacity = 32
    fileprivate static let initialSlotCapacity = 64
    fileprivate static let minimumScratchCapacity = 25

}

extension UInt64 {

    fileprivate static let hashSeed: UInt64 = 0x9E37_79B9_7F4A_7C15
    fileprivate static let hashMultiplier: UInt64 = 0xFF51_AFD7_ED55_8CCD
    fileprivate static let hashFinalizer: UInt64 = 0xC4CE_B9FE_1A85_EC53
    fileprivate static let signaturePrime: UInt64 = 0x100_0000_01B3

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func hash_key(
    _ bytes: UnsafePointer<UInt8>,
    _ count: Int
) -> UInt32 {
    var hash = UInt64(truncatingIfNeeded: count) &* .hashSeed
    var position = UnsafeRawPointer(bytes)
    var remaining = count
    while remaining >= 8 {
        hash = (hash ^ position.loadUnaligned(as: UInt64.self)) &* .hashMultiplier
        hash ^= hash >> 29
        position += 8
        remaining -= 8
    }
    if remaining >= 4 {
        let head = UInt64(position.loadUnaligned(as: UInt32.self))
        let tail = UInt64(
            position.loadUnaligned(
                fromByteOffset: remaining - 4,
                as: UInt32.self
            )
        )
        hash = (hash ^ (head | (tail << 32))) &* .hashMultiplier
    } else if remaining > 0 {
        let head = UInt64(position.load(as: UInt8.self))
        let middle = UInt64(
            position.load(
                fromByteOffset: remaining >> 1,
                as: UInt8.self
            )
        )
        let tail = UInt64(
            position.load(
                fromByteOffset: remaining - 1,
                as: UInt8.self
            )
        )
        hash = (hash ^ (head | (middle << 8) | (tail << 16))) &* .hashMultiplier
    }
    hash ^= hash >> 32
    hash = hash &* .hashFinalizer
    hash ^= hash >> 32
    return UInt32(truncatingIfNeeded: hash)
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
private func allocate_slots(
    _ capacity: Int
) -> UnsafeMutablePointer<JSON.TreeBuilder.KeySlot> {
    let size = capacity * MemoryLayout<JSON.TreeBuilder.KeySlot>.stride
    let memory = UnsafeMutableRawPointer.allocate(byteCount: size, alignment: MemoryLayout<JSON.TreeBuilder.KeySlot>.alignment)
    memset(memory, 0, size)
    return memory.assumingMemoryBound(to: JSON.TreeBuilder.KeySlot.self)
}
