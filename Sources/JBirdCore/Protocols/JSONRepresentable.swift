// JBird
// JSONRepresentable.swift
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

/// A type that can convert itself into and out of an external `JSON` representation.
///
/// `JSONRepresentable` is a typealias for the ``JSONConvertible`` and ``JSONInitializable`` protocols.
/// When you use `JSONRepresentable` as a type or a generic constraint, it matches any type that conforms to both protocols.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
public typealias JSONRepresentable = JSONConvertible & JSONInitializable

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON: JSONRepresentable {

    public var jsonValue: JSON {
        self
    }

    public init(json: JSON) throws {
        self = json
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Bool: JSONRepresentable {

    public var jsonValue: JSON {
        .bool(self)
    }

    public init(json: JSON) throws {
        self = try json.boolValue
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON.Number: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Double: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt8: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt16: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt32: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt64: JSONRepresentable {}

@available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
extension UInt128: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int8: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int16: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int32: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int64: JSONRepresentable {}

@available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
extension Int128: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Float: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Decimal: JSONRepresentable {}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String: JSONRepresentable {

    public var jsonValue: JSON {
        .string(self)
    }

    public init(json: JSON) throws {
        self = try json.stringValue
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Substring: JSONRepresentable {

    public var jsonValue: JSON {
        .string(String(self))
    }

    public init(json: JSON) throws {
        self = try Substring(json.stringValue)
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String.UTF8View: JSONRepresentable {

    public var jsonValue: JSON {
        .string(String(self))
    }

    public init(json: JSON) throws {
        self = try json.stringValue.utf8
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String.UTF16View: JSONRepresentable {

    public var jsonValue: JSON {
        .string(String(self))
    }

    public init(json: JSON) throws {
        self = try json.stringValue.utf16
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension URL: JSONRepresentable {

    public var jsonValue: JSON {
        JSON(absoluteString)
    }

    public init(json: JSON) throws {
        let str = try json.stringValue
        guard let url = URL(string: str) else {
            throw JSON.OperationError.urlDecodingFailure(str)
        }
        self = url
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UUID: JSONRepresentable {

    public var jsonValue: JSON {
        JSON(uuidString)
    }

    public init(json: JSON) throws {
        let string = try json.convert(into: String.self)
        guard let uuid = UUID(uuidString: string) else {
            throw JSON.OperationError.uuidDecodingFailure(string)
        }
        self = uuid
    }

}
