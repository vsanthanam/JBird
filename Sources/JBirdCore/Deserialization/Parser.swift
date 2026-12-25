// JBird
// Parser.swift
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

    struct Parser: ~Copyable {

        /// Create a parser that parses a whole document from start to finish.
        init(
            _ start: UnsafePointer<UInt8>,
            _ count: Int,
            _ options: DeserializationOptions,
            _ maxDepth: Int,
            sharesRepeats: Bool? = nil
        ) {
            self.init(
                end: start + count,
                options: options,
                maxDepth: maxDepth,
                sharesRepeats: sharesRepeats ?? (count >= .sharingMinimumInputSize),
                boundaries: nil,
                boundaryCount: 0
            )
            cursor = start
            origin = start
            numberScanLimit = start
        }

        /// Create a parser that parses the segments of a document that end at the provided boundaries.
        ///
        /// See ``parseFragment(_:from:coordinator:)`` for more information.
        init(
            end: UnsafePointer<UInt8>,
            options: DeserializationOptions,
            maxDepth: Int,
            sharesRepeats: Bool,
            boundaries: UnsafePointer<UnsafePointer<UInt8>>?,
            boundaryCount: Int
        ) {
            self.end = end
            cursor = end
            origin = end
            numberScanLimit = end
            fragmentStart = end
            stop = .never
            self.boundaries = boundaries
            self.boundaryCount = boundaryCount
            self.sharesRepeats = sharesRepeats
            self.maxDepth = maxDepth
            allowByteOrderMark = options.contains(.allowByteOrderMark)
            requireMinified = options.contains(.requireMinified)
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
            keyCapacity = .initialSlotCapacity / 2
            keyInfos = .allocate(capacity: keyCapacity)
            siteGuesses = .allocate(capacity: keyCapacity + 1)
            siteGuesses.initialize(
                repeating: -1,
                count: keyCapacity + 1
            )
        }

        consuming func parse() throws -> JSON {
            parseByteOrderMark()
            skipWhitespace()
            _ = try parseTree()
            skipWhitespace()
            guard cursor == end else {
                throw DeserializationError.invalidJSON
            }
            valueCount = 0
            return values.move()
        }

        /// Parse the segment of the document that starts at a boundary, without knowing what encloses it.
        ///
        /// A boundary is a position right after a comma, where the sequential parser would be about to parse an array element or an object member.
        /// The fragment records what it finds there as a list of events: complete elements, complete members, the brackets that close
        /// containers it did not open, and the containers that are still open when it reaches the next boundary.
        /// Parsing stops at the first boundary that it reaches in that same state.
        ///
        /// A fragment is only meaningful if the fragment before it ended exactly where this one started.
        ///
        /// If a coordinator is provided, the parser asks it for the segment that starts at each boundary it reaches, and keeps going for as long as it gets them.
        mutating func parseFragment(
            _ index: Int,
            from start: UnsafePointer<UInt8>,
            coordinator: (any SegmentCoordinator)? = nil
        ) -> Fragment {
            self.coordinator = coordinator
            origin = start
            numberScanLimit = start
            fragmentStart = start
            sharedByteCount = 0
            sharedObjectCandidates = 0
            cursor = start
            if let boundaries,
               index < boundaryCount {
                stop = boundaries[index]
            } else {
                stop = .never
            }
            nextBoundary = index + 1
            frameHighWater = 0
            let fragment = Fragment()
            do {
                if index == 0 {
                    parseByteOrderMark()
                }
                try parseFragmentItems(fragment)
                var depth = frameHighWater
                for index in 0..<frameCount {
                    depth = max(depth, Int(frames[index].outer))
                }
                fragment.depth = depth
                fragment.values = values
                fragment.valueCount = valueCount
                valueCapacity = .initialValueCapacity
                values = .allocate(capacity: valueCapacity)
            } catch {
                values.deinitialize(count: valueCount)
                fragment.events.removeAll()
                fragment.keys.removeAll()
                fragment.failed = true
            }
            self.coordinator = nil
            valueCount = 0
            keyIDCount = 0
            frameCount = 0
            fragment.next = nextBoundary
            return fragment
        }

        private mutating func parseFragmentItems(
            _ fragment: Fragment
        ) throws {
            var runIsMembers = false
            var runCount = 0
            while true {
                skipWhitespace()
                guard try parseTree() else {
                    fragment.appendRun(runIsMembers, runCount)
                    appendOpenFrames(to: fragment, hasKey: false)
                    return
                }
                skipWhitespace()
                if cursor < end,
                   cursor.pointee == .colon {
                    valueCount &-= 1
                    guard case let .string(key) = (values + valueCount).move() else {
                        throw DeserializationError.invalidCharacter
                    }
                    cursor += 1
                    skipWhitespace()
                    if !runIsMembers {
                        fragment.appendRun(false, runCount)
                        runIsMembers = true
                        runCount = 0
                    }
                    fragment.keys.append(key)
                    guard try parseTree() else {
                        fragment.appendRun(true, runCount)
                        appendOpenFrames(to: fragment, hasKey: true)
                        return
                    }
                    runCount += 1
                    skipWhitespace()
                } else {
                    if runIsMembers {
                        fragment.appendRun(true, runCount)
                        runIsMembers = false
                        runCount = 0
                    }
                    runCount += 1
                }
                separators: while true {
                    guard cursor < end else {
                        fragment.appendRun(runIsMembers, runCount)
                        fragment.reachedEndOfInput = true
                        return
                    }
                    let separator = cursor.pointee
                    cursor += 1
                    switch separator {
                    case .comma:
                        if cursor >= stop,
                           isAtBoundary() {
                            fragment.appendRun(runIsMembers, runCount)
                            return
                        }
                        break separators
                    case .rightBracket,
                         .rightBrace:
                        fragment.appendRun(runIsMembers, runCount)
                        runCount = 0
                        fragment.events.append(
                            .init(
                                kind: .close,
                                isObject: separator == .rightBrace,
                                hasKey: false,
                                count: 0
                            )
                        )
                        skipWhitespace()
                    default:
                        throw DeserializationError.invalidCharacter
                    }
                }
            }
        }

        /// Record the containers that are still open, from the outermost to the innermost, along with the children they have so far.
        private mutating func appendOpenFrames(
            to fragment: Fragment,
            hasKey: Bool
        ) {
            var hasKey = hasKey
            for index in 0..<frameCount {
                let frame = frames[index]
                let isObject = frame.keyStart >= 0
                let isInnermost = index + 1 == frameCount
                let count = (isInnermost ? valueCount : frames[index + 1].valueStart) - frame.valueStart
                fragment.events.append(
                    .init(
                        kind: .open,
                        isObject: isObject,
                        hasKey: hasKey,
                        count: 0
                    )
                )
                if isObject {
                    let keyCount = isInnermost ? count : count + 1
                    for offset in 0..<keyCount {
                        fragment.keys.append(keys[Int(keyIDs[frame.keyStart + offset])])
                    }
                }
                fragment.appendRun(isObject, count)
                hasKey = isObject
            }
        }

        /// Parse the value at the cursor, and every value nested inside of it.
        ///
        /// - Returns: `true` if the whole value was parsed, or `false` if the parser reached a segment boundary before the value was complete.
        @inline(__always)
        private mutating func parseTree() throws -> Bool {
            document: while true {
                guard cursor < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                if maxDepth > 0,
                   frameCount >= maxDepth {
                    throw DeserializationError.depthLimitExceeded
                }

                let byte = cursor.pointee
                switch byte {
                case .quote:
                    cursor += 1
                    try push(.string(parseString()))
                case .leftBrace:
                    let opening = cursor
                    cursor += 1
                    skipWhitespace()
                    if cursor < end,
                       cursor.pointee == .rightBrace {
                        cursor += 1
                        push(.object([:]))
                    } else {
                        var start: UnsafePointer<UInt8>?
                        var hash: UInt32 = 0
                        if sharesRepeats,
                           end - cursor >= .sharedObjectHashedSize {
                            if sharedObjectPause == 0 {
                                hash = shared_object_hash(cursor)
                                if shareObject(
                                    at: opening,
                                    hash
                                ) {
                                    break
                                }
                                start = opening
                            } else {
                                sharedObjectPause &-= 1
                            }
                        }
                        let site = site()
                        push(
                            frame: .init(
                                valueStart: valueCount,
                                keyStart: keyIDCount,
                                site: site,
                                guess: siteGuesses[Int(site)],
                                outer: Int32(truncatingIfNeeded: frameHighWater),
                                hash: hash,
                                start: start
                            )
                        )
                        try parseKey()
                        continue document
                    }
                case .leftBracket:
                    cursor += 1
                    skipWhitespace()
                    if cursor < end,
                       cursor.pointee == .rightBracket {
                        cursor += 1
                        push(.array([]))
                    } else {
                        push(
                            frame: .init(
                                valueStart: valueCount,
                                keyStart: -1,
                                site: site(),
                                guess: -1,
                                outer: Int32(truncatingIfNeeded: frameHighWater),
                                hash: 0,
                                start: nil
                            )
                        )
                        continue document
                    }
                case .lowercaseT:
                    guard end - cursor >= 4,
                          loadWord(at: cursor) == .literalTrue else {
                        throw DeserializationError.invalidLiteral
                    }
                    cursor += 4
                    push(.bool(true))
                case .lowercaseF:
                    guard end - cursor >= 5,
                          loadWord(at: cursor + 1) == .literalFalseSuffix else {
                        throw DeserializationError.invalidLiteral
                    }
                    cursor += 5
                    push(.bool(false))
                case .lowercaseN:
                    guard end - cursor >= 4,
                          loadWord(at: cursor) == .literalNull else {
                        throw DeserializationError.invalidLiteral
                    }
                    cursor += 4
                    pushNull()
                case .minus,
                     UInt8.digitZero...UInt8.digitNine:
                    try parseNumber()
                    // A number in an array is usually followed by another one, which is parsed right away, without going back through everything else that a value can be.
                    if frameCount > 0,
                       frames[frameCount &- 1].keyStart < 0 {
                        var streak = 0
                        var patience = Int.numberRunPatience
                        while end - cursor >= 3,
                              cursor.pointee == .comma {
                            if streak >= patience {
                                // This array is a long list of numbers, which is parsed many numbers at a time for as long as it stays that simple.
                                streak = 0
                                let parsed = try parseNumberRun()
                                if parsed < 0 {
                                    // The list is long enough for the rest of it to be worth making in one piece, which closes the array if it works.
                                    if try parseNumberArray() {
                                        break
                                    }
                                    streak = patience
                                    continue
                                }
                                patience = parsed >= .numberRunPatience ? .numberRunPatience : min(patience &* 2, .numberRunPatienceLimit)
                                continue
                            }
                            var next = cursor + 1
                            if next.pointee == .space,
                               !requireMinified {
                                next += 1
                            }
                            guard next < stop,
                                  next.pointee == .minus || next.pointee &- .digitZero <= 9 else {
                                break
                            }
                            cursor = next
                            try parseNumber()
                            streak &+= 1
                        }
                    }
                default:
                    throw DeserializationError.invalidCharacter
                }

                while frameCount > 0 {
                    skipWhitespace()
                    guard cursor < end else {
                        throw DeserializationError.unexpectedEndOfInput
                    }
                    let separator = cursor.pointee
                    cursor += 1
                    if frames[frameCount - 1].keyStart < 0 {
                        if separator == .comma {
                            if cursor >= stop,
                               isAtBoundary() {
                                return false
                            }
                            skipWhitespace()
                            continue document
                        }
                        guard separator == .rightBracket else {
                            throw DeserializationError.expectedCommaOrBracket
                        }
                        closeArray()
                    } else {
                        if separator == .comma {
                            if cursor >= stop,
                               isAtBoundary() {
                                return false
                            }
                            try parseKey()
                            continue document
                        }
                        guard separator == .rightBrace else {
                            throw DeserializationError.expectedCommaOrBrace
                        }
                        try closeObject()
                    }
                }
                return true
            }
        }

        /// Whether or not the cursor is at a segment boundary, having just passed a comma.
        ///
        /// Boundaries that the cursor has already gone past are skipped. Those were not positions between two values, so the segments that start at them are not usable.
        ///
        /// If the parser has a coordinator, it asks for the segment that starts at the boundary, and keeps going if it gets it.
        @inline(never)
        private mutating func isAtBoundary() -> Bool {
            guard let boundaries else {
                stop = .never
                return false
            }
            while cursor > stop {
                guard nextBoundary < boundaryCount else {
                    stop = .never
                    return false
                }
                stop = boundaries[nextBoundary]
                nextBoundary += 1
            }
            guard cursor == stop else {
                return false
            }
            guard let coordinator,
                  coordinator.claim(
                      segment: nextBoundary,
                      unsharedByteCount: cursor - fragmentStart - sharedByteCount,
                      objectCount: sharedObjectCandidates
                  ) else {
                return true
            }
            if nextBoundary < boundaryCount {
                stop = boundaries[nextBoundary]
                nextBoundary += 1
            } else {
                stop = .never
            }
            return false
        }

        private struct Frame {
            var valueStart: Int
            var keyStart: Int
            var site: Int32
            var guess: Int32

            /// The deepest that containers had been nested in the enclosing container when this one opened.
            var outer: Int32

            /// The hash of where the container starts in the input, if it is an object that can be shared when it closes.
            var hash: UInt32

            /// Where the container starts in the input, if it is an object that can be shared when it closes.
            var start: UnsafePointer<UInt8>?
        }

        fileprivate struct KeySlot {
            var bytes: UnsafePointer<UInt8>?
            var count: Int
            var hash: UInt32
            var id: UInt32
        }

        /// The bytes of a key as it is written in the document, including its quotes, for comparing against the input without scanning it.
        private struct KeyInfo {
            var head: UInt64
            var headMask: UInt64
            var tail: UInt64
            var total: Int
            var bytes: UnsafePointer<UInt8>
        }

        /// A string that was parsed before, and where its bytes are in the input.
        fileprivate struct SharedString {
            var bytes: UnsafePointer<UInt8>?
            var count: Int
            var string: String
        }

        /// An object that was parsed before, and where it is in the input.
        fileprivate struct SharedObject {
            var source: UnsafePointer<UInt8>?
            var length: Int32
            var tag: UInt16

            /// How deep the containers inside of the object are nested, counting the object itself.
            var height: UInt16
            var value: JSON
        }

        /// An ordered list of unique keys, and a dictionary that maps each of them to its position in the list.
        private struct Shape {
            var ids: UnsafeMutablePointer<UInt32>
            var count: Int
            var template: [String: Int]
        }

        private let end: UnsafePointer<UInt8>
        private var cursor: UnsafePointer<UInt8>

        /// The first byte that the parser was given, which is as far back as it can read.
        private var origin: UnsafePointer<UInt8>

        /// The position that the input has already been searched up to for the end of an array of numbers, which is not searched again.
        private var numberScanLimit: UnsafePointer<UInt8>

        /// A different bit for each of the eight positions of half a chunk of 16 bytes, which is used to turn the bytes that match into bits.
        ///
        /// This is kept with the parser, and not written where it is used, because the compiler makes more work of it when it can see the bits.
        private let matchWeights = SIMD16<UInt8>(1, 2, 4, 8, 16, 32, 64, 128, 1, 2, 4, 8, 16, 32, 64, 128)
        private var stop: UnsafePointer<UInt8>
        private let boundaries: UnsafePointer<UnsafePointer<UInt8>>?
        private let boundaryCount: Int
        private var nextBoundary = 0
        private var coordinator: (any SegmentCoordinator)?
        private var fragmentStart: UnsafePointer<UInt8>
        private var sharedByteCount = 0
        private let sharesRepeats: Bool
        private let maxDepth: Int
        private let allowByteOrderMark: Bool
        private let requireMinified: Bool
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
        private var frameHighWater = 0
        private var scratch: UnsafeMutablePointer<UInt8>?
        private var scratchCapacity = 0

        private var keys = ContiguousArray<String>()
        private var keyInfos: UnsafeMutablePointer<KeyInfo>
        private var siteGuesses: UnsafeMutablePointer<Int32>
        private var keyCapacity: Int
        private var slots: UnsafeMutablePointer<KeySlot>
        private var slotCapacity: Int
        private var ownedKeyBytes = ContiguousArray<UnsafeMutablePointer<UInt8>>()
        private var stamps: UnsafeMutablePointer<Int>?
        private var stampCapacity = 0
        private var stamp = 0
        private var shapes: UnsafeMutablePointer<Shape>?
        private var shapeTable: UnsafeMutablePointer<Int32>?
        private var shapeCount = 0
        private var sharedStrings: UnsafeMutablePointer<SharedString>?
        private var sharedStringPause = 0
        private var sharedStringLookups = 0
        private var sharedStringHits = 0
        private var sharedObjects: UnsafeMutablePointer<SharedObject>?
        private var sharedObjectPause = 0
        private var sharedObjectLookups = 0
        private var sharedObjectHits = 0
        private var sharedObjectCandidates = 0

        @inline(__always)
        private mutating func parseByteOrderMark() {
            if allowByteOrderMark,
               end - cursor >= 3,
               cursor[0] == UInt8.byteOrderMark.0,
               cursor[1] == UInt8.byteOrderMark.1,
               cursor[2] == UInt8.byteOrderMark.2 {
                cursor += 3
            }
        }

        /// The site of the container that is about to be opened, which is where its shape is predicted from.
        ///
        /// A container that is the value of an object member has a site for the member's key.
        /// A container that is an array element shares the site of the array, and a container that is not nested has the first site.
        @inline(__always)
        private mutating func site() -> Int32 {
            guard frameCount > 0 else {
                return 0
            }
            let parent = frames[frameCount &- 1]
            if parent.keyStart >= 0 {
                return Int32(truncatingIfNeeded: keyIDs[keyIDCount &- 1]) &+ 1
            }
            return parent.site
        }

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

        @inline(__always)
        private mutating func pushNull() {
            if frameCount > 0,
               frames[frameCount - 1].keyStart < 0,
               omitNullValues {
                return
            }
            push(.null)
        }

        @inline(never)
        private mutating func growValues() {
            // The values are moved every time, so the buffer grows quickly while it is small enough for that to not waste much.
            let capacity = valueCapacity * (valueCapacity < .quicklyGrownValueCapacity ? 4 : 2)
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
            frameHighWater = frameCount
        }

        /// Close the innermost open container.
        ///
        /// - Returns: The deepest that containers were nested inside of the container.
        @inline(__always)
        private mutating func popFrame(
            _ frame: Frame
        ) -> Int {
            frameCount &-= 1
            let reached = frameHighWater
            if Int(frame.outer) > reached {
                frameHighWater = Int(frame.outer)
            }
            return reached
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
        private mutating func reserveScratch(
            withCapacity capacity: Int
        ) -> UnsafeMutablePointer<UInt8> {
            if let scratch,
               capacity <= scratchCapacity {
                return scratch
            }
            return growScratch(withCapacity: capacity)
        }

        @inline(never)
        private mutating func growScratch(
            withCapacity capacity: Int
        ) -> UnsafeMutablePointer<UInt8> {
            let newCapacity = max(
                capacity,
                scratchCapacity * 2,
                .minimumScratchCapacity
            )
            let grown = UnsafeMutablePointer<UInt8>.allocate(capacity: newCapacity)
            if let scratch {
                grown.moveInitialize(
                    from: scratch,
                    count: scratchCapacity
                )
                scratch.deallocate()
            }
            scratch = grown
            scratchCapacity = newCapacity
            return grown
        }

        @inline(__always)
        private mutating func skipWhitespace() {
            if requireMinified {
                return
            }
            guard cursor < end,
                  is_whitespace(cursor.pointee) else {
                return
            }
            cursor += 1
            guard cursor < end,
                  is_whitespace(cursor.pointee) else {
                return
            }
            cursor = skipLongWhitespace(cursor + 1)
        }

        @inline(never)
        private mutating func skipLongWhitespace(
            _ from: UnsafePointer<UInt8>
        ) -> UnsafePointer<UInt8> {
            var position = from
            let zero = SIMD16<UInt8>(repeating: 0)
            let full = SIMD16<UInt8>(repeating: 0xFF)
            let space = SIMD16<UInt8>(repeating: .space)
            let newline = SIMD16<UInt8>(repeating: .newline)
            let carriageReturn = SIMD16<UInt8>(repeating: .carriageReturn)
            let tab = SIMD16<UInt8>(repeating: .tab)
            var chunks = 0
            while end - position >= 16 {
                if chunks == 2 {
                    // This is deep indentation, which is nothing but spaces, and is skipped several chunks at a time.
                    let everything = SIMD2<UInt64>(repeating: .max)
                    while end - position >= 64 {
                        let source = UnsafeRawPointer(position)
                        let first = source.loadUnaligned(as: SIMD16<UInt8>.self) .== space
                        let second = source.loadUnaligned(fromByteOffset: 16, as: SIMD16<UInt8>.self) .== space
                        let third = source.loadUnaligned(fromByteOffset: 32, as: SIMD16<UInt8>.self) .== space
                        let fourth = source.loadUnaligned(fromByteOffset: 48, as: SIMD16<UInt8>.self) .== space
                        let spaces = zero.replacing(
                            with: full,
                            where: (first .& second) .& (third .& fourth)
                        )
                        guard unsafeBitCast(spaces, to: SIMD2<UInt64>.self) == everything else {
                            break
                        }
                        position += 64
                    }
                }
                chunks &+= 1
                let chunk = UnsafeRawPointer(position).loadUnaligned(as: SIMD16<UInt8>.self)
                let whitespace = (chunk .== space) .| (chunk .== newline) .| (chunk .== carriageReturn) .| (chunk .== tab)
                let lanes = unsafeBitCast(
                    full.replacing(
                        with: zero,
                        where: whitespace
                    ),
                    to: SIMD2<UInt64>.self
                )
                let low = UInt64(littleEndian: lanes[0])
                if low != 0 {
                    return position + (low.trailingZeroBitCount >> 3)
                }
                let high = UInt64(littleEndian: lanes[1])
                if high != 0 {
                    return position + 8 + (high.trailingZeroBitCount >> 3)
                }
                position += 16
            }
            while position < end,
                  is_whitespace(position.pointee) {
                position += 1
            }
            return position
        }

        @inline(__always)
        private mutating func loadWord(
            at position: UnsafePointer<UInt8>
        ) -> UInt32 {
            UInt32(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt32.self))
        }

        @inline(__always)
        private mutating func scanPlain(
            from: UnsafePointer<UInt8>,
            seen: inout UInt64
        ) -> UnsafePointer<UInt8> {
            var position = from
            if end - position >= 8 {
                let word = load_word(position)
                let stops = stops(in: word)
                if stops != 0 {
                    let offset = stops.trailingZeroBitCount >> 3
                    seen |= word & ((1 << UInt64(offset &* 8)) &- 1)
                    return position + offset
                }
                seen |= word
                position += 8
                return scanLongPlain(
                    position,
                    &seen
                )
            }
            while position < end {
                let byte = position.pointee
                if byte == .quote || byte == .backslash || byte < .space {
                    return position
                }
                seen |= UInt64(byte)
                position += 1
            }
            return position
        }

        @inline(never)
        private mutating func scanLongPlain(
            _ from: UnsafePointer<UInt8>,
            _ seen: inout UInt64
        ) -> UnsafePointer<UInt8> {
            var position = from
            var seenChunks = SIMD16<UInt8>(repeating: 0)
            let quote = SIMD16<UInt8>(repeating: .quote)
            let backslash = SIMD16<UInt8>(repeating: .backslash)
            let space = SIMD16<UInt8>(repeating: .space)
            while end - position >= 16 {
                let chunk = UnsafeRawPointer(position).loadUnaligned(as: SIMD16<UInt8>.self)
                let stops = (chunk .== quote) .| (chunk .== backslash) .| (chunk .< space)
                if any(stops) {
                    break
                }
                seenChunks |= chunk
                position += 16
            }
            let seenLanes = unsafeBitCast(
                seenChunks,
                to: SIMD2<UInt64>.self
            )
            seen |= seenLanes[0] | seenLanes[1]
            while end - position >= 8 {
                let word = load_word(position)
                let stops = stops(in: word)
                if stops != 0 {
                    let offset = stops.trailingZeroBitCount >> 3
                    seen |= word & ((1 << UInt64(offset &* 8)) &- 1)
                    return position + offset
                }
                seen |= word
                position += 8
            }
            while position < end {
                let byte = position.pointee
                if byte == .quote || byte == .backslash || byte < .space {
                    return position
                }
                seen |= UInt64(byte)
                position += 1
            }
            return position
        }

        @inline(__always)
        private mutating func makeString(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            _ seen: UInt64
        ) throws -> String {
            guard count > 0 else {
                return ""
            }
            if #available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *) {
                if seen & .highBits == 0 {
                    return unsafe String(
                        copying: UTF8Span(
                            unchecked: Span(
                                _unsafeStart: bytes,
                                count: count
                            ),
                            isKnownASCII: true
                        )
                    )
                }
                if validateUTF8 {
                    return try makeValidatedString(
                        bytes,
                        count
                    )
                }
            }
            return try makeRepairedString(
                bytes,
                count,
                seen
            )
        }

        @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
        @inline(never)
        private mutating func makeValidatedString(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int
        ) throws -> String {
            do {
                return try unsafe String(
                    copying: UTF8Span(
                        validating: Span(
                            _unsafeStart: bytes,
                            count: count
                        )
                    )
                )
            } catch {
                throw DeserializationError.invalidUnicode
            }
        }

        @inline(never)
        private mutating func makeRepairedString(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            _ seen: UInt64
        ) throws -> String {
            let string = String(unsafeUninitializedCapacity: count) { buffer in
                UnsafeMutableRawPointer(buffer.baseAddress.unsafelyUnwrapped).copyMemory(
                    from: bytes,
                    byteCount: count
                )
                return count
            }
            if seen & .highBits != 0,
               validateUTF8 {
                try validate(
                    string,
                    bytes,
                    count
                )
            }
            return string
        }

        private mutating func validate(
            _ string: String,
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int
        ) throws {
            let utf8 = string.utf8
            let matches = utf8.count == count && utf8.withContiguousStorageIfAvailable { buffer in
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
            guard matches else {
                throw DeserializationError.invalidUnicode
            }
        }

        @inline(__always)
        private mutating func parseString() throws -> String {
            let content = cursor
            var seen: UInt64 = 0
            let stop = scanPlain(
                from: content,
                seen: &seen
            )
            guard stop < end else {
                throw DeserializationError.unexpectedEndOfInput
            }
            if stop.pointee == .quote {
                cursor = stop + 1
                let count = stop - content
                if count >= .sharedStringMinimum,
                   sharesRepeats {
                    if sharedStringPause == 0 {
                        return try sharedString(
                            content,
                            count,
                            seen
                        )
                    }
                    sharedStringPause &-= 1
                }
                return try makeString(
                    content,
                    count,
                    seen
                )
            }
            let count = try decodeEscapes(
                from: content,
                firstStop: stop,
                seen: &seen
            )
            return try makeString(
                scratch.unsafelyUnwrapped,
                count,
                seen
            )
        }

        /// Create a string that is too long to be stored inline, sharing the storage of an equal string that was parsed before when there is one.
        ///
        /// Documents repeat a lot of their strings, and a string that shares its storage does not have to be allocated, copied, or freed.
        /// The strings are looked up by a few of their bytes, and compared against where they were first seen in the input.
        /// If the document turns out not to repeat its strings, the lookups stop for a while.
        @inline(never)
        private mutating func sharedString(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            _ seen: UInt64
        ) throws -> String {
            let table: UnsafeMutablePointer<SharedString>
            if let sharedStrings {
                table = sharedStrings
            } else {
                table = allocate_zeroed(.sharedStringSets * 2)
                sharedStrings = table
            }
            let third = count / 3
            let head = load_word(bytes) ^ (load_word(bytes + third) &* .hashMultiplier)
            let tail = load_word(bytes + (count &- 8)) ^ (load_word(bytes + (count &- 8 &- third)) &* .hashFinalizer)
            var hash = (head ^ UInt64(truncatingIfNeeded: count)) &* .hashSeed
            hash = (hash ^ tail ^ (hash >> 29)) &* .hashMultiplier
            let set = table + (Int(truncatingIfNeeded: hash >> 40) & (.sharedStringSets &- 1)) &* 2

            sharedStringLookups &+= 1
            if sharedStringLookups == .sharedStringWindow {
                if sharedStringHits < .sharedStringWindow / 16 {
                    sharedStringPause = .sharedStringWindow * 4
                }
                sharedStringLookups = 0
                sharedStringHits = 0
            }

            for way in 0..<2 {
                let slot = set + way
                guard let existing = slot.pointee.bytes else {
                    break
                }
                if slot.pointee.count == count,
                   memcmp(existing, bytes, count) == 0 {
                    sharedStringHits &+= 1
                    return slot.pointee.string
                }
            }
            let string = try makeString(
                bytes,
                count,
                seen
            )
            // The newest string goes first, and the older of the two that are there is forgotten.
            if set[1].bytes != nil {
                (set + 1).deinitialize(count: 1)
            }
            if set[0].bytes != nil {
                (set + 1).moveInitialize(
                    from: set,
                    count: 1
                )
            }
            set.initialize(
                to: SharedString(
                    bytes: bytes,
                    count: count,
                    string: string
                )
            )
            return string
        }

        @inline(__always)
        private mutating func parseKey() throws {
            skipWhitespace()
            guard cursor < end, cursor.pointee == .quote else {
                throw DeserializationError.missingObjectKey
            }
            if !parsePredictedKey() {
                try parseUnpredictedKey()
            }
            skipWhitespace()
            guard cursor < end,
                  cursor.pointee == .colon else {
                throw DeserializationError.expectedColon
            }
            cursor += 1
            skipWhitespace()
        }

        /// Compare the key at the cursor against the key that the predicted shape has at this position, without scanning or hashing it.
        ///
        /// The comparison covers both quotes, so a match is a complete key that is byte-for-byte the same as one that was parsed before.
        @inline(__always)
        private mutating func parsePredictedKey() -> Bool {
            let frame = frames + (frameCount &- 1)
            let guess = frame.pointee.guess
            guard guess >= 0 else {
                return false
            }
            let shape = shapes.unsafelyUnwrapped + Int(guess)
            let position = keyIDCount &- frame.pointee.keyStart
            let remaining = end - cursor
            if position < shape.pointee.count,
               remaining >= 8 {
                let id = shape.pointee.ids[position]
                let info = keyInfos + Int(id)
                let total = info.pointee.total
                if (load_word(cursor) ^ info.pointee.head) & info.pointee.headMask == 0,
                   remaining >= total,
                   total <= 8 || matchesLongKey(info, total) {
                    cursor += total
                    push(keyID: id)
                    return true
                }
            }
            frame.pointee.guess = -1
            return false
        }

        @inline(__always)
        private mutating func matchesLongKey(
            _ info: UnsafeMutablePointer<KeyInfo>,
            _ total: Int
        ) -> Bool {
            guard load_word(cursor + (total &- 8)) == info.pointee.tail else {
                return false
            }
            return total <= 16 || memcmp(cursor + 8, info.pointee.bytes + 7, total &- 16) == 0
        }

        @inline(__always)
        private mutating func parseUnpredictedKey() throws {
            let content = cursor + 1
            var seen: UInt64 = 0
            let stop = scanPlain(
                from: content,
                seen: &seen
            )
            guard stop < end else {
                throw DeserializationError.unexpectedEndOfInput
            }
            if stop.pointee == .quote {
                cursor = stop + 1
                try push(
                    keyID: intern(
                        content,
                        stop - content,
                        seen,
                        owned: false
                    )
                )
            } else {
                let count = try decodeEscapes(
                    from: content,
                    firstStop: stop,
                    seen: &seen
                )
                try push(
                    keyID: intern(
                        scratch.unsafelyUnwrapped,
                        count,
                        seen,
                        owned: true
                    )
                )
            }
        }

        @inline(never)
        private mutating func decodeEscapes(
            from content: UnsafePointer<UInt8>,
            firstStop: UnsafePointer<UInt8>,
            seen: inout UInt64
        ) throws -> Int {
            var written = 0
            var run = content
            var position = firstStop
            while true {
                let length = position - run
                let buffer = reserveScratch(withCapacity: written + length + 4)
                (buffer + written).update(
                    from: run,
                    count: length
                )
                written += length

                guard position < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                let byte = position.pointee
                if byte == .quote {
                    cursor = position + 1
                    return written
                }
                guard byte == .backslash else {
                    throw DeserializationError.invalidString
                }
                position += 1
                guard position < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                let escape = position.pointee
                position += 1
                switch escape {
                case .quote, .backslash, .slash:
                    buffer[written] = escape
                    written += 1
                case .lowercaseB:
                    buffer[written] = .backspace
                    written += 1
                case .lowercaseF:
                    buffer[written] = .formFeed
                    written += 1
                case .lowercaseN:
                    buffer[written] = .newline
                    written += 1
                case .lowercaseR:
                    buffer[written] = .carriageReturn
                    written += 1
                case .lowercaseT:
                    buffer[written] = .tab
                    written += 1
                case .lowercaseU:
                    let first = try parseHex(at: &position)
                    var scalar = first
                    if first >= .highSurrogateStart,
                       first <= .highSurrogateEnd {
                        guard end - position >= 2,
                              position[0] == .backslash,
                              position[1] == .lowercaseU else {
                            throw DeserializationError.invalidUnicode
                        }
                        position += 2
                        let second = try parseHex(at: &position)
                        guard second >= .lowSurrogateStart,
                              second <= .lowSurrogateEnd else {
                            throw DeserializationError.invalidUnicode
                        }
                        scalar = 0x10000 + (((first & 0x3FF) << 10) | (second & 0x3FF))
                    } else if first >= .lowSurrogateStart, first <= .lowSurrogateEnd {
                        throw DeserializationError.invalidUnicode
                    }
                    written += encode_scalar(scalar, into: buffer + written)
                default:
                    throw DeserializationError.invalidEscape
                }
                run = position
                position = scanLongPlain(position, &seen)
            }
        }

        @inline(__always)
        private mutating func parseHex(
            at position: inout UnsafePointer<UInt8>
        ) throws -> UInt32 {
            var value: UInt32 = 0
            for _ in 0..<4 {
                guard position < end else {
                    throw DeserializationError.unexpectedEndOfInput
                }
                let byte = position.pointee
                position += 1
                let digit: UInt32
                switch byte {
                case UInt8.digitZero...UInt8.digitNine:
                    digit = UInt32(byte &- .digitZero)
                case UInt8.lowercaseA...UInt8.lowercaseF:
                    digit = UInt32(byte &- .lowercaseA) + 10
                case UInt8.uppercaseA...UInt8.uppercaseF:
                    digit = UInt32(byte &- .uppercaseA) + 10
                default:
                    throw DeserializationError.invalidUnicode
                }
                value = (value << 4) | digit
            }
            return value
        }

        @inline(__always)
        private mutating func intern(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            _ seen: UInt64,
            owned: Bool
        ) throws -> UInt32 {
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
                if slot.hash == hash, slot.count == count,
                   memcmp(existing, bytes, count) == 0 {
                    return slot.id
                }
                index = (index &+ 1) & mask
            }
            return try insertKey(
                bytes,
                count,
                seen,
                hash,
                owned: owned
            )
        }

        @inline(never)
        private mutating func insertKey(
            _ bytes: UnsafePointer<UInt8>,
            _ count: Int,
            _ seen: UInt64,
            _ hash: UInt32,
            owned: Bool
        ) throws -> UInt32 {
            let string = try makeString(
                bytes,
                count,
                seen
            )
            var stored = bytes
            var info = KeyInfo(
                head: 0,
                headMask: .max,
                tail: 0,
                total: 0,
                bytes: bytes
            )
            if owned {
                let copy = UnsafeMutablePointer<UInt8>.allocate(capacity: max(count, 1))
                copy.update(
                    from: bytes,
                    count: count
                )
                ownedKeyBytes.append(copy)
                stored = UnsafePointer(copy)
                info.bytes = stored
            } else {
                let quoted = bytes - 1
                let total = count + 2
                if total >= 8 {
                    info.head = load_word(quoted)
                    info.tail = load_word(quoted + (total &- 8))
                } else {
                    for offset in 0..<total {
                        info.head |= UInt64(quoted[offset]) << UInt64(offset * 8)
                    }
                    info.headMask = (1 << UInt64(total * 8)) - 1
                }
                info.total = total
            }
            if (keys.count + 1) * 2 > slotCapacity {
                growSlots()
            }
            if keys.count == keyCapacity {
                growKeys()
            }
            let id = UInt32(keys.count)
            keys.append(string)
            keyInfos[Int(id)] = info
            let mask = slotCapacity &- 1
            var index = Int(truncatingIfNeeded: hash) & mask
            while slots[index].bytes != nil {
                index = (index &+ 1) & mask
            }
            slots[index] = KeySlot(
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

        private mutating func growKeys() {
            let capacity = keyCapacity * 2
            let grownInfos = UnsafeMutablePointer<KeyInfo>.allocate(capacity: capacity)
            grownInfos.moveInitialize(
                from: keyInfos,
                count: keyCapacity
            )
            keyInfos.deallocate()
            keyInfos = grownInfos
            let grownGuesses = UnsafeMutablePointer<Int32>.allocate(capacity: capacity + 1)
            grownGuesses.moveInitialize(
                from: siteGuesses,
                count: keyCapacity + 1
            )
            (grownGuesses + keyCapacity + 1).initialize(
                repeating: -1,
                count: capacity - keyCapacity
            )
            siteGuesses.deallocate()
            siteGuesses = grownGuesses
            keyCapacity = capacity
        }

        @inline(__always)
        private mutating func closeArray() {
            let frame = frames[frameCount &- 1]
            _ = popFrame(frame)
            let first = frame.valueStart
            let count = valueCount - first
            let source = values + first
            var array: [JSON]
            if count == 2 {
                // Short arrays, like coordinates, are common enough to be made directly, which is faster than appending to them.
                array = [source.move(), (source + 1).move()]
            } else if count == 1 {
                array = [source.move()]
            } else if count == 3 {
                array = [source.move(), (source + 1).move(), (source + 2).move()]
            } else if count == 4 {
                array = [source.move(), (source + 1).move(), (source + 2).move(), (source + 3).move()]
            } else if count <= .appendedArrayLimit {
                array = []
                array.reserveCapacity(count)
                for index in 0..<count {
                    array.append((source + index).move())
                }
            } else {
                array = [JSON](unsafeUninitializedCapacity: count) { buffer, initialized in
                    buffer.baseAddress.unsafelyUnwrapped.moveInitialize(from: source, count: count)
                    initialized = count
                }
            }
            valueCount = first
            push(.array(array))
        }

        @inline(__always)
        private mutating func closeObject() throws {
            let frame = frames[frameCount &- 1]
            let count = valueCount &- frame.valueStart
            if frame.guess >= 0 {
                let shape = shapes.unsafelyUnwrapped + Int(frame.guess)
                if shape.pointee.count == count {
                    let source = values + frame.valueStart
                    let reached = popFrame(frame)
                    valueCount = frame.valueStart
                    keyIDCount = frame.keyStart
                    push(.object(shape.pointee.template.mapValues { index in (source + index).move() }))
                    if let start = frame.start {
                        rememberObject(
                            at: start,
                            frame.hash,
                            height: reached &- frameCount
                        )
                    }
                    return
                }
            }
            try closeUnpredictedObject()
        }

        @inline(never)
        private mutating func closeUnpredictedObject() throws {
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

            let reached = popFrame(frame)
            valueCount = frame.valueStart
            keyIDCount = frame.keyStart
            defer {
                if let start = frame.start {
                    rememberObject(
                        at: start,
                        frame.hash,
                        height: reached - frameCount
                    )
                }
            }

            let canUseShape = count >= 2 && !omitNullObjectValues
            var signature: UInt64 = 0
            if canUseShape {
                signature = UInt64(truncatingIfNeeded: count) &* .hashSeed
                for index in 0..<count {
                    signature = (signature ^ UInt64(ids[index])) &* .signaturePrime
                }
                let index = shape(matching: signature, ids, count)
                if index >= 0 {
                    siteGuesses[Int(frame.site)] = index
                    let shape = shapes.unsafelyUnwrapped + Int(index)
                    push(.object(shape.pointee.template.mapValues { index in (source + index).move() }))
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
               shapeCount < .maxShapes {
                siteGuesses[Int(frame.site)] = cacheShape(signature, ids, count)
            }
            push(.object(object))
        }

        /// Use an object that was parsed before, if the input at the opening brace is the same, byte for byte, as where that object was parsed from.
        ///
        /// The same text always parses into the same value, so the earlier value is used again and its text is skipped.
        /// The two values share their storage, which means that the repeated object is not allocated, filled in, or freed.
        /// If the document turns out not to repeat its objects, the lookups stop for a while.
        @inline(never)
        private mutating func shareObject(
            at opening: UnsafePointer<UInt8>,
            _ hash: UInt32
        ) -> Bool {
            let table: UnsafeMutablePointer<SharedObject>
            if let sharedObjects {
                table = sharedObjects
            } else {
                table = allocate_zeroed(.sharedObjectSets * .sharedObjectWays)
                sharedObjects = table
            }
            sharedObjectCandidates &+= 1
            sharedObjectLookups &+= 1
            if sharedObjectLookups == .sharedObjectWindow {
                if sharedObjectHits < .sharedObjectWindow / 16 {
                    sharedObjectPause = .sharedObjectWindow * 4
                }
                sharedObjectLookups = 0
                sharedObjectHits = 0
            }
            let set = table + (Int(truncatingIfNeeded: hash) & (.sharedObjectSets &- 1)) &* .sharedObjectWays
            let tag = UInt16(truncatingIfNeeded: hash >> 16)
            for way in 0..<Int.sharedObjectWays {
                let slot = set + way
                guard let source = slot.pointee.source else {
                    return false
                }
                let length = Int(slot.pointee.length)
                // An object that a segment boundary is inside of is parsed, so that the parser stops at the boundary, where the next segment starts.
                guard slot.pointee.tag == tag,
                      end - opening >= length,
                      opening + length <= stop,
                      memcmp(source, opening, length) == 0 else {
                    continue
                }
                let reach = frameCount + Int(slot.pointee.height)
                guard maxDepth == 0 || reach < maxDepth else {
                    return false
                }
                if reach > frameHighWater {
                    frameHighWater = reach
                }
                sharedObjectHits &+= 1
                sharedByteCount &+= length
                cursor = opening + length
                push(slot.pointee.value)
                return true
            }
            return false
        }

        /// Remember the object that just closed, which is the last value that was pushed, so that it can be shared with a later object that is written the same way.
        @inline(never)
        private mutating func rememberObject(
            at opening: UnsafePointer<UInt8>,
            _ hash: UInt32,
            height: Int
        ) {
            let length = cursor - opening
            guard length >= .sharedObjectMinimum,
                  length <= Int32.max,
                  height <= UInt16.max,
                  let sharedObjects else {
                return
            }
            let set = sharedObjects + (Int(truncatingIfNeeded: hash) & (.sharedObjectSets &- 1)) &* .sharedObjectWays
            let object = SharedObject(
                source: opening,
                length: Int32(truncatingIfNeeded: length),
                tag: UInt16(truncatingIfNeeded: hash >> 16),
                height: UInt16(truncatingIfNeeded: height),
                value: values[valueCount &- 1]
            )
            // The newest object goes first, and the oldest one is forgotten if there is no room for it.
            var way = 0
            while way < Int.sharedObjectWays &- 1,
                  set[way].source != nil {
                way &+= 1
            }
            if set[way].source != nil {
                (set + way).deinitialize(count: 1)
            }
            while way > 0 {
                (set + way).moveInitialize(
                    from: set + (way &- 1),
                    count: 1
                )
                way &-= 1
            }
            set.initialize(to: object)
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
        private mutating func shape(
            matching signature: UInt64,
            _ ids: UnsafeMutablePointer<UInt32>,
            _ count: Int
        ) -> Int32 {
            guard let shapes,
                  let shapeTable else {
                return -1
            }
            let mask = .shapeSlots &- 1
            var slot = Int(truncatingIfNeeded: signature >> 40) & mask
            while true {
                let index = shapeTable[slot]
                guard index >= 0 else {
                    return -1
                }
                let shape = shapes + Int(index)
                if shape.pointee.count == count,
                   memcmp(shape.pointee.ids, ids, count &* 4) == 0 {
                    return index
                }
                slot = (slot &+ 1) & mask
            }
        }

        @inline(never)
        private mutating func cacheShape(
            _ signature: UInt64,
            _ ids: UnsafeMutablePointer<UInt32>,
            _ count: Int
        ) -> Int32 {
            var template = [String: Int](minimumCapacity: count)
            for index in 0..<count {
                template[keys[Int(ids[index])]] = index
            }
            let copy = UnsafeMutablePointer<UInt32>.allocate(capacity: count)
            copy.initialize(
                from: ids,
                count: count
            )
            if shapes == nil {
                shapes = .allocate(capacity: .maxShapes)
                let table = UnsafeMutablePointer<Int32>.allocate(capacity: .shapeSlots)
                table.initialize(
                    repeating: -1,
                    count: .shapeSlots
                )
                shapeTable = table
            }
            let shapes = shapes.unsafelyUnwrapped
            let shapeTable = shapeTable.unsafelyUnwrapped
            let index = Int32(shapeCount)
            (shapes + shapeCount).initialize(
                to: Shape(
                    ids: copy,
                    count: count,
                    template: template
                )
            )
            shapeCount += 1
            let mask = .shapeSlots &- 1
            var slot = Int(truncatingIfNeeded: signature >> 40) & mask
            while shapeTable[slot] >= 0 {
                slot = (slot &+ 1) & mask
            }
            shapeTable[slot] = index
            return index
        }

        /// Read a run of digits, folding them into the mantissa eight at a time.
        ///
        /// - Returns: The position of the first byte that is not a digit.
        @inline(__always)
        private mutating func scanDigits(
            from: UnsafePointer<UInt8>,
            into mantissa: inout UInt64
        ) -> UnsafePointer<UInt8> {
            var position = from
            while end - position >= 8 {
                let digits = load_word(position) ^ .zeros
                let others = (((digits & .lowBits) &+ .digitCarry) | digits) & .highBits
                guard others == 0 else {
                    break
                }
                mantissa = mantissa &* 100_000_000 &+ eight_digits(digits)
                position += 8
            }
            while position < end {
                let digit = position.pointee &- .digitZero
                guard digit <= 9 else {
                    break
                }
                mantissa = mantissa &* 10 &+ UInt64(digit)
                position += 1
            }
            return position
        }

        @inline(__always)
        private mutating func parseNumber() throws {
            let start = cursor
            var position = cursor
            var isNegative = false
            if position.pointee == .minus {
                isNegative = true
                position += 1
            }

            var mantissa: UInt64 = 0
            var digitCount = 0
            var exponent = 0
            var isExact = true
            var isInteger = true

            let integer = position
            position = scanDigits(
                from: integer,
                into: &mantissa
            )
            guard position > integer else {
                throw DeserializationError.invalidNumber
            }
            if integer.pointee == .digitZero {
                guard position - integer == 1 else {
                    throw DeserializationError.invalidNumber
                }
            } else {
                digitCount = position - integer
            }

            if position < end,
               position.pointee == .decimalPoint {
                isInteger = false
                position += 1
                let fraction = position
                position = scanDigits(
                    from: fraction,
                    into: &mantissa
                )
                guard position > fraction else {
                    throw DeserializationError.invalidNumber
                }
                exponent = fraction - position
                digitCount += position - fraction
            }

            if position < end,
               position.pointee | .lowercaseBit == .lowercaseE {
                isInteger = false
                position += 1
                var exponentIsNegative = false
                if position < end,
                   position.pointee == .plus || position.pointee == .minus {
                    exponentIsNegative = position.pointee == .minus
                    position += 1
                }
                guard position < end,
                      position.pointee &- .digitZero <= 9 else {
                    throw DeserializationError.invalidNumber
                }
                var explicitExponent = 0
                while position < end {
                    let digit = position.pointee &- .digitZero
                    guard digit <= 9 else {
                        break
                    }
                    if explicitExponent < .exponentLimit {
                        explicitExponent = explicitExponent * 10 + Int(digit)
                    } else {
                        isExact = false
                    }
                    position += 1
                }
                exponent += exponentIsNegative ? -explicitExponent : explicitExponent
            }

            cursor = position

            if isExact,
               digitCount <= .exactDigitLimit {
                if !isInteger {
                    if let exponent = Int32(exactly: exponent) {
                        return push(.number(Number(.decimal(significand: mantissa, exponent: exponent, isNegative: isNegative))))
                    }
                } else if !isNegative {
                    return push(.number(Number(mantissa <= Int64.max.magnitude ? .int(Int64(truncatingIfNeeded: mantissa)) : .uint(mantissa))))
                } else if mantissa != 0,
                          mantissa <= Int64.min.magnitude {
                    return push(.number(Number(.int(Int64(truncatingIfNeeded: 0 &- mantissa)))))
                }
            }
            try push(.number(wide_number(start, position)))
        }

        /// Parse the numbers that follow each other in an array, for as long as each one is a comma, at most one space, and a number.
        ///
        /// The cursor is at the comma in front of the first of them. The commas of 64 bytes are found at once, which leaves
        /// every number with a known end. That takes the length of a number out of the work that has to be done before the next
        /// one can be started, and it lets the digits be read from the end of the number backwards, eight at a time.
        ///
        /// A number that cannot be read that way is parsed by ``parseNumber()``, so that it produces the same value or the same error as it does there.
        /// Anything that is not a number ends the run, with the cursor at the comma in front of it, or behind a number that something other than a comma follows.
        ///
        /// The numbers are added to the values, unless the bracket that closes the array is provided. Then they go into the provided buffer,
        /// and the run either gets to the bracket or gives up, which moves the numbers from the buffer to the values.
        ///
        /// - Parameters:
        ///   - terminator: The first closing bracket behind the cursor, if the numbers are parsed into a buffer.
        ///   - buffer: The buffer, which has room for as many values as there are commas between the cursor and the bracket.
        ///   - capacity: The number of values that the buffer has room for.
        ///
        /// - Returns: The number of numbers that were parsed. This is negative if the numbers were moved out of the provided buffer, or if no buffer
        ///   was provided and the list of numbers is long enough for ``parseNumberArray()`` to take over.
        @inline(never)
        private mutating func parseNumberRun(
            to terminator: UnsafePointer<UInt8>? = nil,
            into buffer: UnsafeMutablePointer<JSON>? = nil,
            capacity: Int = 0
        ) throws -> Int {
            // Digits are read in words that end where a number ends, which can start before the number does.
            guard cursor - origin >= .numberRunLookBehind else {
                return buffer == nil ? 0 : -1
            }
            // One space can follow a comma, unless the input has to be minified, which is asked for with a space that no byte is.
            let space: UInt32 = requireMinified ? 0x100 : UInt32(UInt8.space)
            let weights = matchWeights
            let comma = SIMD16<UInt8>(repeating: .comma)
            let decimalPoint = SIMD16<UInt8>(repeating: .decimalPoint)
            let blockCapacity = 64 &* MemoryLayout<JSON>.stride
            let first = valueCount
            var block = cursor + 1
            var token = block
            var carriedPoint: UnsafePointer<UInt8>?
            var resumed: UnsafePointer<UInt8>?
            var target = buffer ?? (values + valueCount)
            var targetLimit = UnsafeMutableRawPointer(buffer.map { $0 + capacity } ?? (values + valueCapacity))
            var blocksUntilScan = buffer == nil && cursor >= numberScanLimit ? Int.numberRunScanDelay : .max
            var asksForScan = false
            blocks: while true {
                if let terminator {
                    guard block <= terminator else {
                        break
                    }
                } else {
                    // A number is only parsed here if it starts in front of the boundary that this parser stops at, which every number does that starts in a block that ends in front of it.
                    guard end - block >= 64,
                          block + 66 <= stop else {
                        break
                    }
                    guard blocksUntilScan > 0 else {
                        asksForScan = true
                        break
                    }
                    blocksUntilScan &-= 1
                }
                var commas: UInt64 = 0
                var points: UInt64 = 0
                if end - block >= 64 {
                    let source = UnsafeRawPointer(block)
                    let chunks = (
                        source.loadUnaligned(as: SIMD16<UInt8>.self),
                        source.loadUnaligned(fromByteOffset: 16, as: SIMD16<UInt8>.self),
                        source.loadUnaligned(fromByteOffset: 32, as: SIMD16<UInt8>.self),
                        source.loadUnaligned(fromByteOffset: 48, as: SIMD16<UInt8>.self)
                    )
                    commas = match_bits(
                        chunks,
                        comma,
                        weights
                    )
                    points = match_bits(
                        chunks,
                        decimalPoint,
                        weights
                    )
                } else if let terminator {
                    // These are the last bytes of the input, which are too few to be looked at all at once.
                    for offset in 0..<terminator - block {
                        let byte = block[offset]
                        if byte == .comma {
                            commas |= 1 &<< UInt64(truncatingIfNeeded: offset)
                        } else if byte == .decimalPoint {
                            points |= 1 &<< UInt64(truncatingIfNeeded: offset)
                        }
                    }
                }
                if let terminator {
                    // The bracket ends the last number like a comma does, and nothing behind it is part of the array.
                    let remaining = terminator - block
                    if remaining < 64 {
                        let bit: UInt64 = 1 &<< UInt64(truncatingIfNeeded: remaining)
                        commas = (commas & (bit &- 1)) | bit
                        points &= bit &- 1
                    }
                }
                // Every comma of the block can be the end of one number.
                if targetLimit - UnsafeMutableRawPointer(target) < blockCapacity {
                    if buffer == nil {
                        valueCount = target - values
                        while valueCapacity - valueCount < 64 {
                            growValues()
                        }
                        target = values + valueCount
                        targetLimit = UnsafeMutableRawPointer(values + valueCapacity)
                    } else {
                        // The buffer has room for all of the numbers, as long as it was made for the commas that are found here.
                        guard targetLimit - UnsafeMutableRawPointer(target) >= commas.nonzeroBitCount &* MemoryLayout<JSON>.stride else {
                            break
                        }
                    }
                }
                // A number that does not end in this block is not one of the numbers that this is for.
                guard commas != 0 else {
                    break
                }
                if points == 0,
                   carriedPoint == nil {
                    // Nothing in this block has a decimal point.
                    repeat {
                        let limit = block + commas.trailingZeroBitCount
                        var start = token
                        if UInt32(start.pointee) == space {
                            start += 1
                        }
                        let head = start.pointee
                        if head != .minus {
                            let count = limit - start
                            if UInt(bitPattern: count &- 1) < 8 {
                                // This is too short to be anything but an integer that fits.
                                var others: UInt64 = 0
                                let mantissa = Parser.shortDigits(
                                    endingAt: limit,
                                    count,
                                    &others
                                )
                                if others == 0,
                                   head != .digitZero || count == 1 {
                                    target.initialize(to: .number(Number(.int(Int64(truncatingIfNeeded: mantissa)))))
                                    target += 1
                                    token = limit + 1
                                    commas &= commas &- 1
                                    continue
                                }
                            }
                        }
                        let isNegative = head == .minus
                        if isNegative {
                            start += 1
                        }
                        let count = limit - start
                        var others: UInt64 = 0
                        var isParsed = false
                        if UInt(bitPattern: count &- 1) < 8 {
                            let mantissa = Parser.shortDigits(
                                endingAt: limit,
                                count,
                                &others
                            )
                            if others == 0,
                               count == 1 || start.pointee != .digitZero,
                               !isNegative || mantissa != 0 {
                                target.initialize(to: .number(Number(.int(Int64(truncatingIfNeeded: isNegative ? 0 &- mantissa : mantissa)))))
                                isParsed = true
                            }
                        } else if UInt(bitPattern: count &- 1) < UInt(Int.exactDigitLimit) {
                            let mantissa = Parser.digits(
                                endingAt: limit,
                                count,
                                last: load_word(limit - 8) ^ .zeros,
                                &others
                            )
                            if others == 0,
                               start.pointee != .digitZero {
                                if !isNegative {
                                    target.initialize(to: .number(Number(mantissa <= Int64.max.magnitude ? .int(Int64(truncatingIfNeeded: mantissa)) : .uint(mantissa))))
                                    isParsed = true
                                } else if mantissa <= Int64.min.magnitude {
                                    target.initialize(to: .number(Number(.int(Int64(truncatingIfNeeded: 0 &- mantissa)))))
                                    isParsed = true
                                }
                            }
                        } else {
                            others = 1
                        }
                        if isParsed {
                            target += 1
                        } else if others != 0,
                                  Parser.parseNumberWithExponent(
                                      from: start,
                                      to: limit,
                                      point: nil,
                                      isNegative: isNegative,
                                      into: target
                                  ) {
                            target += 1
                        } else {
                            guard let next = try parseOtherNumber(
                                at: token,
                                into: target,
                                buffer
                            ) else {
                                break blocks
                            }
                            target = next
                            if buffer == nil {
                                targetLimit = UnsafeMutableRawPointer(values + valueCapacity)
                            }
                            guard cursor == limit else {
                                resumed = cursor
                                break blocks
                            }
                        }
                        token = limit + 1
                        commas &= commas &- 1
                    } while commas != 0
                    block += 64
                    continue
                }
                repeat {
                    let bit = commas.trailingZeroBitCount
                    let limit = block + bit
                    var start = token
                    if UInt32(start.pointee) == space {
                        start += 1
                    }
                    let isNegative = start.pointee == .minus
                    if isNegative {
                        start += 1
                    }

                    // The number has a decimal point if there is one in front of its comma, in this block or in the one before it.
                    var point = carriedPoint
                    carriedPoint = nil
                    var hasOnePoint = true
                    let pointBit = points.trailingZeroBitCount
                    if pointBit < bit {
                        points &= points &- 1
                        hasOnePoint = point == nil
                        point = block + pointBit
                    }

                    var isParsed = false
                    var others: UInt64 = 0
                    if let point {
                        let wholeCount = point - start
                        let fractionCount = limit - point - 1
                        if hasOnePoint,
                           UInt(bitPattern: wholeCount &- 1) < UInt(Int.exactDigitLimit),
                           UInt(bitPattern: fractionCount &- 1) < UInt(Int.exactDigitLimit) {
                            let tail = load_word(limit - 8) ^ .zeros
                            if fractionCount >= 8,
                               other_bytes(tail) != 0 {
                                // A long fraction that does not end in digits ends in an exponent, if this is a number.
                                isParsed = Parser.parseNumberWithExponent(
                                    from: start,
                                    to: limit,
                                    point: point,
                                    isNegative: isNegative,
                                    into: target
                                )
                            } else {
                                let fraction = Parser.digits(
                                    endingAt: limit,
                                    fractionCount,
                                    last: tail,
                                    &others
                                )
                                let whole = Parser.digits(
                                    endingAt: point,
                                    wholeCount,
                                    last: load_word(point - 8) ^ .zeros,
                                    &others
                                )
                                if others != 0 {
                                    isParsed = Parser.parseNumberWithExponent(
                                        from: start,
                                        to: limit,
                                        point: point,
                                        isNegative: isNegative,
                                        into: target
                                    )
                                } else {
                                    let startsWithZero = start.pointee == .digitZero
                                    if wholeCount == 1 || !startsWithZero,
                                       (startsWithZero ? 0 : wholeCount) &+ fractionCount <= .exactDigitLimit {
                                        target.initialize(
                                            to: .number(
                                                Number(
                                                    .decimal(
                                                        significand: whole &* power_of_ten(fractionCount) &+ fraction,
                                                        exponent: Int32(truncatingIfNeeded: 0 &- fractionCount),
                                                        isNegative: isNegative
                                                    )
                                                )
                                            )
                                        )
                                        isParsed = true
                                    }
                                }
                            }
                        } else if hasOnePoint {
                            isParsed = Parser.parseNumberWithExponent(
                                from: start,
                                to: limit,
                                point: point,
                                isNegative: isNegative,
                                into: target
                            )
                        }
                    } else {
                        let count = limit - start
                        if UInt(bitPattern: count &- 1) < UInt(Int.exactDigitLimit) {
                            let mantissa = Parser.digits(
                                endingAt: limit,
                                count,
                                last: load_word(limit - 8) ^ .zeros,
                                &others
                            )
                            if others != 0 {
                                isParsed = Parser.parseNumberWithExponent(
                                    from: start,
                                    to: limit,
                                    point: nil,
                                    isNegative: isNegative,
                                    into: target
                                )
                            } else if count == 1 || start.pointee != .digitZero {
                                if !isNegative {
                                    target.initialize(to: .number(Number(mantissa <= Int64.max.magnitude ? .int(Int64(truncatingIfNeeded: mantissa)) : .uint(mantissa))))
                                    isParsed = true
                                } else if mantissa != 0,
                                          mantissa <= Int64.min.magnitude {
                                    target.initialize(to: .number(Number(.int(Int64(truncatingIfNeeded: 0 &- mantissa)))))
                                    isParsed = true
                                }
                            }
                        } else {
                            isParsed = Parser.parseNumberWithExponent(
                                from: start,
                                to: limit,
                                point: nil,
                                isNegative: isNegative,
                                into: target
                            )
                        }
                    }
                    if isParsed {
                        target += 1
                    } else {
                        // Whatever this is can have more decimal points, which are not the next number's.
                        points &= ~((1 &<< UInt64(truncatingIfNeeded: bit)) &- 1)
                        guard let next = try parseOtherNumber(
                            at: token,
                            into: target,
                            buffer
                        ) else {
                            break blocks
                        }
                        target = next
                        if buffer == nil {
                            targetLimit = UnsafeMutableRawPointer(values + valueCapacity)
                        }
                        guard cursor == limit else {
                            resumed = cursor
                            break blocks
                        }
                    }
                    token = limit + 1
                    commas &= commas &- 1
                } while commas != 0
                if points != 0 {
                    // The number that this block ends in the middle of has its decimal point in this block.
                    guard points & (points &- 1) == 0 else {
                        break
                    }
                    carriedPoint = block + points.trailingZeroBitCount
                }
                block += 64
            }
            cursor = resumed ?? (token - 1)
            if let buffer {
                let count = target - buffer
                if cursor == terminator {
                    return count
                }
                moveNumbers(
                    from: buffer,
                    count
                )
                return -1
            }
            valueCount = target - values
            return asksForScan ? -1 : valueCount - first
        }

        /// Parse the number that follows a comma in a list of numbers, the way that it is parsed when it is not part of a list.
        ///
        /// - Parameters:
        ///   - token: The position behind the comma.
        ///   - target: Where the list's next number goes.
        ///   - buffer: The buffer that the list is parsed into, if that is not the values.
        ///
        /// - Returns: Where the number after this one goes, or `nil` if what follows the comma is not a number, which leaves the cursor anywhere.
        ///
        /// - Throws: The error that the number is invalid with, after moving the list's numbers out of the buffer.
        @inline(never)
        private mutating func parseOtherNumber(
            at token: UnsafePointer<UInt8>,
            into target: UnsafeMutablePointer<JSON>,
            _ buffer: UnsafeMutablePointer<JSON>?
        ) throws -> UnsafeMutablePointer<JSON>? {
            if buffer == nil {
                valueCount = target - values
            }
            cursor = token
            skipWhitespace()
            guard cursor < end,
                  cursor.pointee == .minus || cursor.pointee &- .digitZero <= 9 else {
                return nil
            }
            guard let buffer else {
                try parseNumber()
                return values + valueCount
            }
            do {
                try parseNumber()
            } catch {
                moveNumbers(
                    from: buffer,
                    target - buffer
                )
                throw error
            }
            valueCount &-= 1
            target.initialize(to: (values + valueCount).move())
            return target + 1
        }

        /// Add the numbers that were parsed into a buffer to the values, which is where they are when an array is not made in one piece.
        @inline(never)
        private mutating func moveNumbers(
            from buffer: UnsafeMutablePointer<JSON>,
            _ count: Int
        ) {
            while valueCapacity - valueCount < count {
                growValues()
            }
            (values + valueCount).moveInitialize(
                from: buffer,
                count: count
            )
            valueCount &+= count
        }

        /// Parse the rest of the innermost array straight into the array that it becomes, if all that is left of it is numbers.
        ///
        /// The cursor is at a comma in the array. The values of an array are otherwise collected first, because how many of them there are
        /// is not known until the array closes. Here, the bracket that closes the array is looked for first, and the commas in front of it are counted.
        /// If what is in between is nothing but numbers, that is exactly how many values are left, so they do not have to be moved again.
        ///
        /// - Returns: `true` if the array was closed, which leaves the cursor behind its bracket. Otherwise, the array is still open, and the numbers
        ///   that were parsed are with its other values.
        @inline(never)
        private mutating func parseNumberArray() throws -> Bool {
            let bound = stop < end ? stop : end
            // Whatever comes of this, the input is not searched again from anywhere in front of where the search ends.
            numberScanLimit = bound
            let weights = matchWeights
            let zero = SIMD16<UInt8>(repeating: 0)
            let full = SIMD16<UInt8>(repeating: 0xFF)
            let comma = SIMD16<UInt8>(repeating: .comma)
            let bracket = SIMD16<UInt8>(repeating: .rightBracket)
            var position = cursor
            var count = 0
            var terminator: UnsafePointer<UInt8>?
            // Every comma takes one away from the byte it is counted in, which can be done 255 times before the bytes are added up.
            var counted = zero
            var uncounted = 0
            // Most of a long list is gone through four blocks at a time, up to the blocks that the bracket is in.
            while bound - position >= 256 {
                var closes = zero
                var commas = counted
                var source = UnsafeRawPointer(position)
                for _ in 0..<4 {
                    let chunks = (
                        source.loadUnaligned(as: SIMD16<UInt8>.self),
                        source.loadUnaligned(fromByteOffset: 16, as: SIMD16<UInt8>.self),
                        source.loadUnaligned(fromByteOffset: 32, as: SIMD16<UInt8>.self),
                        source.loadUnaligned(fromByteOffset: 48, as: SIMD16<UInt8>.self)
                    )
                    closes |= (zero.replacing(with: full, where: chunks.0 .== bracket) | zero.replacing(with: full, where: chunks.1 .== bracket))
                        | (zero.replacing(with: full, where: chunks.2 .== bracket) | zero.replacing(with: full, where: chunks.3 .== bracket))
                    commas &+= (zero.replacing(with: full, where: chunks.0 .== comma) &+ zero.replacing(with: full, where: chunks.1 .== comma))
                        &+ (zero.replacing(with: full, where: chunks.2 .== comma) &+ zero.replacing(with: full, where: chunks.3 .== comma))
                    source += 64
                }
                guard unsafeBitCast(closes, to: SIMD2<UInt64>.self) == SIMD2<UInt64>(repeating: 0) else {
                    break
                }
                counted = commas
                uncounted &+= 4
                if uncounted >= 60 {
                    count &+= byte_sum(zero &- counted)
                    counted = zero
                    uncounted = 0
                }
                position += 256
            }
            while bound - position >= 64 {
                let source = UnsafeRawPointer(position)
                let chunks = (
                    source.loadUnaligned(as: SIMD16<UInt8>.self),
                    source.loadUnaligned(fromByteOffset: 16, as: SIMD16<UInt8>.self),
                    source.loadUnaligned(fromByteOffset: 32, as: SIMD16<UInt8>.self),
                    source.loadUnaligned(fromByteOffset: 48, as: SIMD16<UInt8>.self)
                )
                let closes = ((chunks.0 .== bracket) .| (chunks.1 .== bracket)) .| ((chunks.2 .== bracket) .| (chunks.3 .== bracket))
                if unsafeBitCast(zero.replacing(with: full, where: closes), to: SIMD2<UInt64>.self) != SIMD2<UInt64>(repeating: 0) {
                    let offset = match_bits(
                        chunks,
                        bracket,
                        weights
                    ).trailingZeroBitCount
                    let commas = match_bits(
                        chunks,
                        comma,
                        weights
                    )
                    count &+= (commas & ((1 &<< UInt64(truncatingIfNeeded: offset)) &- 1)).nonzeroBitCount
                    terminator = position + offset
                    break
                }
                counted &+= (zero.replacing(with: full, where: chunks.0 .== comma) &+ zero.replacing(with: full, where: chunks.1 .== comma))
                    &+ (zero.replacing(with: full, where: chunks.2 .== comma) &+ zero.replacing(with: full, where: chunks.3 .== comma))
                uncounted &+= 1
                if uncounted == 63 {
                    count &+= byte_sum(zero &- counted)
                    counted = zero
                    uncounted = 0
                }
                position += 64
            }
            count &+= byte_sum(zero &- counted)
            if terminator == nil {
                while position < bound {
                    let byte = position.pointee
                    if byte == .rightBracket {
                        terminator = position
                        break
                    }
                    if byte == .comma {
                        count &+= 1
                    }
                    position += 1
                }
            }
            guard let terminator else {
                return false
            }
            numberScanLimit = terminator

            let frame = frames[frameCount &- 1]
            let existing = valueCount - frame.valueStart
            var isClosed = false
            let array = try [JSON](unsafeUninitializedCapacity: existing &+ count) { elements, initialized in
                let base = elements.baseAddress.unsafelyUnwrapped
                let parsed = try parseNumberRun(
                    to: terminator,
                    into: base + existing,
                    capacity: count
                )
                guard parsed >= 0 else {
                    return
                }
                base.moveInitialize(
                    from: values + frame.valueStart,
                    count: existing
                )
                initialized = existing &+ parsed
                isClosed = true
            }
            guard isClosed else {
                return false
            }
            _ = popFrame(frame)
            valueCount = frame.valueStart
            cursor = terminator + 1
            push(.array(array))
            return true
        }

        /// Parse a number whose first digit and whose end are known, and that ends in an exponent of at most three digits, if it can be read exactly.
        ///
        /// - Parameters:
        ///   - start: The position of the first digit, which is after the sign.
        ///   - limit: The position that the number ends in front of.
        ///   - point: The position of the decimal point, if there is one in front of `limit`.
        ///   - isNegative: Whether the number has a minus sign.
        ///   - target: Where the number is written to, which is not initialized.
        ///
        /// - Returns: `false` if the number is not valid, or is not one that this can read, in which case nothing was written.
        @inline(never)
        private static func parseNumberWithExponent(
            from start: UnsafePointer<UInt8>,
            to limit: UnsafePointer<UInt8>,
            point: UnsafePointer<UInt8>?,
            isNegative: Bool,
            into target: UnsafeMutablePointer<JSON>
        ) -> Bool {
            var marker = limit
            var explicitExponent = 0
            var scale = 1
            while limit - marker < 3,
                  marker - 1 > start {
                let digit = (marker - 1).pointee &- .digitZero
                guard digit <= 9 else {
                    break
                }
                explicitExponent &+= Int(digit) &* scale
                scale &*= 10
                marker -= 1
            }
            guard marker < limit,
                  marker - 1 > start else {
                return false
            }
            if (marker - 1).pointee == .minus {
                explicitExponent = 0 &- explicitExponent
                marker -= 1
            } else if (marker - 1).pointee == .plus {
                marker -= 1
            }
            marker -= 1
            guard marker > start,
                  marker.pointee | .lowercaseBit == .lowercaseE else {
                return false
            }

            // What is in front of the marker is an integer, or digits around a decimal point.
            var others: UInt64 = 0
            var mantissa: UInt64
            var exponent = explicitExponent
            let startsWithZero = start.pointee == .digitZero
            var digitCount: Int
            if let point {
                let wholeCount = point - start
                let fractionCount = marker - point - 1
                guard UInt(bitPattern: wholeCount &- 1) < UInt(Int.exactDigitLimit),
                      UInt(bitPattern: fractionCount &- 1) < UInt(Int.exactDigitLimit) else {
                    return false
                }
                mantissa = digits(
                    endingAt: point,
                    wholeCount,
                    last: load_word(point - 8) ^ .zeros,
                    &others
                )
                let fraction = digits(
                    endingAt: marker,
                    fractionCount,
                    last: load_word(marker - 8) ^ .zeros,
                    &others
                )
                guard wholeCount == 1 || !startsWithZero else {
                    return false
                }
                digitCount = (startsWithZero ? 0 : wholeCount) &+ fractionCount
                guard digitCount <= .exactDigitLimit else {
                    return false
                }
                mantissa = mantissa &* power_of_ten(fractionCount) &+ fraction
                exponent &-= fractionCount
            } else {
                let count = marker - start
                guard UInt(bitPattern: count &- 1) < UInt(Int.exactDigitLimit) else {
                    return false
                }
                mantissa = digits(
                    endingAt: marker,
                    count,
                    last: load_word(marker - 8) ^ .zeros,
                    &others
                )
                guard count == 1 || !startsWithZero else {
                    return false
                }
            }
            guard others == 0 else {
                return false
            }
            target.initialize(
                to: .number(
                    Number(
                        .decimal(
                            significand: mantissa,
                            exponent: Int32(truncatingIfNeeded: exponent),
                            isNegative: isNegative
                        )
                    )
                )
            )
            return true
        }

        /// The value of the digits that end in front of a position, which is read from the words that end there.
        ///
        /// - Parameters:
        ///   - limit: The position that the digits end in front of. The 24 bytes in front of it can be read.
        ///   - count: The number of digits, which is at least 1 and at most 19.
        ///   - last: The 8 bytes in front of the position, with the character "0" taken out of every byte.
        ///   - others: Has bits added to it if any of the bytes is not a digit.
        @inline(__always)
        private static func digits(
            endingAt limit: UnsafePointer<UInt8>,
            _ count: Int,
            last: UInt64,
            _ others: inout UInt64
        ) -> UInt64 {
            // The word that the digits start in has other bytes in front of them, which are the lowest ones. How many there are is the same for every word that it can be.
            let used = ~((UInt64.max &>> 8) &>> UInt64(truncatingIfNeeded: ((count &- 1) & 7) &<< 3))
            if count <= 8 {
                let first = last & used
                others |= other_bytes(first)
                return eight_digits(first)
            }
            let middle = load_word(limit - 16) ^ .zeros
            if count <= 16 {
                let first = middle & used
                others |= other_bytes(last) | other_bytes(first)
                return eight_digits(first) &* 100_000_000 &+ eight_digits(last)
            }
            let first = (load_word(limit - 24) ^ .zeros) & used
            others |= other_bytes(last) | other_bytes(middle) | other_bytes(first)
            return (eight_digits(first) &* 100_000_000 &+ eight_digits(middle)) &* 100_000_000 &+ eight_digits(last)
        }

        /// The value of the digits that end in front of a position, if there are at most eight of them.
        ///
        /// - Parameters:
        ///   - limit: The position that the digits end in front of. The 8 bytes in front of it can be read.
        ///   - count: The number of digits, which is at least 1 and at most 8.
        ///   - others: Has bits added to it if any of the bytes is not a digit.
        @inline(__always)
        private static func shortDigits(
            endingAt limit: UnsafePointer<UInt8>,
            _ count: Int,
            _ others: inout UInt64
        ) -> UInt64 {
            // The bytes in front of the digits are the lowest ones.
            let digits = (load_word(limit - 8) ^ .zeros) & ~((UInt64.max &>> 8) &>> UInt64(truncatingIfNeeded: (count &- 1) &<< 3))
            others |= other_bytes(digits)
            return eight_digits(digits)
        }

        deinit {
            values.deinitialize(count: valueCount)
            values.deallocate()
            keyIDs.deallocate()
            frames.deallocate()
            slots.deallocate()
            keyInfos.deallocate()
            siteGuesses.deallocate()
            scratch?.deallocate()
            stamps?.deallocate()
            for bytes in ownedKeyBytes {
                bytes.deallocate()
            }
            if let shapes {
                for index in 0..<shapeCount {
                    shapes[index].ids.deallocate()
                }
                shapes.deinitialize(count: shapeCount)
                shapes.deallocate()
            }
            shapeTable?.deallocate()
            if let sharedStrings {
                for index in 0..<Int.sharedStringSets * 2 where sharedStrings[index].bytes != nil {
                    (sharedStrings + index).deinitialize(count: 1)
                }
                sharedStrings.deallocate()
            }
            if let sharedObjects {
                for index in 0..<Int.sharedObjectSets * .sharedObjectWays where sharedObjects[index].source != nil {
                    (sharedObjects + index).deinitialize(count: 1)
                }
                sharedObjects.deallocate()
            }
        }

    }

    /// Hands out the segments of a document, when several parsers work on the document at the same time.
    protocol SegmentCoordinator: AnyObject {

        /// Take the segment at `index`, and every segment before it, for the parser that started at the beginning of the document.
        ///
        /// - Parameters:
        ///   - index: The index of the segment that starts where the parser is.
        ///   - unsharedByteCount: How much of the document the parser had to parse so far, which leaves out the objects that it shared with earlier ones.
        ///   - objectCount: How many objects the parser has come across so far that it could have shared with earlier ones.
        ///
        /// - Returns: `true` if the parser can keep going, or `false` if another parser has taken the segment.
        func claim(
            segment index: Int,
            unsharedByteCount: Int,
            objectCount: Int
        ) -> Bool

    }

    /// What a parser found in one segment of a document. See ``Parser/parseFragment(_:from:coordinator:)``.
    final class Fragment {

        struct Event {

            enum Kind {

                /// The next `count` values are elements of the innermost open array.
                case values

                /// The next `count` keys and values are members of the innermost open object.
                case members

                /// A container opens. If `hasKey` is set, it is the value of a member of the innermost open object, and the next key is its key. Otherwise, it is an element of the innermost open array.
                case open

                /// The innermost open container closes.
                case close

            }

            var kind: Kind
            var isObject: Bool
            var hasKey: Bool
            var count: Int

        }

        var events = ContiguousArray<Event>()
        var keys = ContiguousArray<String>()
        var values: UnsafeMutablePointer<JSON>?
        var valueCount = 0

        /// The index of the fragment that starts where this one stopped, unless this one reached the end of the input.
        var next = 0
        var reachedEndOfInput = false
        var failed = false

        /// The deepest that containers were nested in the segment, relative to where it started.
        var depth = 0

        func appendRun(
            _ isMembers: Bool,
            _ count: Int
        ) {
            if count > 0 {
                events.append(
                    .init(
                        kind: isMembers ? .members : .values,
                        isObject: isMembers,
                        hasKey: false,
                        count: count
                    )
                )
            }
        }

        deinit {
            if let values {
                values.deinitialize(count: valueCount)
                values.deallocate()
            }
        }

    }

}

extension Int {

    fileprivate static let exponentLimit = 100_000_000
    fileprivate static let exactDigitLimit = 19
    fileprivate static let numberRunPatience = 4
    fileprivate static let numberRunPatienceLimit = 1024
    fileprivate static let numberRunLookBehind = 24
    fileprivate static let numberRunScanDelay = 8
    fileprivate static let maxShapes = 256
    fileprivate static let shapeSlots = 512
    fileprivate static let appendedArrayLimit = 32
    fileprivate static let initialValueCapacity = 64
    fileprivate static let quicklyGrownValueCapacity = 65536
    fileprivate static let initialKeyIDCapacity = 64
    fileprivate static let initialFrameCapacity = 32
    fileprivate static let initialSlotCapacity = 64
    fileprivate static let minimumScratchCapacity = 25
    fileprivate static let sharedStringMinimum = 16
    fileprivate static let sharedStringSets = 1024
    fileprivate static let sharedStringWindow = 256
    fileprivate static let sharedObjectMinimum = 40
    fileprivate static let sharedObjectHashedSize = 32
    fileprivate static let sharedObjectSets = 256
    fileprivate static let sharedObjectWays = 4
    fileprivate static let sharedObjectWindow = 256
    fileprivate static let sharingMinimumInputSize = 96 * 1024

}

extension UInt8 {

    fileprivate static let quote: UInt8 = 0x22
    fileprivate static let backslash: UInt8 = 0x5C
    fileprivate static let leftBrace: UInt8 = 0x7B
    fileprivate static let rightBrace: UInt8 = 0x7D
    fileprivate static let leftBracket: UInt8 = 0x5B
    fileprivate static let rightBracket: UInt8 = 0x5D
    fileprivate static let comma: UInt8 = 0x2C
    fileprivate static let colon: UInt8 = 0x3A
    fileprivate static let slash: UInt8 = 0x2F
    fileprivate static let digitNine: UInt8 = 0x39
    fileprivate static let uppercaseA: UInt8 = 0x41
    fileprivate static let uppercaseF: UInt8 = 0x46
    fileprivate static let lowercaseA: UInt8 = 0x61
    fileprivate static let lowercaseB: UInt8 = 0x62
    fileprivate static let lowercaseF: UInt8 = 0x66
    fileprivate static let lowercaseN: UInt8 = 0x6E
    fileprivate static let lowercaseR: UInt8 = 0x72
    fileprivate static let lowercaseT: UInt8 = 0x74
    fileprivate static let lowercaseU: UInt8 = 0x75
    fileprivate static let space: UInt8 = 0x20
    fileprivate static let tab: UInt8 = 0x09
    fileprivate static let newline: UInt8 = 0x0A
    fileprivate static let carriageReturn: UInt8 = 0x0D
    fileprivate static let backspace: UInt8 = 0x08
    fileprivate static let formFeed: UInt8 = 0x0C
    fileprivate static let byteOrderMark: (UInt8, UInt8, UInt8) = (0xEF, 0xBB, 0xBF)

}

extension UInt32 {

    fileprivate static let literalTrue: UInt32 = 0x6575_7274
    fileprivate static let literalFalseSuffix: UInt32 = 0x6573_6C61
    fileprivate static let literalNull: UInt32 = 0x6C6C_756E
    fileprivate static let highSurrogateStart: UInt32 = 0xD800
    fileprivate static let highSurrogateEnd: UInt32 = 0xDBFF
    fileprivate static let lowSurrogateStart: UInt32 = 0xDC00
    fileprivate static let lowSurrogateEnd: UInt32 = 0xDFFF

}

extension UInt64 {

    fileprivate static let ones: UInt64 = 0x0101_0101_0101_0101
    fileprivate static let highBits: UInt64 = 0x8080_8080_8080_8080
    fileprivate static let lowBits: UInt64 = 0x7F7F_7F7F_7F7F_7F7F
    fileprivate static let zeros: UInt64 = 0x3030_3030_3030_3030
    fileprivate static let digitCarry: UInt64 = 0x7676_7676_7676_7676
    fileprivate static let whitespaceMask: UInt64 = 0x1_0000_2600
    fileprivate static let hashSeed: UInt64 = 0x9E37_79B9_7F4A_7C15
    fileprivate static let hashMultiplier: UInt64 = 0xFF51_AFD7_ED55_8CCD
    fileprivate static let hashFinalizer: UInt64 = 0xC4CE_B9FE_1A85_EC53
    fileprivate static let signaturePrime: UInt64 = 0x100_0000_01B3

}

extension UnsafePointer<UInt8> {

    /// A position that no cursor can reach.
    @inline(__always)
    fileprivate static var never: UnsafePointer<UInt8> {
        UnsafePointer<UInt8>(bitPattern: UInt.max).unsafelyUnwrapped
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func load_word(
    _ position: UnsafePointer<UInt8>
) -> UInt64 {
    UInt64(littleEndian: UnsafeRawPointer(position).loadUnaligned(as: UInt64.self))
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func stops(
    in word: UInt64
) -> UInt64 {
    let control = (word &- .ones &* UInt64(UInt8.space)) & ~word
    let quoted = word ^ (.ones &* UInt64(UInt8.quote))
    let escaped = word ^ (.ones &* UInt64(UInt8.backslash))
    return (control | ((quoted &- .ones) & ~quoted) | ((escaped &- .ones) & ~escaped)) & .highBits
}

/// The hash of an object for the table of shared objects, which is the hash of the first bytes of the object, starting at its first key.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func shared_object_hash(
    _ key: UnsafePointer<UInt8>
) -> UInt32 {
    var hash = (load_word(key) ^ .hashSeed) &* .hashMultiplier
    hash = (hash ^ load_word(key + 8) ^ (hash >> 29)) &* .hashFinalizer
    hash = (hash ^ load_word(key + 16) ^ (hash >> 31)) &* .hashMultiplier
    hash = (hash ^ load_word(key + 24) ^ (hash >> 29)) &* .hashFinalizer
    return UInt32(truncatingIfNeeded: hash >> 32)
}

/// Bits that are only set if some byte of a word is not a decimal digit, given the word with the character "0" taken out of every byte.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func other_bytes(
    _ digits: UInt64
) -> UInt64 {
    // Adding six to a digit leaves the upper half of its byte empty, and nothing else does. A byte that is large enough to carry into the next one has bits in its own upper half.
    ((digits &+ 0x0606_0606_0606_0606) | digits) & 0xF0F0_F0F0_F0F0_F0F0
}

/// The sum of 16 bytes.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func byte_sum(
    _ bytes: SIMD16<UInt8>
) -> Int {
    // Neighboring bytes are added together first, which leaves sums that do not carry into each other when a multiplication adds them up.
    let words = unsafeBitCast(bytes, to: SIMD2<UInt64>.self)
    let low = (words[0] & 0x00FF_00FF_00FF_00FF) &+ ((words[0] >> 8) & 0x00FF_00FF_00FF_00FF)
    let high = (words[1] & 0x00FF_00FF_00FF_00FF) &+ ((words[1] >> 8) & 0x00FF_00FF_00FF_00FF)
    return Int(truncatingIfNeeded: ((low &* 0x0001_0001_0001_0001) >> 48) &+ ((high &* 0x0001_0001_0001_0001) >> 48))
}

/// One bit for each of 64 bytes, which is set if the byte is the provided one. The bytes are given as four chunks of 16, and the bit of the first byte is the lowest.
///
/// - Parameters:
///   - chunks: The bytes.
///   - byte: The byte to look for, in every position.
///   - weights: A different bit for each of the eight positions of half a chunk, in both halves.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func match_bits(
    _ chunks: (SIMD16<UInt8>, SIMD16<UInt8>, SIMD16<UInt8>, SIMD16<UInt8>),
    _ byte: SIMD16<UInt8>,
    _ weights: SIMD16<UInt8>
) -> UInt64 {
    // Every byte that matched becomes one bit, by its position in its half of a chunk. Adding neighbors together three times
    // then leaves one byte for every eight bytes, which holds all of their bits.
    let zero = SIMD16<UInt8>(repeating: 0)
    let full = SIMD16<UInt8>(repeating: 0xFF)
    let front = neighbor_sums(
        zero.replacing(with: full, where: chunks.0 .== byte) & weights,
        zero.replacing(with: full, where: chunks.1 .== byte) & weights
    )
    let back = neighbor_sums(
        zero.replacing(with: full, where: chunks.2 .== byte) & weights,
        zero.replacing(with: full, where: chunks.3 .== byte) & weights
    )
    let quarters = neighbor_sums(
        front,
        back
    )
    return UInt64(littleEndian: unsafeBitCast(neighbor_sums(quarters, quarters), to: SIMD2<UInt64>.self)[0])
}

/// The sums of every two neighboring bytes of two chunks, with the sums of the first chunk in the lower half.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func neighbor_sums(
    _ low: SIMD16<UInt8>,
    _ high: SIMD16<UInt8>
) -> SIMD16<UInt8> {
    SIMD16<UInt8>(lowHalf: low.evenHalf, highHalf: high.evenHalf) &+ SIMD16<UInt8>(lowHalf: low.oddHalf, highHalf: high.oddHalf)
}

/// A power of ten that fits in 64 bits.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func power_of_ten(
    _ exponent: Int
) -> UInt64 {
    switch exponent {
    case 0: 1
    case 1: 10
    case 2: 100
    case 3: 1000
    case 4: 10000
    case 5: 100_000
    case 6: 1_000_000
    case 7: 10_000_000
    case 8: 100_000_000
    case 9: 1_000_000_000
    case 10: 10_000_000_000
    case 11: 100_000_000_000
    case 12: 1_000_000_000_000
    case 13: 10_000_000_000_000
    case 14: 100_000_000_000_000
    case 15: 1_000_000_000_000_000
    case 16: 10_000_000_000_000_000
    case 17: 100_000_000_000_000_000
    case 18: 1_000_000_000_000_000_000
    default: 10_000_000_000_000_000_000
    }
}

/// The value of eight decimal digits, given one digit per byte with the most significant digit in the lowest byte.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func eight_digits(
    _ digits: UInt64
) -> UInt64 {
    // Every step adds what is in the lower half of a group, ten, a hundred and then ten thousand times, to what is in the upper half.
    let pairs = (digits &* 10 &+ (digits >> 8)) & 0x00FF_00FF_00FF_00FF
    let quads = (pairs &* 100 &+ (pairs >> 16)) & 0x0000_FFFF_0000_FFFF
    return UInt64(UInt32(truncatingIfNeeded: quads) &* 10000 &+ UInt32(truncatingIfNeeded: quads >> 32))
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func is_whitespace(
    _ byte: UInt8
) -> Bool {
    byte <= .space && (UInt64.whitespaceMask >> UInt64(byte)) & 1 != 0
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(__always)
private func encode_scalar(
    _ scalar: UInt32,
    into buffer: UnsafeMutablePointer<UInt8>
) -> Int {
    if scalar <= 0x7F {
        buffer[0] = UInt8(truncatingIfNeeded: scalar)
        return 1
    }
    if scalar <= 0x7FF {
        buffer[0] = UInt8(truncatingIfNeeded: 0xC0 | (scalar >> 6))
        buffer[1] = UInt8(truncatingIfNeeded: 0x80 | (scalar & 0x3F))
        return 2
    }
    if scalar <= 0xFFFF {
        buffer[0] = UInt8(truncatingIfNeeded: 0xE0 | (scalar >> 12))
        buffer[1] = UInt8(truncatingIfNeeded: 0x80 | ((scalar >> 6) & 0x3F))
        buffer[2] = UInt8(truncatingIfNeeded: 0x80 | (scalar & 0x3F))
        return 3
    }
    buffer[0] = UInt8(truncatingIfNeeded: 0xF0 | (scalar >> 18))
    buffer[1] = UInt8(truncatingIfNeeded: 0x80 | ((scalar >> 12) & 0x3F))
    buffer[2] = UInt8(truncatingIfNeeded: 0x80 | ((scalar >> 6) & 0x3F))
    buffer[3] = UInt8(truncatingIfNeeded: 0x80 | (scalar & 0x3F))
    return 4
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
) -> UnsafeMutablePointer<JSON.Parser.KeySlot> {
    allocate_zeroed(capacity)
}

/// Allocate memory for a table whose empty slots are all zeroes.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
private func allocate_zeroed<T>(
    _ capacity: Int
) -> UnsafeMutablePointer<T> {
    let size = capacity * MemoryLayout<T>.stride
    let memory = UnsafeMutableRawPointer.allocate(byteCount: size, alignment: MemoryLayout<T>.alignment)
    memset(memory, 0, size)
    return memory.assumingMemoryBound(to: T.self)
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@inline(never)
private func wide_number(
    _ start: UnsafePointer<UInt8>,
    _ end: UnsafePointer<UInt8>
) throws -> JSON.Number {
    guard let number = JSON.Number(
        token: UnsafeBufferPointer(
            start: start,
            count: end - start
        )
    ) else {
        throw JSON.DeserializationError.invalidNumber
    }
    return number
}
