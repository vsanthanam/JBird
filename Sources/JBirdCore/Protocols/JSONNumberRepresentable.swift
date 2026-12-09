// JBird
// JSONNumberRepresentable.swift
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

/// A type that can convert itself into and out of an external `JSON.Number` representation.
///
/// `JSONNumberRepresentable` is a typealias for the ``JSONNumberConvertible`` and ``JSONNumberInitializable`` protocols.
/// When you use `JSONRepresentable` as a type or a generic constraint, it matches any type that conforms to both protocols.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
public typealias JSONNumberRepresentable = JSONNumberConvertible & JSONNumberInitializable

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON.Number: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        self
    }

    public init(jsonNumber: JSON.Number) throws {
        self = jsonNumber
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Double: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(.double(self))
    }

    public init(jsonNumber: JSON.Number) throws {
        switch jsonNumber.storage {
        case let .double(value):
            self = value
        case let .int(value):
            self = Double(value)
        case let .uint(value):
            self = Double(value)
        case let .decimal(significand, _, _):
            let value = jsonNumber.nearestDouble
            guard value.isFinite,
                  value != 0 || significand == 0 else {
                throw JSON.OperationError.illegalFloatConversion
            }
            self = value
        case .text:
            let exact = unsafe jsonNumber.exact.unsafelyUnwrapped
            let value = exact.nearestDouble
            guard value.isFinite,
                  value != 0 || exact.isZero else {
                throw JSON.OperationError.illegalFloatConversion
            }
            self = value
        }
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt8: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt16: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt32: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension UInt64: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
extension UInt128: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int8: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int16: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int32: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Int64: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, visionOS 2.0, *)
extension Int128: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        .init(integer: self)
    }

    public init(jsonNumber: JSON.Number) throws {
        guard let value = jsonNumber.exactInteger(Self.self) else {
            throw JSON.OperationError.illegalIntegerConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Float: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        if isFinite {
            .init(.text(Array(description.utf8)))
        } else {
            .init(.double(Double(self)))
        }
    }

    public init(jsonNumber: JSON.Number) throws {
        let double = try Double(jsonNumber: jsonNumber)
        let float = Float(double)
        guard double.isFinite else {
            self = float
            return
        }
        guard float.isFinite,
              float != 0 || double == 0 else {
            throw JSON.OperationError.illegalFloatConversion
        }
        let nearest = Double(float)
        if nearest != double {
            let neighbor = Double(nearest < double ? float.nextUp : float.nextDown)
            if (double - nearest).magnitude == (neighbor - double).magnitude,
               let exact = Float(jsonNumber.description) {
                self = exact
                return
            }
        }
        self = float
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension Decimal: JSONNumberRepresentable {

    public var jsonNumber: JSON.Number {
        guard let number = JSON.Number(description) else {
            return .nan
        }
        return number.isInteger ? number : .init(.text(Array(description.utf8)))
    }

    public init(jsonNumber: JSON.Number) throws {
        if jsonNumber.isNaN {
            self = .nan
            return
        }
        guard let value = jsonNumber.exact?.decimal else {
            throw JSON.OperationError.illegalFloatConversion
        }
        self = value
    }

}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON.Number.Exact {

    fileprivate var decimal: Decimal? {
        var digits: [UInt8]
        var exponent = exponent
        switch significand {
        case let .small(value):
            digits = Array(String(value).utf8)
        case let .large(value):
            digits = Array(value.prefix(.decimalDigitLimit))
            exponent += Int64(value.count - digits.count)
        }
        if exponent > .decimalExponentLimit,
           exponent - .decimalExponentLimit <= .decimalDigitLimit {
            digits.append(contentsOf: repeatElement(.digitZero, count: Int(exponent - .decimalExponentLimit)))
            exponent = .decimalExponentLimit
        }
        guard exponent.magnitude <= .decimalDigitLimit + .decimalExponentLimit else {
            return nil
        }
        return Decimal(string: "\(isNegative ? "-" : "")\(String(decoding: digits, as: UTF8.self))e\(exponent)")
    }

}

extension Int {

    fileprivate static let decimalDigitLimit = 64

}

extension Int64 {

    fileprivate static let decimalDigitLimit: Int64 = 64
    fileprivate static let decimalExponentLimit: Int64 = 127

}
