// JBird
// CompatibilityMutex.swift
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
import Synchronization

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
@safe
struct CompatibilityMutex<Value>: ~Copyable where Value: ~Copyable {

    init(
        _ initialValue: consuming sending Value
    ) {
        if #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *) {
            let pointer = UnsafeMutablePointer<Mutex<Value>>.allocate(capacity: 1)
            unsafe pointer.initialize(to: Mutex(initialValue))
            unsafe storage = UnsafeMutableRawPointer(pointer)
            usesMutex = true
        } else {
            let pointer = UnsafeMutablePointer<LockBox>.allocate(capacity: 1)
            unsafe pointer.initialize(to: LockBox(value: initialValue))
            unsafe storage = UnsafeMutableRawPointer(pointer)
            usesMutex = false
        }
    }

    // Swift 6.2 toolchains on non-Apple platforms have slightly different region isolation rules that do not properly forward `sending` from the `inout`.
    // Swift 6.2.4 in Xcode fixes this, and Swift 6.3 fixes it for non-Apple platforms, too.
    // The body of these two functions are identical, save for this requirement.
    // We will drop this when we drop support for Swift 6.2.x
    #if compiler(>=6.3)
        borrowing func withLock<Result, Failure>(
            _ body: (inout sending Value) throws(Failure) -> sending Result
        ) throws(Failure) -> sending Result where Result: ~Copyable, Failure: Error {
            if usesMutex, #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *) {
                let pointer = unsafe storage.assumingMemoryBound(to: Mutex<Value>.self)
                return try unsafe pointer.pointee.withLock { (value: inout sending Value) throws(Failure) -> sending Result in
                    try body(&value)
                }
            } else {
                let pointer = unsafe storage.assumingMemoryBound(to: LockBox.self)
                unsafe pointer.pointee.lock.lock()
                defer {
                    unsafe pointer.pointee.lock.unlock()
                }
                return try unsafe body(&pointer.pointee.value)
            }
        }
    #else
        borrowing func withLock<Result, Failure>(
            _ body: (inout Value) throws(Failure) -> sending Result
        ) throws(Failure) -> sending Result where Result: ~Copyable, Failure: Error {
            if usesMutex, #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *) {
                let pointer = unsafe storage.assumingMemoryBound(to: Mutex<Value>.self)
                return try unsafe pointer.pointee.withLock { (value: inout sending Value) throws(Failure) -> sending Result in
                    try body(&value)
                }
            } else {
                let pointer = unsafe storage.assumingMemoryBound(to: LockBox.self)
                unsafe pointer.pointee.lock.lock()
                defer {
                    unsafe pointer.pointee.lock.unlock()
                }
                return try unsafe body(&pointer.pointee.value)
            }
        }
    #endif

    private struct LockBox: ~Copyable {
        let lock = NSLock()
        var value: Value
    }

    private let storage: UnsafeMutableRawPointer
    private let usesMutex: Bool

    deinit {
        if usesMutex,
           #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *) {
            let pointer = unsafe storage.assumingMemoryBound(to: Mutex<Value>.self)
            // Some Synchronization runtimes mark `Mutex` as trivially destructible, even when its value is not.
            // `deinitialize(count:)` trusts that and skips destroying the value, so on those runtimes, move the mutex out and let it drop instead.
            // On Apple platforms this follows the OS the process runs on, and is fixed in the 27.0 releases.
            // On Windows the runtime ships with the toolchain, and is fixed in Swift 6.4.
            // Linux, WebAssembly, and Android runtimes never had this bug.
            // See https://github.com/vsanthanam/JBird/issues/467
            #if os(macOS) || os(iOS) || os(watchOS) || os(tvOS) || os(visionOS)
                #if compiler(>=6.4)
                    if #available(anyAppleOS 27.0, *) {
                        unsafe pointer.deinitialize(count: 1)
                    } else {
                        _ = unsafe pointer.move()
                    }
                #else
                    if #available(macOS 27.0, macCatalyst 27.0, iOS 27.0, watchOS 27.0, tvOS 27.0, visionOS 27.0, *) {
                        unsafe pointer.deinitialize(count: 1)
                    } else {
                        _ = unsafe pointer.move()
                    }
                #endif
            #elseif os(Windows)
                #if compiler(>=6.4)
                    unsafe pointer.deinitialize(count: 1)
                #else
                    _ = unsafe pointer.move()
                #endif
            #else
                unsafe pointer.deinitialize(count: 1)
            #endif
            unsafe pointer.deallocate()
        } else {
            let pointer = unsafe storage.assumingMemoryBound(to: LockBox.self)
            unsafe pointer.deinitialize(count: 1)
            unsafe pointer.deallocate()
        }
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension CompatibilityMutex: @unchecked Sendable where Value: ~Copyable {}
