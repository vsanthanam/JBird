// JBird
// MemberLookup.swift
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

/// The members of the object that a decoder decodes, and the way to find one of them by its key.
///
/// The way depends on the object:
///
/// - The members of a small object are looked through, starting from the one after the last one that was found. The members of an object
///   are mostly asked for in the order that they are written, so the first one that is looked at is mostly the right one.
/// - The members of a large object are put in a table when the first keyed container is made.
/// - If the keys are changed by a key decoding strategy, the changed keys are put in a dictionary when the first keyed container is made.
///
/// If a key is written more than once, its last member is the one that is found. Keys are equal when they are as strings, which they can be
/// with different bytes, if the bytes are not ASCII. Then the keys are compared as strings, in a dictionary.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension InternalDecoder {

    enum Lookup: UInt8 {

        /// No keyed container has been made.
        case undecided

        /// The members are looked through.
        case scan

        /// The members are in a table, by the bytes of their keys.
        case table

        /// The members are in a dictionary, by their keys as they are written.
        case dictionary

        /// The members are in a dictionary, by their keys after the key decoding strategy.
        case mapped

    }

    // MARK: - API

    /// Choose the way that the members of the object are found.
    @inline(never)
    func decideLookup() {
        let nodes = document.nodes
        let count = nodes[index].length
        let first = index &+ 1
        if !document.usesDefaultKeys {
            var mapping: [String: Int] = [:]
            mapping.reserveCapacity(count)
            let path = codingPath
            var position = first
            for _ in 0..<count {
                let decodedKey = JSON.Decoder.decodeKey(
                    strategy: document.strategy.keyDecodingStrategy,
                    path: path,
                    key: document.tape.string(nodes[position])
                )
                mapping[decodedKey.stringValue] = position &+ 1
                position = member(after: position)
            }
            mapped = mapping
            lookup = .mapped
        } else if count > .scannedMemberLimit {
            if makeTable() {
                lookup = .table
            } else {
                written = makeDictionary()
                lookup = .dictionary
            }
        } else {
            lookup = .scan
        }
    }

    /// Find the value of a member.
    /// - Parameter key: The key of the member, after the key decoding strategy.
    /// - Returns: The index of the node of the value, or `nil` if the object does not have the key.
    @inline(__always)
    func value(
        for key: String
    ) -> Int? {
        if lookup == .scan || lookup == .table {
            return find(key)
        }
        return keyed(key)
    }

    /// Find the value of a member by its key as it is written, whatever the key decoding strategy is.
    func value(
        forWritten key: String
    ) -> Int? {
        switch lookup {
        case .scan,
             .table:
            find(key)
        case .undecided,
             .dictionary,
             .mapped:
            writtenMembers()[key]
        }
    }

    /// The keys of the object, after the key decoding strategy. A key that is written more than once is here once.
    func keys() -> [String] {
        switch lookup {
        case .mapped:
            return mapped.map { Array($0.keys) } ?? []
        case .undecided,
             .dictionary:
            return Array(writtenMembers().keys)
        case .scan,
             .table:
            break
        }
        let nodes = document.nodes
        let count = nodes[index].length
        var keys: [String] = []
        keys.reserveCapacity(count)
        var position = index &+ 1
        for _ in 0..<count {
            let node = nodes[position]
            guard !node.isWideText else {
                // Keys that are not ASCII can be equal and not have the same bytes, and the one that is written first is the one to give.
                return Array(writtenMembers().keys)
            }
            let key = document.tape.string(node)
            if find(key) == position &+ 1 {
                keys.append(key)
            }
            position = member(after: position)
        }
        return keys
    }

    // MARK: - Private

    private typealias Node = Document.Node

    @inline(never)
    private func keyed(
        _ key: String
    ) -> Int? {
        lookup == .mapped ? mapped?[key] : writtenMembers()[key]
    }

    @inline(__always)
    private func find(
        _ key: String
    ) -> Int? {
        var key = key
        let found = key.withUTF8 { bytes in
            lookup == .scan ? scan(bytes) : probe(bytes)
        }
        if found >= 0 {
            return found
        }
        if found == .missing {
            return nil
        }
        return writtenMembers()[key]
    }

    /// Look through the members for a key, starting from the one that is expected to be asked for.
    /// - Returns: The index of the node of the value, or that there is none, or that the bytes of the keys cannot say.
    @inline(__always)
    private func scan(
        _ bytes: UnsafeBufferPointer<UInt8>
    ) -> Int {
        let nodes = document.nodes
        let object = nodes[index]
        let first = index &+ 1
        let end = object.end
        let length = bytes.count
        var position = hint
        var isWide = false
        var remaining = object.length
        while remaining > 0 {
            let key = nodes[position]
            let value = position &+ 1
            let valueNode = nodes[value]
            let next = valueNode.isContainer ? valueNode.end : value &+ 1
            if key.length == length,
               length == 0 || memcmp(key.bytes, bytes.baseAddress.unsafelyUnwrapped, length) == 0 {
                if key.isWideText {
                    return .unknown
                }
                hint = next < end ? next : first
                return last(
                    bytes,
                    after: next,
                    before: end,
                    otherwise: value
                )
            }
            if key.isWideText {
                isWide = true
            }
            position = next < end ? next : first
            remaining &-= 1
        }
        return isWide || !is_ascii(bytes) ? .unknown : .missing
    }

    /// Find the last member that has a key, which is the one that counts if the key is written more than once.
    /// - Parameters:
    ///   - bytes: The key, which is ASCII.
    ///   - position: The index of the node of the key after a member that has the key.
    ///   - end: The index of the node after the last member.
    ///   - found: The index of the node of the value of the member that has the key.
    @inline(__always)
    private func last(
        _ bytes: UnsafeBufferPointer<UInt8>,
        after position: Int,
        before end: Int,
        otherwise found: Int
    ) -> Int {
        let nodes = document.nodes
        let length = bytes.count
        var found = found
        var position = position
        while position < end {
            let key = nodes[position]
            let value = position &+ 1
            let valueNode = nodes[value]
            if key.length == length,
               length == 0 || memcmp(key.bytes, bytes.baseAddress.unsafelyUnwrapped, length) == 0 {
                found = value
            } else if key.isWideText {
                return .unknown
            }
            position = valueNode.isContainer ? valueNode.end : value &+ 1
        }
        return found
    }

    /// Find a key in the table.
    @inline(__always)
    private func probe(
        _ bytes: UnsafeBufferPointer<UInt8>
    ) -> Int {
        guard let slots else {
            return .unknown
        }
        let nodes = document.nodes
        let first = index &+ 1
        let length = bytes.count
        var slot = Int(truncatingIfNeeded: hash_bytes(bytes.baseAddress, length)) & mask
        while true {
            let entry = slots[slot]
            guard entry != 0 else {
                // Every key in the table is ASCII, but a key that is not can be equal to one of them.
                return is_ascii(bytes) ? .missing : .unknown
            }
            let position = first &+ Int(entry) &- 1
            let key = nodes[position]
            if key.length == length,
               length == 0 || memcmp(key.bytes, bytes.baseAddress.unsafelyUnwrapped, length) == 0 {
                return position &+ 1
            }
            slot = (slot &+ 1) & mask
        }
    }

    /// The index of the node of the value of each member, by its key as it is written. It is made the first time that it is needed.
    @inline(never)
    private func writtenMembers() -> [String: Int] {
        if let written {
            return written
        }
        let members = makeDictionary()
        written = members
        return members
    }

    @inline(__always)
    private func member(
        after position: Int
    ) -> Int {
        let value = position &+ 1
        let node = document.nodes[value]
        return node.isContainer ? node.end : value &+ 1
    }

    private func makeDictionary() -> [String: Int] {
        let nodes = document.nodes
        guard nodes[index].kind == Node.object else {
            return [:]
        }
        let count = nodes[index].length
        var members: [String: Int] = [:]
        members.reserveCapacity(count)
        var position = index &+ 1
        for _ in 0..<count {
            members[document.tape.string(nodes[position])] = position &+ 1
            position = member(after: position)
        }
        return members
    }

    /// Make the table of the members.
    /// - Returns: Whether there is a table, which there is not if a key is not ASCII, or if the object has more nodes than a slot can count.
    private func makeTable() -> Bool {
        let nodes = document.nodes
        let object = nodes[index]
        let first = index &+ 1
        let count = object.length
        // Where an `Int` is 32 bits, every member fits in a slot, and `UInt32.max` does not fit in an `Int`.
        #if _pointerBitWidth(_64)
            guard object.end &- first < Int(UInt32.max) else {
                return false
            }
        #endif
        var capacity = Int.minimumTableCapacity
        while capacity < count &* 2 {
            capacity &*= 2
        }
        let mask = capacity &- 1
        let slots = UnsafeMutablePointer<UInt32>.allocate(capacity: capacity)
        slots.initialize(
            repeating: 0,
            count: capacity
        )
        var position = first
        for _ in 0..<count {
            let key = nodes[position]
            guard !key.isWideText else {
                slots.deallocate()
                return false
            }
            let length = key.length
            var slot = Int(truncatingIfNeeded: hash_bytes(key.bytes, length)) & mask
            while true {
                let entry = slots[slot]
                if entry != 0 {
                    let other = nodes[first &+ Int(entry) &- 1]
                    guard other.length == length,
                          length == 0 || memcmp(other.bytes, key.bytes, length) == 0 else {
                        slot = (slot &+ 1) & mask
                        continue
                    }
                }
                // A key that is already in the table is written again, and the member that is written last is the one that counts.
                slots[slot] = UInt32(truncatingIfNeeded: position &- first &+ 1)
                break
            }
            position = member(after: position)
        }
        self.slots = slots
        self.mask = mask
        return true
    }

}

@inline(__always)
private func is_ascii(
    _ bytes: UnsafeBufferPointer<UInt8>
) -> Bool {
    var bits: UInt8 = 0
    for byte in bytes {
        bits |= byte
    }
    return bits < 0x80
}

@inline(__always)
private func hash_bytes(
    _ bytes: UnsafePointer<UInt8>?,
    _ count: Int
) -> UInt64 {
    var hash = UInt64(truncatingIfNeeded: count) &* 0x9E37_79B9_7F4A_7C15
    guard let bytes else {
        return hash
    }
    var offset = 0
    while count &- offset >= 8 {
        let word = UnsafeRawPointer(bytes + offset).loadUnaligned(as: UInt64.self)
        hash = (hash ^ word) &* 0xFF51_AFD7_ED55_8CCD
        hash ^= hash >> 32
        offset &+= 8
    }
    var tail: UInt64 = 0
    while offset < count {
        tail = (tail << 8) | UInt64(bytes[offset])
        offset &+= 1
    }
    hash = (hash ^ tail) &* 0xC4CE_B9FE_1A85_EC53
    return hash ^ (hash >> 29)
}

extension Int {

    /// The number of members that an object can have and still be looked through for a key, and not have a table.
    fileprivate static let scannedMemberLimit = 16

    fileprivate static let minimumTableCapacity = 64

    /// That an object does not have a key.
    fileprivate static let missing = -1

    /// That the bytes of the keys of an object cannot say whether it has a key, because keys that are not ASCII can be equal as strings
    /// and not have the same bytes.
    fileprivate static let unknown = -2

}
