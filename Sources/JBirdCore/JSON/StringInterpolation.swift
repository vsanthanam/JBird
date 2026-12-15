// JBird
// StringInterpolation.swift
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

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension String.StringInterpolation {

    /// Interpolates the serialized JSON representation of a value into a string literal.
    ///
    /// Use this interpolation to embed the JSON text of any ``JSONConvertible`` value directly in a string:
    ///
    /// @Snippet(path: "JBird/Snippets/StringInterpolation/InterpolatingJSON", slice: "interpolation")
    ///
    /// The value is serialized as a JSON fragment, so scalars produce their bare JSON form (`42`, `true`,
    /// `null`) and strings are quoted (`"Ada"`). Non-conforming floating-point values are permitted and
    /// serialized as their string forms (`"NaN"`, `"Infinity"`, `"-Infinity"`) rather than trapping. The
    /// recursion depth limit is ignored for the same reason, so interpolating a value that is nested too
    /// deeply can overflow the stack. To control serialization, use
    /// ``appendInterpolation(json:options:)`` instead.
    ///
    /// - Parameter json: The value whose JSON representation is interpolated.
    public mutating func appendInterpolation<T>(
        json: borrowing T
    ) where T: JSONConvertible & ~Copyable & ~Escapable {
        // swiftlint:disable:next force_try
        try! appendInterpolation(
            json: json,
            options: .interpolationDefault
        )
    }

    /// Interpolates the serialized JSON representation of a value into a string literal, using the provided
    /// serialization options.
    ///
    /// Use this interpolation when you need to customize how the value is serialized — for example, to
    /// pretty-print it:
    ///
    /// @Snippet(path: "JBird/Snippets/StringInterpolation/InterpolatingJSON", slice: "interpolation-options")
    ///
    /// Unlike ``appendInterpolation(json:)``, this overload throws rather than allowing non-conforming
    /// floating-point values or ignoring the recursion depth limit by default, so the containing string
    /// literal must be evaluated with `try`.
    ///
    /// - Parameters:
    ///   - json: The value whose JSON representation is interpolated.
    ///   - options: The ``JSON/SerializationOptions`` to use when serializing the value.
    /// - Throws: An error if the value cannot be serialized with the provided options.
    public mutating func appendInterpolation<T>(
        json: borrowing T,
        options: JSON.SerializationOptions
    ) throws where T: JSONConvertible & ~Copyable & ~Escapable {
        let str = try JSON.string(
            from: JSON(json),
            options: options
        )
        appendLiteral(str)
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON.SerializationOptions {

    fileprivate static let interpolationDefault: JSON.SerializationOptions = [
        .allowNonConformingFloatingPointValues,
        .fragmentsAllowed,
        .escapeSpecialCharacters,
        .ignoreRecursionDepthLimit
    ]

}
