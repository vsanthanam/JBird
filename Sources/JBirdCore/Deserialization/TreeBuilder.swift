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

    /// Makes the value of a document from its tape.
    ///
    /// The builder does not call itself for the values inside of a container, so it can build a document that is nested as deep as the tape is.
    /// It keeps the values that it has built for the containers that are still open in one stack, and moves them into a container when the
    /// tape reaches its end.
    struct TreeBuilder: ~Copyable {

        init(
            _ nodes: UnsafePointer<Tape.Node>,
            _ numbers: ContiguousArray<Number>,
            _ options: DeserializationOptions
        ) {
            self.nodes = nodes
            self.numbers = numbers
            requireUniqueKeys = options.contains(.requireUniqueKeys)
            validateUTF8 = !options.contains(.allowInvalidUTF8)
            omitNullValues = options.contains(.omitNullValues)
            omitNullObjectValues = omitNullValues || options.contains(.omitNullKeys)

            valueCapacity = .initialValueCapacity
            values = .allocate(capacity: valueCapacity)
            keyIDCapacity = .initialKeyIDCapacity
            keyIDs = .allocate(capacity: keyIDCapacity)
            frameCapacity = .initialFrameCapacity
            frames = .allocate(capacity: frameCapacity)
            slotCapacity = .initialSlotCapacity
            slots = allocate_slots(slotCapacity)
            predictions = .allocate(capacity: .predictionSlots)
            predictions.initialize(
                repeating: nil,
                count: .predictionSlots
            )
        }

        /// Make the value of a node, and of everything inside of it.
        /// - Parameter start: The index of the node.
        /// - Returns: The value.
        /// - Throws: An error, if a string is not UTF-8 or a key is repeated, and the options do not allow it.
        consuming func build(
            from start: Int
        ) throws -> JSON {
            var index = start
            var end = -1
            var isObject = false

            // The place of the container that is open, which the shape of an object inside of it is predicted from.
            var context: UInt32 = 0
            // The keys that the object that is open is predicted to have, if it has had the predicted ones so far.
            var members: UnsafeMutablePointer<Member>?
            var memberCount = 0
            var keyStart = 0

            while true {
                if isObject {
                    let key = nodes[index]
                    let position = keyIDCount &- keyStart
                    if let predicted = members,
                       position < memberCount,
                       predicted[position].count == key.length,
                       equal_bytes(predicted[position].bytes, key.bytes, key.length) {
                        push(keyID: predicted[position].id)
                    } else {
                        if members != nil {
                            members = nil
                            frames[frameCount &- 1].prediction = nil
                        }
                        try push(keyID: intern(key))
                    }
                    index &+= 1
                }
                let node = nodes[index]
                index &+= 1
                switch node.kind {
                case Tape.Node.null:
                    if isObject || frameCount == 0 || !omitNullValues {
                        push(.null)
                    }
                case Tape.Node.false:
                    push(.bool(false))
                case Tape.Node.true:
                    push(.bool(true))
                case Tape.Node.int:
                    push(.number(Number(.int(Int64(bitPattern: node.payload)))))
                case Tape.Node.uint:
                    push(.number(Number(.uint(node.payload))))
                case Tape.Node.decimal:
                    push(.number(Number(.decimal(significand: node.payload, exponent: node.exponent, isNegative: node.isNegative))))
                case Tape.Node.wide:
                    push(.number(numbers[Int(truncatingIfNeeded: node.payload)]))
                case Tape.Node.string:
                    try push(
                        .string(
                            make_string(
                                node,
                                validateUTF8
                            )
                        )
                    )
                case Tape.Node.array:
                    let length = node.length
                    if length == 0 {
                        push(.array([]))
                    } else if node.end &- index == length,
                              !omitNullValues {
                        try push(
                            .array(
                                make_array(
                                    nodes + index,
                                    length,
                                    numbers,
                                    validateUTF8
                                )
                            )
                        )
                        index = node.end
                    } else {
                        context = isObject ? keyIDs[keyIDCount &- 1] &+ 1 : context &* .contextMultiplier &+ .contextIncrement
                        push(
                            frame: .init(
                                valueStart: valueCount,
                                keyStart: -1,
                                first: index,
                                end: node.end,
                                context: context,
                                prediction: nil
                            )
                        )
                        end = node.end
                        isObject = false
                        members = nil
                        continue
                    }
                default:
                    if node.length == 0 {
                        push(.object([:]))
                    } else {
                        // An object is predicted to have the keys of the last object that was in the same place, which is under the same
                        // key, or in an array in the same place. If it does, its keys are found without being hashed.
                        context = isObject ? keyIDs[keyIDCount &- 1] &+ 1 : context &* .contextMultiplier &+ .contextIncrement
                        let prediction = node.length >= 2 ? predictions[Int(truncatingIfNeeded: context) & (.predictionSlots &- 1)] : nil
                        push(
                            frame: .init(
                                valueStart: valueCount,
                                keyStart: keyIDCount,
                                first: index,
                                end: node.end,
                                context: context,
                                prediction: prediction
                            )
                        )
                        end = node.end
                        isObject = true
                        keyStart = keyIDCount
                        if let prediction {
                            (members, memberCount) = prediction._withUnsafeGuaranteedRef { ($0.members, $0.ids.count) }
                        } else {
                            members = nil
                        }
                        continue
                    }
                }

                while index == end {
                    if isObject {
                        try closeObject()
                    } else {
                        closeArray()
                    }
                    if frameCount > 0 {
                        let frame = frames[frameCount &- 1]
                        end = frame.end
                        isObject = frame.keyStart >= 0
                        context = frame.context
                        keyStart = frame.keyStart
                        if let prediction = frame.prediction {
                            (members, memberCount) = prediction._withUnsafeGuaranteedRef { ($0.members, $0.ids.count) }
                        } else {
                            members = nil
                        }
                    } else {
                        end = -1
                        isObject = false
                        members = nil
                    }
                }
                if frameCount == 0 {
                    break
                }
            }

            valueCount = 0
            return values.move()
        }

        private struct Frame {
            var valueStart: Int
            var keyStart: Int
            var first: Int
            var end: Int
            var context: UInt32
            var prediction: Unmanaged<Shape>?
        }

        /// A key of a shape.
        fileprivate struct Member {
            var bytes: UnsafePointer<UInt8>
            var count: Int
            var id: UInt32
        }

        fileprivate struct KeySlot {
            var bytes: UnsafePointer<UInt8>?
            var count: Int
            var hash: UInt32
            var id: UInt32
        }

        /// The keys of an object in the order that they were written, and an object with those keys to make other objects from.
        private final class Shape {

            init(
                ids: [UInt32],
                template: Object,
                order: [Int],
                members: UnsafeMutablePointer<Member>
            ) {
                self.ids = ids
                self.template = template
                self.order = order
                self.members = members
            }

            let ids: [UInt32]
            let template: Object

            /// The keys, in the order that they were written, with where their bytes are in the document.
            let members: UnsafeMutablePointer<Member>

            /// The place among the values, in the order that they were written, of each value of the template, in the order that the
            /// values of the template are mapped.
            let order: [Int]

            deinit {
                members.deallocate()
            }

        }

        private let nodes: UnsafePointer<Tape.Node>
        private let numbers: ContiguousArray<Number>
        private let requireUniqueKeys: Bool
        private let validateUTF8: Bool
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

        private var keys = ContiguousArray<String>()
        private let predictions: UnsafeMutablePointer<Unmanaged<Shape>?>
        private var slots: UnsafeMutablePointer<KeySlot>
        private var slotCapacity: Int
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

        /// The number that stands for a key in this document. Keys with the same bytes have the same number, and share one string.
        @inline(__always)
        private mutating func intern(
            _ node: Tape.Node
        ) throws -> UInt32 {
            let bytes = node.bytes
            let count = node.length
            let hash = hash_key(
                bytes,
                count
            )
            let mask = slotCapacity &- 1
            var index = Int(truncatingIfNeeded: hash) & mask
            while true {
                let slot = slots[index]
                guard let existing = slot.bytes else {
                    break
                }
                if slot.hash == hash,
                   slot.count == count,
                   equal_bytes(existing, bytes, count) {
                    return slot.id
                }
                index = (index &+ 1) & mask
            }
            return try insertKey(
                node,
                hash
            )
        }

        @inline(never)
        private mutating func insertKey(
            _ node: Tape.Node,
            _ hash: UInt32
        ) throws -> UInt32 {
            let string = try make_string(
                node,
                validateUTF8
            )
            if (keys.count + 1) * 2 > slotCapacity {
                growSlots()
            }
            let id = UInt32(keys.count)
            keys.append(string)
            let mask = slotCapacity &- 1
            var index = Int(truncatingIfNeeded: hash) & mask
            while slots[index].bytes != nil {
                index = (index &+ 1) & mask
            }
            slots[index] = KeySlot(
                bytes: node.bytes,
                count: node.length,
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
            if count <= .appendedArrayLimit {
                array = []
                array.reserveCapacity(count)
                for index in 0..<count {
                    array.append((source + index).move())
                }
            } else {
                array = [JSON](unsafeUninitializedCapacity: count) { buffer, initialized in
                    buffer.baseAddress.unsafelyUnwrapped.moveInitialize(
                        from: source,
                        count: count
                    )
                    initialized = count
                }
            }
            valueCount = first
            push(.array(array))
        }

        private mutating func closeObject() throws {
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
            let prediction = Int(truncatingIfNeeded: frame.context) & (.predictionSlots &- 1)
            var signature: UInt64 = 0
            if canUseShape {
                if let predicted = frame.prediction {
                    // Every key was the one that was predicted, so if there are as many as were predicted, the shape is the predicted one.
                    let object: Object? = predicted._withUnsafeGuaranteedRef { shape in
                        shape.ids.count == count ? make_object(shape.template, shape.order, source) : nil
                    }
                    if let object {
                        push(.object(object))
                        return
                    }
                }
                signature = UInt64(truncatingIfNeeded: count) &* .hashSeed
                for index in 0..<count {
                    signature = (signature ^ UInt64(ids[index])) &* .signaturePrime
                }
                if let shape = shape(matching: signature, ids, count) {
                    predictions[prediction] = .passUnretained(shape)
                    push(.object(make_object(shape.template, shape.order, source)))
                    return
                }
            }

            var object = Object(minimumCapacity: count)
            if omitNullObjectValues {
                for index in 0..<count {
                    let value = (source + index).move()
                    if value.isNull {
                        continue
                    }
                    object[keys[Int(ids[index])]] = value
                }
            } else {
                for index in 0..<count {
                    object[keys[Int(ids[index])]] = (source + index).move()
                }
            }

            if canUseShape,
               object.count == count,
               shapeCount < .maxShapes,
               let shape = cacheShape(
                   signature,
                   ids,
                   count,
                   object,
                   frame.first
               ) {
                predictions[prediction] = .passUnretained(shape)
            }
            push(.object(object))
        }

        private mutating func checkUnique(
            _ ids: UnsafeMutablePointer<UInt32>,
            _ count: Int
        ) throws {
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
                    throw DeserializationError.duplicateKey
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
            _ count: Int,
            _ object: Object,
            _ first: Int
        ) -> Shape? {
            // Mapping the values of a dictionary keeps its keys where they are, so every dictionary that is mapped from this one has its
            // values mapped in the same order. The order is found by mapping the place of each value.
            var places = object.mapValues { _ in 0 }
            for index in 0..<count {
                places[keys[Int(ids[index])]] = index
            }
            var order = [Int]()
            order.reserveCapacity(count)
            let template = places.mapValues { place in
                order.append(place)
                return JSON.null
            }
            guard order.count == count else {
                return nil
            }
            let members = UnsafeMutablePointer<Member>.allocate(capacity: count)
            var position = first
            for index in 0..<count {
                let key = nodes[position]
                (members + index).initialize(
                    to: Member(
                        bytes: key.bytes,
                        count: key.length,
                        id: ids[index]
                    )
                )
                let value = nodes[position &+ 1]
                position = value.isContainer ? value.end : position &+ 2
            }
            let shape = Shape(
                ids: [UInt32](
                    UnsafeBufferPointer(
                        start: ids,
                        count: count
                    )
                ),
                template: template,
                order: order,
                members: members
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
            return shape
        }

        deinit {
            values.deinitialize(count: valueCount)
            values.deallocate()
            keyIDs.deallocate()
            frames.deallocate()
            slots.deallocate()
            stamps?.deallocate()
            predictions.deallocate()
        }

    }

}

extension Int {

    fileprivate static let maxShapes = 256
    fileprivate static let shapeSlots = 512
    fileprivate static let appendedArrayLimit = 32
    fileprivate static let initialValueCapacity = 64
    fileprivate static let initialKeyIDCapacity = 64
    fileprivate static let initialFrameCapacity = 256
    fileprivate static let initialSlotCapacity = 64
    fileprivate static let predictionSlots = 64

}

extension UInt64 {

    fileprivate static let hashSeed: UInt64 = 0x9E37_79B9_7F4A_7C15
    fileprivate static let hashMultiplier: UInt64 = 0xFF51_AFD7_ED55_8CCD
    fileprivate static let hashFinalizer: UInt64 = 0xC4CE_B9FE_1A85_EC53
    fileprivate static let signaturePrime: UInt64 = 0x100_0000_01B3

}

extension UInt32 {

    fileprivate static let contextMultiplier: UInt32 = 31
    fileprivate static let contextIncrement: UInt32 = 0x8000_0007

}

/// Make an object that has the keys of another one.
/// - Parameters:
///   - template: An object that has the keys.
///   - order: The place among the values of each value of the template, in the order that the values of the template are mapped.
///   - values: The values, in the order that they were written, which are moved out of.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func make_object(
    _ template: JSON.Object,
    _ order: [Int],
    _ values: UnsafeMutablePointer<JSON>
) -> JSON.Object {
    // The keys are already where they belong in the template, so the values are put in a copy of it without hashing a key or looking one
    // up.
    order.withUnsafeBufferPointer { order in
        var next = 0
        return template.mapValues { _ in
            let value = (values + order[next]).move()
            next &+= 1
            return value
        }
    }
}

/// Make the string of a node.
/// - Parameters:
///   - node: A node that is a string.
///   - validate: Whether to throw an error if the string is not UTF-8. Otherwise, the bytes that are not are replaced.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
func make_string(
    _ node: JSON.Tape.Node,
    _ validate: Bool
) throws -> String {
    let string = make_text(node)
    if node.isUnverifiedText,
       validate,
       !has_bytes(
           string,
           node.bytes,
           node.length
       ) {
        throw JSON.DeserializationError.invalidUnicode
    }
    return string
}

/// Make the string of a node, without checking that its bytes are UTF-8. The bytes that are not are replaced.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
func make_text(
    _ node: JSON.Tape.Node
) -> String {
    let count = node.length
    guard count > 0 else {
        return ""
    }
    return String(
        decoding: UnsafeBufferPointer(
            start: node.bytes,
            count: count
        ),
        as: UTF8.self
    )
}

/// Whether a string has the bytes that it was made from, which it does not if they are not UTF-8.
@inline(never)
func has_bytes(
    _ string: String,
    _ bytes: UnsafePointer<UInt8>,
    _ count: Int
) -> Bool {
    let utf8 = string.utf8
    return utf8.count == count && utf8.withContiguousStorageIfAvailable { buffer in
        #if canImport(Darwin)
            memcmp(
                buffer.baseAddress,
                bytes,
                count
            ) == 0
        #else
            memcmp(
                buffer.baseAddress.unsafelyUnwrapped,
                bytes,
                count
            ) == 0
        #endif
    } ?? utf8.elementsEqual(UnsafeBufferPointer(start: bytes, count: count))
}

/// Make an array from nodes that are next to each other, none of which is a container with something inside of it.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func make_array(
    _ nodes: UnsafePointer<JSON.Tape.Node>,
    _ count: Int,
    _ numbers: ContiguousArray<JSON.Number>,
    _ validate: Bool
) throws -> [JSON] {
    if count <= .appendedArrayLimit {
        var array = [JSON]()
        array.reserveCapacity(count)
        for index in 0..<count {
            try array.append(
                make_scalar(
                    nodes[index],
                    numbers,
                    validate
                )
            )
        }
        return array
    }
    return try [JSON](unsafeUninitializedCapacity: count) { buffer, initialized in
        let target = buffer.baseAddress.unsafelyUnwrapped
        for index in 0..<count {
            do {
                try (target + index).initialize(
                    to: make_scalar(
                        nodes[index],
                        numbers,
                        validate
                    )
                )
            } catch {
                initialized = index
                throw error
            }
        }
        initialized = count
    }
}

/// Make the value of a node that is not a container with something inside of it.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func make_scalar(
    _ node: JSON.Tape.Node,
    _ numbers: ContiguousArray<JSON.Number>,
    _ validate: Bool
) throws -> JSON {
    switch node.kind {
    case JSON.Tape.Node.null:
        .null
    case JSON.Tape.Node.false:
        .bool(false)
    case JSON.Tape.Node.true:
        .bool(true)
    case JSON.Tape.Node.int:
        .number(JSON.Number(.int(Int64(bitPattern: node.payload))))
    case JSON.Tape.Node.uint:
        .number(JSON.Number(.uint(node.payload)))
    case JSON.Tape.Node.decimal:
        .number(JSON.Number(.decimal(significand: node.payload, exponent: node.exponent, isNegative: node.isNegative)))
    case JSON.Tape.Node.wide:
        .number(numbers[Int(truncatingIfNeeded: node.payload)])
    case JSON.Tape.Node.string:
        try .string(
            make_string(
                node,
                validate
            )
        )
    case JSON.Tape.Node.array:
        .array([])
    default:
        .object([:])
    }
}

/// Whether two runs of bytes of the same length are the same. Keys are mostly short, and a short run is compared without a call.
@inline(__always)
private func equal_bytes(
    _ first: UnsafePointer<UInt8>,
    _ second: UnsafePointer<UInt8>,
    _ count: Int
) -> Bool {
    let first = UnsafeRawPointer(first)
    let second = UnsafeRawPointer(second)
    if count > 16 {
        return memcmp(first, second, count) == 0
    }
    if count >= 8 {
        // The first eight bytes and the last eight bytes are all of the bytes, some of them twice.
        let tail = count &- 8
        return first.loadUnaligned(as: UInt64.self) == second.loadUnaligned(as: UInt64.self)
            && first.loadUnaligned(fromByteOffset: tail, as: UInt64.self) == second.loadUnaligned(fromByteOffset: tail, as: UInt64.self)
    }
    if count >= 4 {
        let tail = count &- 4
        return first.loadUnaligned(as: UInt32.self) == second.loadUnaligned(as: UInt32.self)
            && first.loadUnaligned(fromByteOffset: tail, as: UInt32.self) == second.loadUnaligned(fromByteOffset: tail, as: UInt32.self)
    }
    if count == 0 {
        return true
    }
    let middle = count &>> 1
    let last = count &- 1
    return first.load(as: UInt8.self) == second.load(as: UInt8.self)
        && first.load(fromByteOffset: middle, as: UInt8.self) == second.load(fromByteOffset: middle, as: UInt8.self)
        && first.load(fromByteOffset: last, as: UInt8.self) == second.load(fromByteOffset: last, as: UInt8.self)
}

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
    let memory = UnsafeMutableRawPointer.allocate(
        byteCount: size,
        alignment: MemoryLayout<JSON.TreeBuilder.KeySlot>.alignment
    )
    memset(memory, 0, size)
    return memory.assumingMemoryBound(to: JSON.TreeBuilder.KeySlot.self)
}
