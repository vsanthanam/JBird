// JBird
// ConcurrentParser.swift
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

#if canImport(Dispatch) && !os(WASI)

    import Dispatch
    import Foundation

    @available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
    extension JSON {

        /// Parses a large document as several segments, on more than one thread if that is likely to pay off, and joins what the segments contain.
        ///
        /// The segments start at positions that look like they are between two values, which is a guess.
        /// Each one is parsed by ``Parser/parseFragment(_:from:coordinator:)``, which does not need to know what encloses it.
        /// A segment is only used if the segment before it stopped exactly where it starts, in between two values,
        /// which is where the sequential parser would have been. If any segment that is needed did not parse, or the
        /// segments do not fit together, the document is left to the sequential parser, so that every document
        /// produces the same value or the same error as it does there.
        ///
        /// The calling thread starts at the beginning of the document, and takes one segment after the other.
        /// Other threads are only started once it has had to parse a fair amount of the document, as opposed to sharing objects that it parsed before.
        /// They take the segments from the end of the document, until they meet the calling thread.
        enum ConcurrentParser {

            // MARK: - API

            /// The limits that decide how a document is divided, and when more threads are started.
            struct Tuning {

                /// The most threads that parse one document, including the calling thread.
                var maximumWorkers = 8

                /// The number of processors that are available.
                ///
                /// Where processors are not all as fast as each other, this only counts the fastest ones, because a thread on a slower one holds up the rest.
                var processorCount = fastProcessorCount

                /// The fewest threads that are worth starting.
                var minimumHelpers = 2

                /// How much of a document there has to be for every thread.
                var minimumWorkerSize = 32 * 1024

                var segmentsPerWorker = 8

                var minimumSegmentSize = 32 * 1024

                /// How much of a document the calling thread parses, not counting the objects it shares with earlier ones, before more threads are started.
                var unsharedBudget = 80 * 1024

                /// How many objects the calling thread has to come across for it to parse that much of the document first.
                var minimumObjectCount = 16

                static let standard = Tuning()

            }

            /// The size of the smallest document that can be parsed concurrently.
            static let minimumInputSize = 192 * 1024

            static func parse(
                _ start: UnsafePointer<UInt8>,
                _ count: Int,
                _ options: DeserializationOptions,
                _ maxDepth: Int,
                tuning: Tuning = .standard
            ) -> JSON? {
                guard options.isDisjoint(with: [.omitNullKeys, .omitNullValues, .requireUniqueKeys]) else {
                    return nil
                }
                let workers = min(
                    tuning.processorCount,
                    tuning.maximumWorkers,
                    count / max(tuning.minimumWorkerSize, 1)
                )
                guard workers > tuning.minimumHelpers else {
                    return nil
                }
                let end = start + count
                let segments = min(
                    workers * tuning.segmentsPerWorker,
                    count / max(tuning.minimumSegmentSize, 1)
                )
                let boundaries = boundaries(
                    in: start,
                    count,
                    segments: segments
                )
                guard !boundaries.isEmpty else {
                    return nil
                }

                let fragmentCount = boundaries.count + 1
                let fragments = UnsafeMutablePointer<Fragment?>.allocate(capacity: fragmentCount)
                fragments.initialize(
                    repeating: nil,
                    count: fragmentCount
                )
                defer {
                    fragments.deinitialize(count: fragmentCount)
                    fragments.deallocate()
                }
                boundaries.withUnsafeBufferPointer { boundaries in
                    let work = Work(
                        start: start,
                        end: end,
                        options: options,
                        maxDepth: maxDepth,
                        boundaries: boundaries.baseAddress.unsafelyUnwrapped,
                        boundaryCount: boundaries.count,
                        fragments: fragments,
                        workers: workers,
                        tuning: tuning
                    )
                    var parser = Parser(
                        end: end,
                        options: options,
                        maxDepth: maxDepth,
                        sharesRepeats: true,
                        boundaries: boundaries.baseAddress.unsafelyUnwrapped,
                        boundaryCount: boundaries.count
                    )
                    fragments[0] = parser.parseFragment(
                        0,
                        from: start,
                        coordinator: work
                    )
                    // The fragments, the boundaries, and the document are only valid here, so every thread has to be done before this returns.
                    work.finish()
                }
                return join(
                    fragments,
                    fragmentCount,
                    maxDepth
                )
            }

            /// Divide a document into roughly as many segments of the same size as asked for.
            ///
            /// - Returns: Where every segment but the first one starts. See ``boundary(after:in:_:)``.
            static func boundaries(
                in start: UnsafePointer<UInt8>,
                _ count: Int,
                segments: Int
            ) -> [UnsafePointer<UInt8>] {
                var boundaries = [UnsafePointer<UInt8>]()
                guard segments > 1 else {
                    return boundaries
                }
                boundaries.reserveCapacity(segments)
                let end = start + count
                var previous = start
                for index in 1..<segments {
                    let target = start + (count / segments) * index
                    guard target > previous,
                          let boundary = boundary(after: target, in: start, end) else {
                        continue
                    }
                    boundaries.append(boundary)
                    previous = boundary
                }
                return boundaries
            }

            /// Put together the value of a document from the fragments that its segments were parsed into.
            ///
            /// - Returns: The value, or `nil` if a fragment that is needed is missing or did not parse, or if the fragments do not fit together.
            static func join(
                _ fragments: UnsafeMutablePointer<Fragment?>,
                _ fragmentCount: Int,
                _ maxDepth: Int
            ) -> JSON? {
                guard let plan = plan(
                    fragments,
                    fragmentCount,
                    maxDepth
                ) else {
                    return nil
                }
                return assemble(
                    fragments,
                    plan.used,
                    plan.closeCount
                )
            }

            // MARK: - Private

            /// Keeps track of which segments have been taken, and starts the threads that help the calling thread.
            ///
            /// The parser on the calling thread has every segment before `next`, and the other threads have every segment from `last` on.
            private final class Work: SegmentCoordinator, @unchecked Sendable {

                init(
                    start: UnsafePointer<UInt8>,
                    end: UnsafePointer<UInt8>,
                    options: DeserializationOptions,
                    maxDepth: Int,
                    boundaries: UnsafePointer<UnsafePointer<UInt8>>,
                    boundaryCount: Int,
                    fragments: UnsafeMutablePointer<Fragment?>,
                    workers: Int,
                    tuning: Tuning
                ) {
                    self.end = end
                    self.options = options
                    self.maxDepth = maxDepth
                    self.boundaries = boundaries
                    self.boundaryCount = boundaryCount
                    self.fragments = fragments
                    self.workers = workers
                    self.tuning = tuning
                    self.start = start
                    lastPosition = start
                    last = boundaryCount + 1
                }

                func claim(
                    segment index: Int,
                    unsharedByteCount: Int,
                    objectCount: Int
                ) -> Bool {
                    lock.lock()
                    defer {
                        lock.unlock()
                    }
                    guard index < last else {
                        return false
                    }
                    next = index + 1
                    // The other threads cannot share what this one has parsed, so they are only worth starting if little of the document is shared,
                    // both since the last boundary and since the beginning.
                    let position = boundaries[index - 1]
                    let recent = position - lastPosition
                    let recentShared = recent - (unsharedByteCount - lastUnsharedByteCount)
                    let total = position - start
                    let isSharing = recentShared * 2 >= recent || (total - unsharedByteCount) * 4 >= total
                    lastUnsharedByteCount = unsharedByteCount
                    lastPosition = position
                    // A document that has next to no objects is not going to start sharing them later on, so there is nothing to wait for.
                    let budget = objectCount < tuning.minimumObjectCount ? 0 : tuning.unsharedBudget
                    if !hasHelpers,
                       !isSharing,
                       unsharedByteCount >= budget {
                        let remaining = end - position
                        let helpers = min(
                            workers - 1,
                            remaining / max(tuning.minimumWorkerSize, 1) - 1,
                            last - next
                        )
                        if helpers >= tuning.minimumHelpers {
                            hasHelpers = true
                            start(helpers)
                        }
                    }
                    return true
                }

                /// Stop handing out segments, and wait for the threads that are parsing one.
                ///
                /// A thread that was asked for, but has not taken a segment by now, is not waited for, and does nothing once it does start.
                /// That way the calling thread never depends on another thread becoming available.
                func finish() {
                    lock.lock()
                    next = last
                    lock.unlock()
                    group.wait()
                }

                private func start(
                    _ helpers: Int
                ) {
                    DispatchQueue.global(qos: .current).async {
                        DispatchQueue.concurrentPerform(iterations: helpers) { _ in
                            self.help()
                        }
                    }
                }

                /// Parse the segments that no thread has taken, from the last one to the first, until there are none left.
                private func help() {
                    guard var index = claimLast(isFirst: true) else {
                        return
                    }
                    defer {
                        group.leave()
                    }
                    var parser = Parser(
                        end: end,
                        options: options,
                        maxDepth: maxDepth,
                        sharesRepeats: true,
                        boundaries: boundaries,
                        boundaryCount: boundaryCount
                    )
                    while true {
                        fragments[index] = parser.parseFragment(
                            index,
                            from: boundaries[index - 1]
                        )
                        guard let next = claimLast(isFirst: false) else {
                            return
                        }
                        index = next
                    }
                }

                /// Take the last segment that has not been taken.
                ///
                /// The thread that takes its first segment is waited for from then on, until it leaves the group.
                private func claimLast(
                    isFirst: Bool
                ) -> Int? {
                    lock.lock()
                    defer {
                        lock.unlock()
                    }
                    guard last > next else {
                        return nil
                    }
                    if isFirst {
                        group.enter()
                    }
                    last -= 1
                    return last
                }

                private let start: UnsafePointer<UInt8>
                private let end: UnsafePointer<UInt8>
                private let options: DeserializationOptions
                private let maxDepth: Int
                private let boundaries: UnsafePointer<UnsafePointer<UInt8>>
                private let boundaryCount: Int
                private let fragments: UnsafeMutablePointer<Fragment?>
                private let workers: Int
                private let tuning: Tuning
                private let lock = NSLock()
                private let group = DispatchGroup()
                private var hasHelpers = false
                private var lastPosition: UnsafePointer<UInt8>
                private var lastUnsharedByteCount = 0
                private var next = 1
                private var last: Int

            }

            /// A run of values that belong to an open container, either in a fragment or among the containers that have been joined already.
            private struct Run {
                var fragment: Int
                var valueOffset: Int
                var keyOffset: Int
                var count: Int
            }

            private struct Container {
                var isObject: Bool
                var key: String?
                var runs: [Run]
            }

            private static let boundaryWindow = 2048

            private static var fastProcessorCount: Int {
                #if canImport(Darwin)
                    var count: Int32 = 0
                    var size = MemoryLayout<Int32>.size
                    if sysctlbyname("hw.perflevel0.logicalcpu", &count, &size, nil, 0) == 0,
                       count > 0 {
                        return Int(count)
                    }
                #endif
                return ProcessInfo.processInfo.activeProcessorCount
            }

            /// Find a position after `target` that is likely to be in between two values.
            ///
            /// The position is always right after a comma. A comma between a closing bracket or quote and an opening bracket or quote is preferred,
            /// because one that is inside of a string is rarely written that way.
            private static func boundary(
                after target: UnsafePointer<UInt8>,
                in start: UnsafePointer<UInt8>,
                _ end: UnsafePointer<UInt8>
            ) -> UnsafePointer<UInt8>? {
                let limit = min(
                    target + boundaryWindow,
                    end
                )
                var fallback: UnsafePointer<UInt8>?
                var position = target
                while position < limit,
                      let found = memchr(position, 0x2C, limit - position) {
                    let comma = UnsafePointer(found.assumingMemoryBound(to: UInt8.self))
                    position = comma + 1
                    var before = comma - 1
                    while before > start,
                          is_whitespace(before.pointee) {
                        before -= 1
                    }
                    var after = comma + 1
                    while after < end,
                          is_whitespace(after.pointee) {
                        after += 1
                    }
                    guard before >= start,
                          after < end else {
                        continue
                    }
                    let opens: Bool
                    switch after.pointee {
                    case 0x22, 0x5B, 0x7B:
                        opens = true
                    case 0x2D, 0x30...0x39, 0x66, 0x6E, 0x74:
                        opens = false
                    default:
                        continue
                    }
                    switch before.pointee {
                    case 0x22:
                        var escapes = 0
                        var escape = before - 1
                        while escape >= start,
                              escape.pointee == 0x5C {
                            escapes += 1
                            escape -= 1
                        }
                        guard escapes & 1 == 0 else {
                            continue
                        }
                        if opens {
                            return position
                        }
                    case 0x5D, 0x7D:
                        if opens {
                            return position
                        }
                    case 0x30...0x39, 0x65, 0x6C:
                        break
                    default:
                        continue
                    }
                    if fallback == nil {
                        fallback = position
                    }
                }
                return fallback
            }

            /// Check that the fragments fit together, before anything is moved out of them.
            ///
            /// - Returns: The fragments that make up the document, in order, and the number of containers that close in them.
            private static func plan(
                _ fragments: UnsafeMutablePointer<Fragment?>,
                _ fragmentCount: Int,
                _ maxDepth: Int
            ) -> (used: [Int], closeCount: Int)? {
                var used = [Int]()
                var open = [Bool]()
                var rootCount = 0
                var closeCount = 0
                var index = 0
                while true {
                    guard index < fragmentCount,
                          let fragment = fragments[index],
                          !fragment.failed else {
                        return nil
                    }
                    if maxDepth > 0,
                       open.count + fragment.depth >= maxDepth {
                        return nil
                    }
                    used.append(index)
                    for event in fragment.events {
                        switch event.kind {
                        case .values:
                            if let isObject = open.last {
                                guard !isObject else {
                                    return nil
                                }
                            } else {
                                rootCount += event.count
                            }
                        case .members:
                            guard open.last == true else {
                                return nil
                            }
                        case .open:
                            if event.hasKey {
                                guard open.last == true else {
                                    return nil
                                }
                            } else if let isObject = open.last {
                                guard !isObject else {
                                    return nil
                                }
                            } else {
                                rootCount += 1
                            }
                            open.append(event.isObject)
                        case .close:
                            guard open.popLast() == event.isObject else {
                                return nil
                            }
                            closeCount += 1
                        }
                        guard rootCount <= 1 else {
                            return nil
                        }
                    }
                    if fragment.reachedEndOfInput {
                        break
                    }
                    index = fragment.next
                }
                guard open.isEmpty,
                      rootCount == 1 else {
                    return nil
                }
                return (used, closeCount)
            }

            /// Move the values out of the fragments, and into the containers that they belong to.
            private static func assemble(
                _ fragments: UnsafeMutablePointer<Fragment?>,
                _ used: [Int],
                _ closeCount: Int
            ) -> JSON {
                // Every value is now known to have exactly one place to go.
                let joined = UnsafeMutablePointer<JSON>.allocate(capacity: closeCount + 1)
                defer {
                    joined.deallocate()
                }
                var joinedKeys = ContiguousArray<String>()
                joinedKeys.reserveCapacity(closeCount)
                var joinedCount = 0
                var containers = [
                    Container(
                        isObject: false,
                        key: nil,
                        runs: []
                    )
                ]
                for index in used {
                    let fragment = fragments[index].unsafelyUnwrapped
                    var valueOffset = 0
                    var keyOffset = 0
                    for event in fragment.events {
                        switch event.kind {
                        case .values:
                            containers[containers.count - 1].runs.append(
                                Run(
                                    fragment: index,
                                    valueOffset: valueOffset,
                                    keyOffset: 0,
                                    count: event.count
                                )
                            )
                            valueOffset += event.count
                        case .members:
                            containers[containers.count - 1].runs.append(
                                Run(
                                    fragment: index,
                                    valueOffset: valueOffset,
                                    keyOffset: keyOffset,
                                    count: event.count
                                )
                            )
                            valueOffset += event.count
                            keyOffset += event.count
                        case .open:
                            var key: String?
                            if event.hasKey {
                                key = fragment.keys[keyOffset]
                                keyOffset += 1
                            }
                            containers.append(
                                Container(
                                    isObject: event.isObject,
                                    key: key,
                                    runs: []
                                )
                            )
                        case .close:
                            let container = containers.removeLast()
                            (joined + joinedCount).initialize(
                                to: value(
                                    of: container,
                                    fragments,
                                    joined,
                                    joinedKeys
                                )
                            )
                            joinedKeys.append(container.key ?? "")
                            containers[containers.count - 1].runs.append(
                                Run(
                                    fragment: -1,
                                    valueOffset: joinedCount,
                                    keyOffset: joinedCount,
                                    count: 1
                                )
                            )
                            joinedCount += 1
                        }
                    }
                }
                let root = containers[0].runs[0]
                let json = (values(of: root, fragments, joined) + root.valueOffset).move()
                for index in used {
                    fragments[index].unsafelyUnwrapped.valueCount = 0
                }
                return json
            }

            @inline(__always)
            private static func values(
                of run: Run,
                _ fragments: UnsafeMutablePointer<Fragment?>,
                _ joined: UnsafeMutablePointer<JSON>
            ) -> UnsafeMutablePointer<JSON> {
                run.fragment < 0 ? joined : fragments[run.fragment].unsafelyUnwrapped.values.unsafelyUnwrapped
            }

            /// Move the children of a container that has closed out of the runs that hold them, and into an array or an object.
            private static func value(
                of container: Container,
                _ fragments: UnsafeMutablePointer<Fragment?>,
                _ joined: UnsafeMutablePointer<JSON>,
                _ joinedKeys: ContiguousArray<String>
            ) -> JSON {
                var count = 0
                for run in container.runs {
                    count += run.count
                }
                guard container.isObject else {
                    return .array(
                        [JSON](unsafeUninitializedCapacity: count) { buffer, initialized in
                            var target = buffer.baseAddress.unsafelyUnwrapped
                            for run in container.runs {
                                target.moveInitialize(
                                    from: values(of: run, fragments, joined) + run.valueOffset,
                                    count: run.count
                                )
                                target += run.count
                            }
                            initialized = count
                        }
                    )
                }
                var object = Object(minimumCapacity: count)
                for run in container.runs {
                    let source = values(of: run, fragments, joined) + run.valueOffset
                    if run.fragment < 0 {
                        for offset in 0..<run.count {
                            object[joinedKeys[run.keyOffset + offset]] = (source + offset).move()
                        }
                    } else {
                        let keys = fragments[run.fragment].unsafelyUnwrapped.keys
                        for offset in 0..<run.count {
                            object[keys[run.keyOffset + offset]] = (source + offset).move()
                        }
                    }
                }
                return .object(object)
            }

        }

    }

    extension DispatchQoS.QoSClass {

        /// The quality of service of the calling thread, so that the threads that help it are scheduled the way that it is.
        fileprivate static var current: DispatchQoS.QoSClass {
            #if canImport(Darwin)
                switch qos_class_self() {
                case QOS_CLASS_USER_INTERACTIVE:
                    .userInteractive
                case QOS_CLASS_USER_INITIATED:
                    .userInitiated
                case QOS_CLASS_UTILITY:
                    .utility
                case QOS_CLASS_BACKGROUND:
                    .background
                default:
                    .default
                }
            #else
                .default
            #endif
        }

    }

    @inline(__always)
    private func is_whitespace(
        _ byte: UInt8
    ) -> Bool {
        byte == 0x20 || byte == 0x0A || byte == 0x0D || byte == 0x09
    }

#endif
