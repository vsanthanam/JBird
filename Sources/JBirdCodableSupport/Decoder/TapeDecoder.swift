// JBird
// TapeDecoder.swift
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
final class TapeDocument {

    // MARK: - Initializers

    init?(
        _ buffer: UnsafeRawBufferPointer,
        userInfo: [CodingUserInfoKey: Any]
    ) {
        let limit = JSON.currentInputSizeLimit
        guard let start = buffer.baseAddress?.assumingMemoryBound(to: UInt8.self),
              limit == 0 || buffer.count <= limit,
              let tape = Tape.read(
                  start,
                  buffer.count,
                  maxDepth: JSON.currentRecursionDepthLimit,
                  allowByteOrderMark: true
              ) else {
            return nil
        }
        nodes = UnsafePointer(tape.nodes)
        source = start
        sourceCount = buffer.count
        self.userInfo = userInfo
        if case .useDefaultKeys = JSON.Decoder.decodingStrategy.unsafelyUnwrapped.keyDecodingStrategy {
            usesDefaultKeys = true
        } else {
            usesDefaultKeys = false
        }
        buckets = .allocate(capacity: .shapeBuckets)
        buckets.initialize(
            repeating: nil,
            count: .shapeBuckets
        )
        arrayTypes = .allocate(capacity: .arrayKindSlots)
        arrayTypes.initialize(
            repeating: nil,
            count: .arrayKindSlots
        )
        arrayKinds = .allocate(capacity: .arrayKindSlots)
        arrayKinds.initialize(
            repeating: .none,
            count: .arrayKindSlots
        )
    }

    // MARK: - API

    let nodes: UnsafePointer<UInt64>
    @exclusivity(unchecked) private(set) var source: UnsafePointer<UInt8>
    let sourceCount: Int
    let userInfo: [CodingUserInfoKey: Any]
    let usesDefaultKeys: Bool
    @exclusivity(unchecked) var nesting = 0

    @inline(__always)
    func head(
        _ node: Int
    ) -> UInt64 {
        nodes[node &<< 1]
    }

    @inline(__always)
    func payload(
        _ node: Int
    ) -> UInt64 {
        nodes[(node &<< 1) &+ 1]
    }

    @inline(__always)
    func next(
        after node: Int
    ) -> Int {
        Tape.next(
            after: node,
            nodes
        )
    }

    @inline(never)
    func json(
        at node: Int
    ) -> JSON {
        Tape.json(
            at: node,
            nodes,
            source
        )
    }

    @inline(__always)
    func string(
        at node: Int
    ) -> String {
        Tape.string(
            head(node),
            payload(node),
            source
        )
    }

    @inline(__always)
    func integer<T>(
        _ type: T.Type,
        at node: Int
    ) -> T? where T: FixedWidthInteger & JSONNumberInitializable {
        let head = head(node)
        let payload = payload(node)
        switch Tape.kind(head) {
        case Tape.int:
            return T(exactly: Int64(bitPattern: payload))
        case Tape.uint:
            return T(exactly: payload)
        case Tape.decimal,
             Tape.wide:
            return try? T(jsonNumber: Tape.number(head, payload, source))
        default:
            return nil
        }
    }

    @inline(__always)
    func double(
        at node: Int
    ) -> Double? {
        let head = head(node)
        let payload = payload(node)
        switch Tape.kind(head) {
        case Tape.decimal:
            let value = Tape.double(
                significand: payload,
                exponent: Tape.exponent(head)
            )
            guard value.isFinite,
                  value != 0 || payload == 0 else {
                return nil
            }
            return head & Tape.negative != 0 ? -value : value
        case Tape.int:
            return Double(Int64(bitPattern: payload))
        case Tape.uint:
            return Double(payload)
        case Tape.wide:
            return try? Double(jsonNumber: Tape.number(head, payload, source))
        default:
            return nil
        }
    }

    @inline(__always)
    func float(
        at node: Int
    ) -> Float? {
        let head = head(node)
        guard Tape.isNumber(head) else {
            return nil
        }
        return try? Float(jsonNumber: Tape.number(head, payload(node), source))
    }

    @inline(__always)
    func scalars<Scalar>(
        of type: Scalar.Type,
        at node: Int
    ) -> [Scalar]? where Scalar: TapeScalar {
        let count = Tape.length(head(node))
        switch count {
        case 0:
            return []
        case 1:
            guard let first = Scalar.scalar(at: node &+ 1, in: self) else {
                return nil
            }
            return [first]
        case 2:
            guard let first = Scalar.scalar(at: node &+ 1, in: self),
                  let second = Scalar.scalar(at: node &+ 2, in: self) else {
                return nil
            }
            return [first, second]
        case 3:
            guard let first = Scalar.scalar(at: node &+ 1, in: self),
                  let second = Scalar.scalar(at: node &+ 2, in: self),
                  let third = Scalar.scalar(at: node &+ 3, in: self) else {
                return nil
            }
            return [first, second, third]
        default:
            return manyScalars(
                of: type,
                from: node &+ 1,
                count: count
            )
        }
    }

    @inline(__always)
    func rows<Scalar>(
        of type: Scalar.Type,
        at node: Int
    ) -> [[Scalar]]? where Scalar: TapeScalar {
        let count = Tape.length(head(node))
        var child = node &+ 1
        var isComplete = true
        let rows = [[Scalar]](unsafeUninitializedCapacity: count) { buffer, initialized in
            let base = buffer.baseAddress.unsafelyUnwrapped
            for index in 0..<count {
                guard Tape.kind(head(child)) == Tape.array,
                      let row = scalars(of: type, at: child) else {
                    isComplete = false
                    return
                }
                (base + index).initialize(to: row)
                initialized = index &+ 1
                child = Int(truncatingIfNeeded: payload(child))
            }
        }
        return isComplete ? rows : nil
    }

    @inline(__always)
    func arrayKind<T>(
        of type: T.Type
    ) -> TapeArrayKind {
        let identifier = ObjectIdentifier(type)
        let bits = unsafeBitCast(
            identifier,
            to: UInt.self
        )
        let slot = Int(truncatingIfNeeded: ((bits &>> 4) ^ (bits &>> 11)) & UInt(.arrayKindSlots &- 1))
        if arrayTypes[slot] == identifier {
            return arrayKinds[slot]
        }
        return classify(
            type,
            into: slot
        )
    }

    @inline(__always)
    func acquire(
        node: Int,
        parent: TapeDecoder
    ) -> TapeDecoder {
        if let decoder = free {
            free = decoder.nextFree
            decoder.nextFree = nil
            decoder.node = node
            decoder.parent = parent
            return decoder
        }
        return TapeDecoder(
            document: self,
            node: node,
            parent: parent
        )
    }

    @inline(__always)
    func recycle(
        _ decoder: TapeDecoder
    ) {
        guard !isFinished else {
            return
        }
        decoder.parent = nil
        if decoder.pathKey != nil {
            decoder.pathKey = nil
        }
        decoder.nextFree = free
        free = decoder
    }

    func shape(
        for keyType: ObjectIdentifier,
        count: Int,
        matching decoder: TapeDecoder
    ) -> TapeShape? {
        let bits = unsafeBitCast(
            keyType,
            to: UInt.self
        )
        let slot = Int(truncatingIfNeeded: ((bits &>> 4) ^ (bits &>> 11)) & UInt(.shapeBuckets &- 1))
        var candidate = buckets[slot]
        var probes = 0
        while let shape = candidate?.object {
            if shape.keyType == keyType {
                if shape.count == count,
                   decoder.matches(shape) {
                    return shape
                }
                probes &+= 1
                if probes == .shapeProbeLimit {
                    return nil
                }
            }
            candidate = shape.next
        }
        guard shapes.count < .shapeLimit,
              let shape = decoder.makeShape(
                  for: keyType,
                  count: count
              ) else {
            return nil
        }
        shape.next = buckets[slot]
        buckets[slot] = TapeUnowned(shape)
        shapes.append(shape)
        return shape
    }

    func drain() {
        isFinished = true
        free = nil
    }

    func detach() {
        let copy = UnsafeMutablePointer<UInt8>.allocate(capacity: max(sourceCount, 1))
        copy.update(
            from: source,
            count: sourceCount
        )
        owned = copy
        source = UnsafePointer(copy)
    }

    // MARK: - Private

    @exclusivity(unchecked) private var free: TapeDecoder?
    @exclusivity(unchecked) private var isFinished = false
    @exclusivity(unchecked) private var shapes = ContiguousArray<TapeShape>()
    @exclusivity(unchecked) private var owned: UnsafeMutablePointer<UInt8>?
    private let buckets: UnsafeMutablePointer<TapeUnowned<TapeShape>?>
    private let arrayTypes: UnsafeMutablePointer<ObjectIdentifier?>
    private let arrayKinds: UnsafeMutablePointer<TapeArrayKind>

    @inline(never)
    private func manyScalars<Scalar>(
        of type: Scalar.Type,
        from first: Int,
        count: Int
    ) -> [Scalar]? where Scalar: TapeScalar {
        if Scalar.isTrivial,
           count <= .scratchLimit {
            return withUnsafeTemporaryAllocation(
                of: type,
                capacity: count
            ) { scratch -> [Scalar]? in
                let base = scratch.baseAddress.unsafelyUnwrapped
                for index in 0..<count {
                    guard let scalar = Scalar.scalar(at: first &+ index, in: self) else {
                        return nil
                    }
                    (base + index).initialize(to: scalar)
                }
                return Array(
                    UnsafeBufferPointer(
                        start: base,
                        count: count
                    )
                )
            }
        }
        var isComplete = true
        let scalars = [Scalar](unsafeUninitializedCapacity: count) { buffer, initialized in
            let base = buffer.baseAddress.unsafelyUnwrapped
            for index in 0..<count {
                guard let scalar = Scalar.scalar(at: first &+ index, in: self) else {
                    isComplete = false
                    return
                }
                (base + index).initialize(to: scalar)
                initialized = index &+ 1
            }
        }
        return isComplete ? scalars : nil
    }

    @inline(never)
    private func classify<T>(
        _ type: T.Type,
        into slot: Int
    ) -> TapeArrayKind {
        let kind: TapeArrayKind = switch ObjectIdentifier(type) {
        case ObjectIdentifier([String].self):
            .strings
        case ObjectIdentifier([Bool].self):
            .bools
        case ObjectIdentifier([Double].self):
            .doubles
        case ObjectIdentifier([Float].self):
            .floats
        case ObjectIdentifier([Int].self):
            .ints
        case ObjectIdentifier([Int8].self):
            .int8s
        case ObjectIdentifier([Int16].self):
            .int16s
        case ObjectIdentifier([Int32].self):
            .int32s
        case ObjectIdentifier([Int64].self):
            .int64s
        case ObjectIdentifier([UInt].self):
            .unsignedIntegers
        case ObjectIdentifier([UInt8].self):
            .uint8s
        case ObjectIdentifier([UInt16].self):
            .uint16s
        case ObjectIdentifier([UInt32].self):
            .uint32s
        case ObjectIdentifier([UInt64].self):
            .uint64s
        default:
            if let arrayType = type as? any TapeElementsDecodable.Type {
                .elements(arrayType)
            } else {
                .none
            }
        }
        arrayTypes[slot] = ObjectIdentifier(type)
        arrayKinds[slot] = kind
        return kind
    }

    // MARK: - Deinit

    deinit {
        nodes.deallocate()
        owned?.deallocate()
        buckets.deallocate()
        arrayTypes.deallocate()
        arrayKinds.deallocate()
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
struct TapeUnowned<Object> where Object: AnyObject {

    init(
        _ object: Object
    ) {
        self.object = object
    }

    unowned(unsafe) let object: Object

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
enum TapeArrayKind {
    case none
    case strings
    case bools
    case doubles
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
    case elements(any TapeElementsDecodable.Type)
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
protocol TapeElementsDecodable {

    static func elements<T>(
        from decoder: TapeDecoder,
        as type: T.Type
    ) throws -> T

    static var empty: [Never] { get }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Array: TapeElementsDecodable where Element: Decodable {

    static func elements<T>(
        from decoder: TapeDecoder,
        as type: T.Type
    ) throws -> T {
        try unsafeBitCast(
            decoder.elements(of: Element.self),
            to: type
        )
    }

    static var empty: [Never] {
        unsafeBitCast(
            [Element](),
            to: [Never].self
        )
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
protocol TapeScalar {

    static var isTrivial: Bool { get }

    static func scalar(
        at node: Int,
        in document: TapeDocument
    ) -> Self?

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension TapeScalar {

    @inline(__always)
    static var isTrivial: Bool {
        true
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension TapeScalar where Self: FixedWidthInteger & JSONNumberInitializable {

    @inline(__always)
    static func scalar(
        at node: Int,
        in document: TapeDocument
    ) -> Self? {
        document.integer(
            Self.self,
            at: node
        )
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String: TapeScalar {

    @inline(__always)
    static var isTrivial: Bool {
        false
    }

    @inline(__always)
    static func scalar(
        at node: Int,
        in document: TapeDocument
    ) -> String? {
        guard Tape.kind(document.head(node)) == Tape.string else {
            return nil
        }
        return document.string(at: node)
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Bool: TapeScalar {

    @inline(__always)
    static func scalar(
        at node: Int,
        in document: TapeDocument
    ) -> Bool? {
        let kind = Tape.kind(document.head(node))
        guard kind == Tape.trueValue || kind == Tape.falseValue else {
            return nil
        }
        return kind == Tape.trueValue
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Double: TapeScalar {

    @inline(__always)
    static func scalar(
        at node: Int,
        in document: TapeDocument
    ) -> Double? {
        document.double(at: node)
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Float: TapeScalar {

    @inline(__always)
    static func scalar(
        at node: Int,
        in document: TapeDocument
    ) -> Float? {
        document.float(at: node)
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int: TapeScalar {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int8: TapeScalar {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int16: TapeScalar {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int32: TapeScalar {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int64: TapeScalar {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt: TapeScalar {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt8: TapeScalar {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt16: TapeScalar {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt32: TapeScalar {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt64: TapeScalar {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
final class TapeShape {

    init(
        keyType: ObjectIdentifier,
        count: Int,
        heads: UnsafeMutablePointer<UInt64>,
        offsets: UnsafeMutablePointer<UInt64>,
        keys: ContiguousArray<String>
    ) {
        self.keyType = keyType
        self.count = count
        self.heads = heads
        self.offsets = offsets
        self.keys = keys
    }

    let keyType: ObjectIdentifier
    let count: Int
    let heads: UnsafeMutablePointer<UInt64>
    let offsets: UnsafeMutablePointer<UInt64>
    let keys: ContiguousArray<String>
    @exclusivity(unchecked) var next: TapeUnowned<TapeShape>?
    @exclusivity(unchecked) var memoKeys = ContiguousArray<String>()
    @exclusivity(unchecked) var memoPositions = ContiguousArray<Int32>()

    func position(
        of key: String,
        hint: Int
    ) -> Int {
        if hint < count,
           keys[hint] == key {
            return hint
        }
        guard count > .linearLookupLimit else {
            return keys.firstIndex(of: key) ?? -1
        }
        if index.isEmpty {
            index.reserveCapacity(count)
            for (position, key) in keys.enumerated() {
                index[key] = position
            }
        }
        return index[key] ?? -1
    }

    @exclusivity(unchecked) private var index = [String: Int]()

    deinit {
        heads.deallocate()
        offsets.deallocate()
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
final class TapeDecoder: Decoder {

    // MARK: - Initializers

    init(
        document: TapeDocument,
        node: Int,
        parent: TapeDecoder?
    ) {
        self.document = document
        self.node = node
        self.parent = parent
    }

    // MARK: - API

    let document: TapeDocument
    @exclusivity(unchecked) var node: Int
    @exclusivity(unchecked) var parent: TapeDecoder?
    @exclusivity(unchecked) var pathKey: (any CodingKey)?
    @exclusivity(unchecked) var pathIndex = -1
    @exclusivity(unchecked) var nextFree: TapeDecoder?
    @exclusivity(unchecked) var shape: TapeUnowned<TapeShape>?
    @exclusivity(unchecked) var mapping: [String: Int]?
    @exclusivity(unchecked) var values: UnsafeMutablePointer<UInt32>?
    @exclusivity(unchecked) var valueCapacity = 0
    @exclusivity(unchecked) var lookups = 0

    static func withRoot<T>(
        for data: Data,
        userInfo: [CodingUserInfoKey: Any],
        otherwise legacy: () throws -> T,
        _ body: (TapeDecoder) throws -> T
    ) throws -> T {
        try data.withUnsafeBytes { buffer in
            guard var document = TapeDocument(
                buffer,
                userInfo: userInfo
            ) else {
                return try legacy()
            }
            var root: TapeDecoder? = TapeDecoder(
                document: document,
                node: 0,
                parent: nil
            )
            defer {
                root = nil
                document.drain()
                if !isKnownUniquelyReferenced(&document) {
                    document.detach()
                }
            }
            return try body(root.unsafelyUnwrapped)
        }
    }

    var json: JSON {
        document.json(at: node)
    }

    func path(
        appending key: any CodingKey
    ) -> [any CodingKey] {
        codingPath + CollectionOfOne(key)
    }

    @inline(__always)
    func decodeValue<T>(
        _ type: T.Type
    ) throws -> T where T: Decodable {
        try primitive(
            type,
            at: node
        ) {
            try decodeComposite(type)
        }
    }

    @inline(__always)
    func decodeValue<T>(
        _ type: T.Type,
        at node: Int,
        key: some CodingKey
    ) throws -> T where T: Decodable {
        try primitive(
            type,
            at: node
        ) {
            try decodeNested(
                type,
                at: node,
                key: key
            )
        }
    }

    @inline(__always)
    func decodeValue<T>(
        _ type: T.Type,
        at node: Int,
        index: Int
    ) throws -> T where T: Decodable {
        try primitive(
            type,
            at: node
        ) {
            try decodeNested(
                type,
                at: node,
                index: index
            )
        }
    }

    func nested(
        at node: Int,
        key: any CodingKey
    ) -> TapeDecoder {
        let decoder = TapeDecoder(
            document: document,
            node: node,
            parent: self
        )
        decoder.pathKey = key
        return decoder
    }

    func nested(
        at node: Int,
        index: Int
    ) -> TapeDecoder {
        let decoder = TapeDecoder(
            document: document,
            node: node,
            parent: self
        )
        decoder.pathIndex = index
        return decoder
    }

    func elements<Element>(
        of type: Element.Type
    ) throws -> [Element] where Element: Decodable {
        let document = document
        let count = Tape.length(document.head(node))
        guard count > 0 else {
            return []
        }
        var child = node &+ 1
        if Tape.kind(document.head(child)) == Tape.array,
           let rows = rows(of: type) {
            return rows
        }
        var frame: TapeDecoder?
        var elements: [Element]
        let nesting = document.nesting
        if nesting < .inlineNesting {
            document.nesting = nesting &+ 1
            defer {
                document.nesting = nesting
            }
            elements = try [Element](unsafeUninitializedCapacity: count) { buffer, initialized in
                let base = buffer.baseAddress.unsafelyUnwrapped
                for index in 0..<count {
                    try (base + index).initialize(
                        to: element(
                            type,
                            at: child,
                            index: index,
                            reusing: &frame
                        )
                    )
                    initialized = index &+ 1
                    child = document.next(after: child)
                }
            }
        } else {
            elements = []
            elements.reserveCapacity(count)
            for index in 0..<count {
                try elements.append(
                    element(
                        type,
                        at: child,
                        index: index,
                        reusing: &frame
                    )
                )
                child = document.next(after: child)
            }
        }
        if frame != nil,
           isKnownUniquelyReferenced(&frame) {
            let decoder = frame.unsafelyUnwrapped
            decoder.pathIndex = -1
            document.recycle(decoder)
        }
        return elements
    }

    @inline(__always)
    private func element<Element>(
        _ type: Element.Type,
        at child: Int,
        index: Int,
        reusing frame: inout TapeDecoder?
    ) throws -> Element where Element: Decodable {
        try primitive(
            type,
            at: child
        ) {
            if frame == nil || !isKnownUniquelyReferenced(&frame) {
                frame = document.acquire(
                    node: child,
                    parent: self
                )
            }
            let decoder = frame.unsafelyUnwrapped
            decoder.node = child
            decoder.pathIndex = index
            return try decoder.decodeComposite(type)
        }
    }

    @inline(__always)
    func matches(
        _ shape: TapeShape
    ) -> Bool {
        let nodes = document.nodes
        let source = document.source
        let limit = document.sourceCount &- 8
        let heads = shape.heads
        let offsets = shape.offsets
        let values = values.unsafelyUnwrapped
        var child = node &+ 1
        for index in 0..<shape.count {
            let head = nodes[child &<< 1]
            guard head == heads[index] else {
                return false
            }
            let offset = Int(truncatingIfNeeded: nodes[(child &<< 1) &+ 1])
            let reference = Int(truncatingIfNeeded: offsets[index])
            if offset != reference {
                let length = Tape.length(head)
                let lhs = UnsafeRawPointer(source + offset)
                let rhs = UnsafeRawPointer(source + reference)
                if length >= 8 {
                    var position = 0
                    while position &+ 8 <= length {
                        guard lhs.loadUnaligned(fromByteOffset: position, as: UInt64.self) == rhs.loadUnaligned(fromByteOffset: position, as: UInt64.self) else {
                            return false
                        }
                        position &+= 8
                    }
                    if position < length {
                        guard lhs.loadUnaligned(fromByteOffset: length &- 8, as: UInt64.self) == rhs.loadUnaligned(fromByteOffset: length &- 8, as: UInt64.self) else {
                            return false
                        }
                    }
                } else if offset <= limit,
                          reference <= limit {
                    let mask: UInt64 = (1 &<< UInt64(truncatingIfNeeded: length &* 8)) &- 1
                    let difference = UInt64(littleEndian: lhs.loadUnaligned(as: UInt64.self)) ^ UInt64(littleEndian: rhs.loadUnaligned(as: UInt64.self))
                    guard difference & mask == 0 else {
                        return false
                    }
                } else {
                    guard memcmp(lhs, rhs, length) == 0 else {
                        return false
                    }
                }
            }
            let value = child &+ 1
            values[index] = UInt32(truncatingIfNeeded: value)
            child = Tape.next(
                after: value,
                nodes
            )
        }
        return true
    }

    func makeShape(
        for keyType: ObjectIdentifier,
        count: Int
    ) -> TapeShape? {
        let document = document
        let values = values.unsafelyUnwrapped
        var keys = ContiguousArray<String>()
        keys.reserveCapacity(count)
        var child = node &+ 1
        for index in 0..<count {
            keys.append(document.string(at: child))
            values[index] = UInt32(truncatingIfNeeded: child &+ 1)
            child = document.next(after: child &+ 1)
        }
        if count <= .linearUniquenessLimit {
            for index in 0..<count {
                for other in 0..<index where keys[other] == keys[index] {
                    return nil
                }
            }
        } else if Set(keys).count != count {
            return nil
        }
        let heads = UnsafeMutablePointer<UInt64>.allocate(capacity: max(count, 1))
        let offsets = UnsafeMutablePointer<UInt64>.allocate(capacity: max(count, 1))
        for index in 0..<count {
            let key = Int(values[index]) &- 1
            heads[index] = document.head(key)
            offsets[index] = document.payload(key)
        }
        return TapeShape(
            keyType: keyType,
            count: count,
            heads: heads,
            offsets: offsets,
            keys: keys
        )
    }

    @inline(__always)
    func value(
        for key: String,
        in shape: TapeShape
    ) -> Int? {
        let ordinal = lookups
        lookups = ordinal &+ 1
        if ordinal < shape.memoKeys.count,
           shape.memoKeys[ordinal] == key {
            let position = Int(shape.memoPositions[ordinal])
            return position < 0 ? nil : Int(values.unsafelyUnwrapped[position])
        }
        return search(
            for: key,
            in: shape,
            at: ordinal
        )
    }

    @inline(never)
    func search(
        for key: String,
        in shape: TapeShape,
        at ordinal: Int
    ) -> Int? {
        let position = shape.position(
            of: key,
            hint: ordinal
        )
        if ordinal < shape.memoKeys.count {
            shape.memoKeys[ordinal] = key
            shape.memoPositions[ordinal] = Int32(truncatingIfNeeded: position)
        } else if ordinal == shape.memoKeys.count,
                  ordinal < .memoLimit {
            shape.memoKeys.append(key)
            shape.memoPositions.append(Int32(truncatingIfNeeded: position))
        }
        return position < 0 ? nil : Int(values.unsafelyUnwrapped[position])
    }

    func find(
        _ key: String
    ) -> Int? {
        let count = Tape.length(document.head(node))
        var child = node &+ 1
        var found: Int?
        for _ in 0..<count {
            if document.string(at: child) == key {
                found = child &+ 1
            }
            child = document.next(after: child &+ 1)
        }
        return found
    }

    @inline(__always)
    func bool(
        at node: Int,
        path: () -> [any CodingKey]
    ) throws -> Bool {
        let kind = Tape.kind(document.head(node))
        if kind == Tape.trueValue {
            return true
        }
        if kind == Tape.falseValue {
            return false
        }
        return try mismatch(
            Bool.self,
            at: node,
            path: path
        )
    }

    @inline(__always)
    func string(
        at node: Int,
        path: () -> [any CodingKey]
    ) throws -> String {
        let document = document
        let head = document.head(node)
        if Tape.kind(head) == Tape.string {
            return Tape.string(
                head,
                document.payload(node),
                document.source
            )
        }
        return try mismatch(
            String.self,
            at: node,
            path: path
        )
    }

    @inline(__always)
    func integer<T>(
        _ type: T.Type,
        at node: Int,
        path: () -> [any CodingKey]
    ) throws -> T where T: FixedWidthInteger & JSONNumberInitializable & JSONInitializable {
        if let integer = document.integer(
            type,
            at: node
        ) {
            return integer
        }
        return try numberMismatch(
            type,
            at: node,
            path: path
        )
    }

    @inline(__always)
    func double(
        at node: Int,
        path: () -> [any CodingKey]
    ) throws -> Double {
        if let double = document.double(at: node) {
            return double
        }
        return try doubleMismatch(
            at: node,
            path: path
        )
    }

    @inline(__always)
    func float(
        at node: Int,
        path: () -> [any CodingKey]
    ) throws -> Float {
        if let float = document.float(at: node) {
            return float
        }
        return try floatMismatch(
            at: node,
            path: path
        )
    }

    // MARK: - Decoder

    var codingPath: [any CodingKey] {
        var path = [any CodingKey]()
        var current: TapeDecoder? = self
        while let decoder = current {
            if let key = decoder.pathKey {
                path.append(key)
            } else if decoder.pathIndex >= 0 {
                path.append(IndexCodingKey(decoder.pathIndex))
            }
            current = decoder.parent
        }
        path.reverse()
        return path
    }

    var userInfo: [CodingUserInfoKey: Any] {
        document.userInfo
    }

    func container<Key>(
        keyedBy type: Key.Type
    ) throws -> KeyedDecodingContainer<Key> where Key: CodingKey {
        let document = document
        let head = document.head(node)
        guard Tape.kind(head) == Tape.object else {
            throw objectMismatch()
        }
        let count = Tape.length(head)
        lookups = 0
        if document.usesDefaultKeys {
            if count > valueCapacity || valueCapacity == 0 {
                reserve(count)
            }
            let keyType = ObjectIdentifier(type)
            if let current = shape?.object,
               current.keyType == keyType,
               current.count == count,
               matches(current) {
                return KeyedDecodingContainer(TapeObjectDecoder<Key>(decoder: self))
            }
            if let found = document.shape(
                for: keyType,
                count: count,
                matching: self
            ) {
                shape = TapeUnowned(found)
                if mapping != nil {
                    mapping = nil
                }
                return KeyedDecodingContainer(TapeObjectDecoder<Key>(decoder: self))
            }
        }
        shape = nil
        mapping = makeMapping()
        return KeyedDecodingContainer(TapeObjectDecoder<Key>(decoder: self))
    }

    func unkeyedContainer() throws -> any UnkeyedDecodingContainer {
        let head = document.head(node)
        guard Tape.kind(head) == Tape.array else {
            throw arrayMismatch()
        }
        return TapeArrayDecoder(decoder: self)
    }

    func singleValueContainer() throws -> any SingleValueDecodingContainer {
        TapeValueDecoder(decoder: self)
    }

    // MARK: - Private

    @inline(never)
    private func reserve(
        _ count: Int
    ) {
        values?.deallocate()
        let capacity = max(count, .minimumValueCapacity)
        values = .allocate(capacity: capacity)
        valueCapacity = capacity
    }

    @inline(never)
    private func makeMapping() -> [String: Int] {
        let count = Tape.length(document.head(node))
        var mapping = [String: Int](minimumCapacity: count)
        var child = node &+ 1
        if document.usesDefaultKeys {
            for _ in 0..<count {
                mapping[document.string(at: child)] = child &+ 1
                child = document.next(after: child &+ 1)
            }
        } else {
            let path = codingPath
            for _ in 0..<count {
                let key = JSON.Decoder.decodeKey(
                    path: path,
                    key: document.string(at: child)
                )
                mapping[key.stringValue] = child &+ 1
                child = document.next(after: child &+ 1)
            }
        }
        return mapping
    }

    @inline(never)
    private func mismatch<T>(
        _ type: T.Type,
        at node: Int,
        path: () -> [any CodingKey]
    ) throws -> T where T: JSONInitializable {
        let value = document.json(at: node)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.typeMismatch(
                type,
                DecodingError.Context(
                    codingPath: path(),
                    debugDescription: "Expected \(type) but found \(value.backingTypeDescription)",
                    underlyingError: error
                )
            )
        }
    }

    @inline(never)
    private func numberMismatch<T>(
        _ type: T.Type,
        at node: Int,
        path: () -> [any CodingKey]
    ) throws -> T where T: JSONInitializable {
        let value = document.json(at: node)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: path(),
                underlyingError: error
            )
        }
    }

    @inline(never)
    private func doubleMismatch(
        at node: Int,
        path: () -> [any CodingKey]
    ) throws -> Double {
        let value = document.json(at: node)
        do {
            return try value.decodeDouble()
        } catch {
            throw DecodingError.numberMismatch(
                Double.self,
                value: value,
                codingPath: path(),
                underlyingError: error
            )
        }
    }

    @inline(never)
    private func floatMismatch(
        at node: Int,
        path: () -> [any CodingKey]
    ) throws -> Float {
        let value = document.json(at: node)
        do {
            return try value.decodeFloat()
        } catch {
            throw DecodingError.numberMismatch(
                Float.self,
                value: value,
                codingPath: path(),
                underlyingError: error
            )
        }
    }

    @inline(__always)
    private func primitive<T, F>(
        _ type: T.Type,
        at node: Int,
        otherwise fallback: () throws(F) -> T
    ) throws(F) -> T where T: Decodable, F: Error {
        let document = document
        let head = document.head(node)
        let kind = Tape.kind(head)
        if kind == Tape.string {
            guard type == String.self else {
                return try fallback()
            }
            return unsafeBitCast(
                Tape.string(
                    head,
                    document.payload(node),
                    document.source
                ),
                to: type
            )
        }
        if kind >= Tape.array {
            guard kind == Tape.array,
                  let value = array(
                      type,
                      at: node
                  ) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        }
        if kind <= Tape.trueValue {
            guard kind != Tape.null,
                  type == Bool.self else {
                return try fallback()
            }
            return unsafeBitCast(
                kind == Tape.trueValue,
                to: type
            )
        }
        return try number(
            type,
            at: node,
            otherwise: fallback
        )
    }

    @inline(never)
    private func number<T, F>(
        _ type: T.Type,
        at node: Int,
        otherwise fallback: () throws(F) -> T
    ) throws(F) -> T where T: Decodable, F: Error {
        let document = document
        if type == Int.self {
            guard let value = document.integer(Int.self, at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == Double.self {
            guard let value = document.double(at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == Float.self {
            guard let value = document.float(at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == Int8.self {
            guard let value = document.integer(Int8.self, at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == Int16.self {
            guard let value = document.integer(Int16.self, at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == Int32.self {
            guard let value = document.integer(Int32.self, at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == Int64.self {
            guard let value = document.integer(Int64.self, at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == UInt.self {
            guard let value = document.integer(UInt.self, at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == UInt8.self {
            guard let value = document.integer(UInt8.self, at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == UInt16.self {
            guard let value = document.integer(UInt16.self, at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == UInt32.self {
            guard let value = document.integer(UInt32.self, at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == UInt64.self {
            guard let value = document.integer(UInt64.self, at: node) else {
                return try fallback()
            }
            return unsafeBitCast(value, to: type)
        } else if type == JSON.Number.self {
            return unsafeBitCast(
                Tape.number(
                    document.head(node),
                    document.payload(node),
                    document.source
                ),
                to: type
            )
        } else if MemoryLayout<T>.size == 16,
                  #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *) {
            if type == Int128.self {
                guard let value = document.integer(Int128.self, at: node) else {
                    return try fallback()
                }
                return unsafeBitCast(value, to: type)
            } else if type == UInt128.self {
                guard let value = document.integer(UInt128.self, at: node) else {
                    return try fallback()
                }
                return unsafeBitCast(value, to: type)
            }
        }
        return try fallback()
    }

    @inline(never)
    private func array<T>(
        _ type: T.Type,
        at node: Int
    ) -> [Never]? where T: Decodable {
        let document = document
        switch document.arrayKind(of: type) {
        case .none:
            return nil
        case let .elements(arrayType):
            guard Tape.length(document.head(node)) == 0 else {
                return nil
            }
            return arrayType.empty
        case .strings:
            guard let scalars = document.scalars(of: String.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .bools:
            guard let scalars = document.scalars(of: Bool.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .doubles:
            guard let scalars = document.scalars(of: Double.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .floats:
            guard let scalars = document.scalars(of: Float.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .ints:
            guard let scalars = document.scalars(of: Int.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .int8s:
            guard let scalars = document.scalars(of: Int8.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .int16s:
            guard let scalars = document.scalars(of: Int16.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .int32s:
            guard let scalars = document.scalars(of: Int32.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .int64s:
            guard let scalars = document.scalars(of: Int64.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .unsignedIntegers:
            guard let scalars = document.scalars(of: UInt.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .uint8s:
            guard let scalars = document.scalars(of: UInt8.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .uint16s:
            guard let scalars = document.scalars(of: UInt16.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .uint32s:
            guard let scalars = document.scalars(of: UInt32.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        case .uint64s:
            guard let scalars = document.scalars(of: UInt64.self, at: node) else {
                return nil
            }
            return unsafeBitCast(scalars, to: [Never].self)
        }
    }

    @inline(never)
    private func rows<Element>(
        of type: Element.Type
    ) -> [Element]? where Element: Decodable {
        let document = document
        switch document.arrayKind(of: type) {
        case .none,
             .elements:
            return nil
        case .strings:
            guard let rows = document.rows(of: String.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .bools:
            guard let rows = document.rows(of: Bool.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .doubles:
            guard let rows = document.rows(of: Double.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .floats:
            guard let rows = document.rows(of: Float.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .ints:
            guard let rows = document.rows(of: Int.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .int8s:
            guard let rows = document.rows(of: Int8.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .int16s:
            guard let rows = document.rows(of: Int16.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .int32s:
            guard let rows = document.rows(of: Int32.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .int64s:
            guard let rows = document.rows(of: Int64.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .unsignedIntegers:
            guard let rows = document.rows(of: UInt.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .uint8s:
            guard let rows = document.rows(of: UInt8.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .uint16s:
            guard let rows = document.rows(of: UInt16.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .uint32s:
            guard let rows = document.rows(of: UInt32.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        case .uint64s:
            guard let rows = document.rows(of: UInt64.self, at: node) else {
                return nil
            }
            return unsafeBitCast(rows, to: [Element].self)
        }
    }

    @inline(never)
    private func decodeNested<T>(
        _ type: T.Type,
        at node: Int,
        key: any CodingKey
    ) throws -> T where T: Decodable {
        let document = document
        var decoder = document.acquire(
            node: node,
            parent: self
        )
        decoder.pathKey = key
        let value = try decoder.decodeComposite(type)
        if isKnownUniquelyReferenced(&decoder) {
            document.recycle(decoder)
        }
        return value
    }

    @inline(never)
    private func decodeNested<T>(
        _ type: T.Type,
        at node: Int,
        index: Int
    ) throws -> T where T: Decodable {
        let document = document
        var decoder = document.acquire(
            node: node,
            parent: self
        )
        decoder.pathIndex = index
        let value = try decoder.decodeComposite(type)
        if isKnownUniquelyReferenced(&decoder) {
            decoder.pathIndex = -1
            document.recycle(decoder)
        }
        return value
    }

    @inline(__always)
    private func decodeComposite<T>(
        _ type: T.Type
    ) throws -> T where T: Decodable {
        if Tape.kind(document.head(node)) == Tape.array,
           case let .elements(arrayType) = document.arrayKind(of: type) {
            return try arrayType.elements(
                from: self,
                as: type
            )
        }
        switch ObjectIdentifier(type) {
        case ObjectIdentifier(Date.self),
             ObjectIdentifier(Data.self),
             ObjectIdentifier(URL.self),
             ObjectIdentifier(Decimal.self):
            return try decodeFoundationValue(type)
        default:
            return try T(from: self)
        }
    }

    @inline(never)
    private func decodeFoundationValue<T>(
        _ type: T.Type
    ) throws -> T where T: Decodable {
        switch ObjectIdentifier(type) {
        case ObjectIdentifier(Date.self):
            try unsafeBitCast(
                JSON.Decoder.decodeDate(decoder: self),
                to: type
            )
        case ObjectIdentifier(Data.self):
            try unsafeBitCast(
                JSON.Decoder.decodeData(decoder: self),
                to: type
            )
        case ObjectIdentifier(URL.self):
            try unsafeBitCast(
                JSON.Decoder.decodeURL(decoder: self),
                to: type
            )
        case ObjectIdentifier(Decimal.self):
            try unsafeBitCast(
                decodeDecimal(),
                to: type
            )
        default:
            try T(from: self)
        }
    }

    private func decodeDecimal() throws -> Decimal {
        let head = document.head(node)
        let number: JSON.Number = if Tape.isNumber(head) {
            Tape.number(
                head,
                document.payload(node),
                document.source
            )
        } else {
            try JSON.Number(singleValueContainer().decode(Double.self))
        }
        do {
            return try number.convert()
        } catch {
            throw DecodingError.numberMismatch(
                Decimal.self,
                value: .number(number),
                codingPath: codingPath,
                underlyingError: error
            )
        }
    }

    @inline(never)
    private func objectMismatch() -> any Error {
        let value = json
        do {
            _ = try value.objectValue
        } catch {
            return DecodingError.typeMismatch(
                JSON.Object.self,
                DecodingError.Context(
                    codingPath: codingPath,
                    debugDescription: "Expected \(JSON.Object.self) but found \(value.backingTypeDescription)",
                    underlyingError: error
                )
            )
        }
        return DecodingError.typeMismatch(
            JSON.Object.self,
            DecodingError.Context(
                codingPath: codingPath,
                debugDescription: "Expected \(JSON.Object.self) but found \(value.backingTypeDescription)"
            )
        )
    }

    @inline(never)
    private func arrayMismatch() -> any Error {
        DecodingError.typeMismatch(
            JSON.Array.self,
            DecodingError.Context(
                codingPath: codingPath,
                debugDescription: "Expected \(JSON.Array.self) but found \(json.backingTypeDescription)"
            )
        )
    }

    // MARK: - Deinit

    deinit {
        values?.deallocate()
    }

}

extension Int {

    fileprivate static let shapeBuckets = 64
    fileprivate static let shapeProbeLimit = 8
    fileprivate static let shapeLimit = 512
    fileprivate static let arrayKindSlots = 32
    fileprivate static let inlineNesting = 8
    fileprivate static let linearUniquenessLimit = 24
    fileprivate static let linearLookupLimit = 16
    fileprivate static let memoLimit = 4096
    fileprivate static let scratchLimit = 128
    fileprivate static let minimumValueCapacity = 16

}
