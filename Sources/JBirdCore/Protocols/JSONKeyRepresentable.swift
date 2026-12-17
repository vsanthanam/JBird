// JBird
// JSONKeyRepresentable.swift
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

/// A type that can convert itself into and out of an external `JSON.Key` representation.
///
/// `JSONKeyRepresentable` is a typealias for the ``JSONKeyConvertible`` and ``JSONKeyInitializable`` protocols.
/// When you use `JSONRepresentable` as a type or a generic constraint, it matches any type that conforms to both protocols.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
public typealias JSONKeyRepresentable = JSONKeyConvertible & JSONKeyInitializable

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String: JSONKeyRepresentable {

    public var jsonKey: JSON.Key {
        self
    }

    public init(jsonKey: JSON.Key) throws {
        self = jsonKey
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Substring: JSONKeyRepresentable {

    public var jsonKey: JSON.Key {
        String(self)
    }

    public init(jsonKey: JSON.Key) throws {
        self = Substring(jsonKey)
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String.UTF8View: JSONKeyRepresentable {

    public var jsonKey: JSON.Key {
        String(self)
    }

    public init(jsonKey: JSON.Key) throws {
        self = jsonKey.utf8
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String.UTF16View: JSONKeyRepresentable {

    public var jsonKey: JSON.Key {
        String(self)
    }

    public init(jsonKey: JSON.Key) throws {
        self = jsonKey.utf16
    }

}
