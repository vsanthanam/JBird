// JBird
// StackSpace.swift
//
// MIT License
//
// Copyright (c) 2026 Varun Santhanam
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the  Software), to deal
//
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED  AS IS, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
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

@usableFromInline
package enum StackSpace {

    // MARK: - API

    @inlinable
    @inline(__always)
    package static var address: UInt {
        var marker: UInt8 = 0
        return _withUnprotectedUnsafeMutablePointer(to: &marker) { pointer in
            UInt(bitPattern: pointer)
        }
    }

    #if canImport(Darwin)
        package static var limit: UInt {
            guard let key else {
                return measure()
            }
            let cached = UInt(bitPattern: pthread_getspecific(key))
            guard cached == 0 else {
                return cached
            }
            let measured = measure()
            pthread_setspecific(key, UnsafeRawPointer(bitPattern: measured))
            return measured
        }

    #elseif os(Windows)
        package static var limit: UInt {
            var low: ULONG_PTR = 0
            var high: ULONG_PTR = 0
            GetCurrentThreadStackLimits(&low, &high)
            return UInt(low) + reserve(for: UInt(high &- low))
        }

    #else
        package static var limit: UInt {
            0
        }
    #endif

    #if DEBUG
        static var available: UInt? {
            let limit = limit
            let address = address
            guard limit != 0 else {
                return nil
            }
            guard address <= limit else {
                return address - limit
            }
            return limit - address < reserve ? 0 : nil
        }
    #endif

    @inlinable
    @inline(__always)
    package static func isAvailable(
        above limit: UInt
    ) -> Bool {
        limit &- address >= reserve
    }

    @inlinable
    static var reserve: UInt {
        64 * 1024
    }

    // MARK: - Private

    #if canImport(Darwin) || os(Windows)
        private static func reserve(
            for size: UInt
        ) -> UInt {
            min(reserve, max(16 * 1024, size / 8))
        }
    #endif

    #if canImport(Darwin)
        private static let key: pthread_key_t? = {
            var key: pthread_key_t = 0
            return pthread_key_create(&key, nil) == 0 ? key : nil
        }()

        @inline(never)
        private static func measure() -> UInt {
            let thread = pthread_self()
            let size = UInt(pthread_get_stacksize_np(thread))
            return UInt(bitPattern: pthread_get_stackaddr_np(thread)) - size + reserve(for: size)
        }
    #endif

}
