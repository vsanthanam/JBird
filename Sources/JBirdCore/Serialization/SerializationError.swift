// JBird
// SerializationError.swift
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

    /// An error thrown when serializing ``JSON`` into a Swift string or UTF-8 encoded byte buffer
    public enum SerializationError: Error, Equatable, Sendable, CustomStringConvertible {

        // MARK: - API

        /// Thrown when serializing an invalid floating point value, e.g. infinity
        case invalidFloat

        /// Thrown when attempting to serialize a leaf JSON fragment without options that allow it
        case illegalFragment

        /// Thrown when the JSON value exceeds the maximum allowed nesting depth, or when a value is nested too deeply for the stack space left on the current thread.
        /// By default, the depth limit is set for you automatically based on a heuristic applied to the system profile
        ///
        /// See ``JSON/withRecursionDepthLimit(_:operation:)-8riei`` or ``JSON/withRecursionDepthLimit(_:operation:)-9u6jf`` for more information.
        case depthLimitExceeded

        // MARK: - CustomStringConvertible

        /// A human-readable description of the error.
        public var description: String {
            switch self {
            case .invalidFloat:
                "Invalid floating point value"
            case .illegalFragment:
                "Attempted to serialize a JSON fragment without required `fragmentsAllowed` option"
            case .depthLimitExceeded:
                "Depth limit exceeded"
            }
        }

    }

}
