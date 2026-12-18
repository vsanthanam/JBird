// JBird
// Limits.swift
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

#if os(Windows)
    import WinSDK
#endif

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON {

    /// Precalculate the default recursion depth and input size limits
    ///
    /// Calling this method ahead of your first deserialization or serialization operation will marginally improve performance
    /// - Note: If you have already performed a deserialization operation, or if you have already called this method once before, this method is a no-op
    public static func warmLimits() {
        _ = defaultRecursionDepthLimit
        _ = defaultInputSizeLimit
    }

    /// The default recursion depth limit
    ///
    /// The limit bounds how deeply arrays and objects can be nested in a JSON value, and is enforced when deserializing and when serializing.
    /// Deserialization itself does not recurse, but encoding, decoding, comparing, hashing, serializing, and releasing a value do, and use stack space in proportion to its depth.
    ///
    /// This is calculated based on the default thread stack size of the system upon the first invocation of a deserialization or serialization operation.
    /// Subsequent invocations will use the same limit to avoid recalculating it again.
    ///
    /// A value within the limit can still need more stack space than the current thread has left. On Apple platforms and Windows, encoding or decoding such a value throws ``JSON/SerializationError/depthLimitExceeded`` or ``JSON/DeserializationError/depthLimitExceeded`` instead of overflowing the stack, as does serializing it in an unoptimized build.
    ///
    /// Comparing, hashing, and releasing a value cannot throw. The default is chosen for optimized builds, and unoptimized builds use more stack space for each level of nesting, so these operations can still overflow the stack in a debug build for a value within the default limit.
    ///
    /// You can alter this behavior in three ways:
    /// - By calling ``JSON/withRecursionDepthLimit(_:operation:)-8riei`` to set a custom limit for the current task
    /// - By providing the ``JSON/DeserializationOptions/ignoreRecursionDepthLimit`` option when deserializing JSON
    /// - By providing the ``JSON/SerializationOptions/ignoreRecursionDepthLimit`` option when serializing JSON
    public static let defaultRecursionDepthLimit: Int = calculateMaxDepth()

    /// The default input size limit
    ///
    /// This is calculated based on the memory profile of the system upon the first invocation of a deserialization operation.
    /// Subsequent invocations will use the same calculated limit to avoid recalculating it again.
    ///
    /// You can alter this behavior in two ways:
    /// - By calling ``JSON/withInputSizeLimit(_:operation:)-2sm2h`` to set a custom limit for the current task
    /// - By providing the ``JSON/DeserializationOptions/ignoreInputSizeLimit`` option when deserializing JSON
    public static let defaultInputSizeLimit: Int = calculateMaxInputSize()

    /// Perform the provided operation with a custom recursion depth limit
    ///
    /// By default, the recursion depth limit is set to a value that is calculated based on the default thread stack size of the system upon the first invocation of a deserialization or serialization operation.
    /// Subsequent invocations will use the same limit and avoid recalculating it again.
    ///
    /// You can use this method to set a custom recursion depth limit:
    ///
    /// @Snippet(path: "JBird/Snippets/Deserialization/DeserializationLimits", slice: "recursion-depth")
    ///
    /// The limit applies to deserialization and serialization performed within the operation.
    /// It is the number of levels a JSON value may have, counting the outermost value as the first. For example, `[[1]]` has three levels: the outer array, the inner array, and the number.
    ///
    /// To remove the recursion depth limit entirely, use `0`
    ///
    /// - Parameters:
    ///   - limit: The desired recursion depth limit
    ///   - operation: The operation to perform
    /// - Returns: The return value of the operation
    public static func withRecursionDepthLimit<T>(
        _ limit: Int,
        operation: () throws -> T
    ) rethrows -> T {
        assert(
            limit >= 0,
            "Recursion depth limit must be greater than or equal to 0"
        )
        return try $recursionDepthLimit.withValue(
            limit,
            operation: operation
        )
    }

    #if compiler(>=6.4)
        #if hasFeature(NonisolatedNonsendingByDefault)
            /// Perform the provided async operation with a custom recursion depth limit
            ///
            /// By default, the recursion depth limit is set to a value that is calculated based on the default thread stack size of the system upon the first invocation of a deserialization or serialization operation.
            /// Subsequent invocations will use the same limit and avoid recalculating it again.
            ///
            /// The limit applies to deserialization and serialization performed within the operation.
            /// It is the number of levels a JSON value may have, counting the outermost value as the first. For example, `[[1]]` has three levels: the outer array, the inner array, and the number.
            ///
            /// To remove the recursion depth limit entirely, use `0`
            ///
            /// - Parameters:
            ///   - limit: The desired recursion depth limit
            ///   - operation: The operation to perform
            /// - Returns: The return value of the operation
            public static func withRecursionDepthLimit<T>(
                _ limit: Int,
                operation: () async throws -> T
            ) async rethrows -> T {
                assert(
                    limit >= 0,
                    "Recursion depth limit must be greater than or equal to 0"
                )
                return try await $recursionDepthLimit.withValue(
                    limit,
                    operation: operation
                )
            }
        #else
            /// Perform the provided async operation with a custom recursion depth limit
            ///
            /// By default, the recursion depth limit is set to a value that is calculated based on the default thread stack size of the system upon the first invocation of a deserialization or serialization operation.
            /// Subsequent invocations will use the same limit and avoid recalculating it again.
            ///
            /// The limit applies to deserialization and serialization performed within the operation.
            /// It is the number of levels a JSON value may have, counting the outermost value as the first. For example, `[[1]]` has three levels: the outer array, the inner array, and the number.
            ///
            /// To remove the recursion depth limit entirely, use `0`
            ///
            /// - Parameters:
            ///   - limit: The desired recursion depth limit
            ///   - operation: The operation to perform
            /// - Returns: The return value of the operation
            public nonisolated(nonsending) static func withRecursionDepthLimit<T>(
                _ limit: Int,
                operation: () async throws -> T
            ) async rethrows -> T {
                assert(
                    limit >= 0,
                    "Recursion depth limit must be greater than or equal to 0"
                )
                return try await $recursionDepthLimit.withValue(
                    limit,
                    operation: operation
                )
            }
        #endif
    #else
        /// Perform the provided async operation with a custom recursion depth limit
        ///
        /// By default, the recursion depth limit is set to a value that is calculated based on the default thread stack size of the system upon the first invocation of a deserialization or serialization operation.
        /// Subsequent invocations will use the same limit and avoid recalculating it again.
        ///
        /// The limit applies to deserialization and serialization performed within the operation.
        /// It is the number of levels a JSON value may have, counting the outermost value as the first. For example, `[[1]]` has three levels: the outer array, the inner array, and the number.
        ///
        /// To remove the recursion depth limit entirely, use `0`
        ///
        /// - Parameters:
        ///   - limit: The desired recursion depth limit
        ///   - isolation: The actor used to run the provided operation
        ///   - operation: The operation to perform
        /// - Returns: The return value of the operation
        public static func withRecursionDepthLimit<T>(
            _ limit: Int,
            isolation: isolated (any Actor)? = #isolation,
            operation: () async throws -> T
        ) async rethrows -> T {
            assert(
                limit >= 0,
                "Recursion depth limit must be greater than or equal to 0"
            )
            return try await $recursionDepthLimit.withValue(
                limit,
                operation: operation,
                isolation: isolation
            )
        }
    #endif

    /// Perform the provided operation with a custom input size limit
    ///
    /// By default, the input size limit is set to a value that is calculated based on the memory profile of the system upon the first invocation of a deserialization operation.
    /// Subsequent invocations will use the same limit and avoid recalculating it again.
    ///
    /// You can use this method to set a custom input size limit:
    ///
    /// @Snippet(path: "JBird/Snippets/Deserialization/DeserializationLimits", slice: "input-size")
    ///
    /// To remove the input size limit entirely, use `0`
    ///
    /// - Parameters:
    ///   - limit: The desired input size limit, in bytes
    ///   - operation: The operation to perform
    /// - Returns: The return value of the operation
    public static func withInputSizeLimit<T>(
        _ limit: Int,
        operation: () throws -> T
    ) rethrows -> T {
        assert(
            limit >= 0,
            "Input size limit must be greater than or equal to 0"
        )
        return try $inputSizeLimit.withValue(
            limit,
            operation: operation
        )
    }

    #if compiler(>=6.4)
        #if hasFeature(NonisolatedNonsendingByDefault)
            /// Perform the provided async operation with a custom input size limit
            ///
            /// By default, the input size limit is set to a value that is calculated based on the available memory on the first invocation of a deserialization operation.
            /// Subsequent invocations will use the same limit and avoid recalculating it again.
            ///
            /// To remove the input size limit entirely, use `0`
            ///
            /// - Parameters:
            ///   - limit: The desired input size limit, in bytes
            ///   - operation: The operation to perform
            /// - Returns: The return value of the operation
            public static func withInputSizeLimit<T>(
                _ limit: Int,
                operation: () async throws -> T
            ) async rethrows -> T {
                assert(
                    limit >= 0,
                    "Input size limit must be greater than or equal to 0"
                )
                return try await $inputSizeLimit.withValue(
                    limit,
                    operation: operation
                )
            }
        #else
            /// Perform the provided async operation with a custom input size limit
            ///
            /// By default, the input size limit is set to a value that is calculated based on the available memory on the first invocation of a deserialization operation.
            /// Subsequent invocations will use the same limit and avoid recalculating it again.
            ///
            /// To remove the input size limit entirely, use `0`
            ///
            /// - Parameters:
            ///   - limit: The desired input size limit, in bytes
            ///   - operation: The operation to perform
            /// - Returns: The return value of the operation
            public nonisolated(nonsending) static func withInputSizeLimit<T>(
                _ limit: Int,
                operation: () async throws -> T
            ) async rethrows -> T {
                assert(
                    limit >= 0,
                    "Input size limit must be greater than or equal to 0"
                )
                return try await $inputSizeLimit.withValue(
                    limit,
                    operation: operation
                )
            }
        #endif
    #else
        /// Perform the provided async operation with a custom input size limit
        ///
        /// By default, the input size limit is set to a value that is calculated based on the available memory on the first invocation of a deserialization operation.
        /// Subsequent invocations will use the same limit and avoid recalculating it again.
        ///
        /// To remove the input size limit entirely, use `0`
        ///
        /// - Parameters:
        ///   - limit: The desired input size limit, in bytes
        ///   - isolation: The actor used to execute the provided operation
        ///   - operation: The operation to perform
        /// - Returns: The return value of the operation
        public static func withInputSizeLimit<T>(
            _ limit: Int,
            isolation: isolated (any Actor)? = #isolation,
            operation: () async throws -> T
        ) async rethrows -> T {
            assert(
                limit >= 0,
                "Input size limit must be greater than or equal to 0"
            )
            return try await $inputSizeLimit.withValue(
                limit,
                operation: operation,
                isolation: isolation
            )
        }
    #endif

    #if os(Windows)
        @inline(__always)
        private static func calculateMaxDepth() -> Int {
            var low: ULONG_PTR = 0
            var high: ULONG_PTR = 0
            GetCurrentThreadStackLimits(&low, &high)

            let stackBytes = Int(high &- low)
            return min(513, max(16, stackBytes / 512))
        }

    #elseif os(WASI) || arch(wasm32)
        @inline(__always)
        private static func calculateMaxDepth() -> Int {
            // There is no way to do this on Web Assembly. Makes sense.
            64
        }
    #else
        @inline(__always)
        private static func calculateMaxDepth() -> Int {
            // Allocated rather than created with `pthread_attr_t()`, which `MemberImportVisibility` rejects on Linux.
            let attr = UnsafeMutablePointer<pthread_attr_t>.allocate(capacity: 1)
            defer {
                attr.deallocate()
            }
            pthread_attr_init(attr)
            defer {
                pthread_attr_destroy(attr)
            }

            var size: size_t = 0
            pthread_attr_getstacksize(attr, &size)
            #if canImport(Darwin)
                return min(513, max(16, size / 512))
            #else
                return min(256, max(16, size / 2048))
            #endif
        }
    #endif

    static func inputSizeLimit(
        forPhysicalMemory physicalMemory: UInt64
    ) -> Int {
        let cap = Int(clamping: physicalMemory / 100)
        return min(max(cap, 1 * 1024 * 1024), 50 * 1024 * 1024)
    }

    private static func calculateMaxInputSize() -> Int {
        inputSizeLimit(forPhysicalMemory: ProcessInfo.processInfo.physicalMemory)
    }

    @TaskLocal
    static var recursionDepthLimit: Int = defaultRecursionDepthLimit

    @TaskLocal
    static var inputSizeLimit: Int = defaultInputSizeLimit

}
