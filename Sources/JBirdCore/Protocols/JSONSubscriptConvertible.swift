// JBird
// JSONSubscriptConvertible.swift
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

/// A type that can be converted into a JSON subscript
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
public protocol JSONSubscriptConvertible: ~Copyable, ~Escapable {

    /// The JSON subscript representation of this instance
    var jsonSubscript: JSON.Subscript { get }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String: JSONSubscriptConvertible {

    public var jsonSubscript: JSON.Subscript {
        .key(self)
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Substring: JSONSubscriptConvertible {

    public var jsonSubscript: JSON.Subscript {
        .key(String(self))
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String.UTF8View: JSONSubscriptConvertible {

    public var jsonSubscript: JSON.Subscript {
        .key(String(self))
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String.UTF16View: JSONSubscriptConvertible {

    public var jsonSubscript: JSON.Subscript {
        .key(String(self))
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int: JSONSubscriptConvertible {

    public var jsonSubscript: JSON.Subscript {
        .index(self)
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSONSubscriptConvertible where Self: RawRepresentable, RawValue: JSONSubscriptConvertible {

    public var jsonSubscript: JSON.Subscript {
        rawValue.jsonSubscript
    }

}

#if compiler(>=6.4)
    @available(anyAppleOS 26.0, *)
    extension UTF8Span: JSONSubscriptConvertible {

        public var jsonSubscript: JSON.Subscript {
            .key(String(copying: self))
        }

    }
#else
    @available(macOS 26.0, macCatalyst 26.0, iOS 26.0, watchOS 26.0, tvOS 26.0, visionOS 26.0, *)
    extension UTF8Span: JSONSubscriptConvertible {

        public var jsonSubscript: JSON.Subscript {
            .key(String(copying: self))
        }

    }
#endif
