// JBird
// JSONKeyConvertible.swift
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

/// A type that can convert itself into a `JSON.Key`
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
public protocol JSONKeyConvertible: ~Copyable, ~Escapable {

    /// The `JSON.Key` value representing this instance.
    var jsonKey: JSON.Key { get }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSONKeyConvertible where Self: RawRepresentable, RawValue: JSONKeyConvertible {

    public var jsonKey: JSON.Key {
        JSON.Key(rawValue)
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON.Key {

    @_disfavoredOverload
    public init<T>(
        _ convertible: borrowing T
    ) where T: JSONKeyConvertible & ~Copyable & ~Escapable {
        self = convertible.jsonKey
    }

}

#if compiler(>=6.4)
    @available(anyAppleOS 26.0, *)
    extension UTF8Span: JSONKeyConvertible {

        public var jsonKey: JSON.Key {
            String(copying: self)
        }

    }
#else
    @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
    extension UTF8Span: JSONKeyConvertible {

        public var jsonKey: JSON.Key {
            String(copying: self)
        }

    }
#endif
