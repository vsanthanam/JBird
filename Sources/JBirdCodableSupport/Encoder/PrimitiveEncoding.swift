// JBird
// PrimitiveEncoding.swift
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

import JBirdCore

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON {

    @inline(__always)
    static func encodePrimitive<T>(
        _ value: T,
        otherwise encode: () throws -> JSON
    ) rethrows -> JSON {
        switch ObjectIdentifier(T.self) {
        case ObjectIdentifier(String.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: String.self
                )
            )
        case ObjectIdentifier(Bool.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: Bool.self
                )
            )
        case ObjectIdentifier(Double.self):
            let double = unsafeBitCast(
                value,
                to: Double.self
            )
            if double.isFinite {
                return JSON(double)
            }
        case ObjectIdentifier(Float.self):
            let float = unsafeBitCast(
                value,
                to: Float.self
            )
            if float.isFinite {
                return JSON(float)
            }
        case ObjectIdentifier(Int.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: Int.self
                )
            )
        case ObjectIdentifier(Int8.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: Int8.self
                )
            )
        case ObjectIdentifier(Int16.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: Int16.self
                )
            )
        case ObjectIdentifier(Int32.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: Int32.self
                )
            )
        case ObjectIdentifier(Int64.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: Int64.self
                )
            )
        case ObjectIdentifier(UInt.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: UInt.self
                )
            )
        case ObjectIdentifier(UInt8.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: UInt8.self
                )
            )
        case ObjectIdentifier(UInt16.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: UInt16.self
                )
            )
        case ObjectIdentifier(UInt32.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: UInt32.self
                )
            )
        case ObjectIdentifier(UInt64.self):
            return JSON(
                unsafeBitCast(
                    value,
                    to: UInt64.self
                )
            )
        case ObjectIdentifier(JSON.Number.self):
            let number = unsafeBitCast(
                value,
                to: JSON.Number.self
            )
            if !number.isNonConformingFloatingPointValue {
                return .number(number)
            }
        case ObjectIdentifier([String].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [String].self
                )
            )
        case ObjectIdentifier([Bool].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [Bool].self
                )
            )
        case ObjectIdentifier([Double].self):
            let doubles = unsafeBitCast(
                value,
                to: [Double].self
            )
            if doubles.allSatisfy(\.isFinite) {
                return JSON.primitives(in: doubles)
            }
        case ObjectIdentifier([Float].self):
            let floats = unsafeBitCast(
                value,
                to: [Float].self
            )
            if floats.allSatisfy(\.isFinite) {
                return JSON.primitives(in: floats)
            }
        case ObjectIdentifier([Int].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [Int].self
                )
            )
        case ObjectIdentifier([Int8].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [Int8].self
                )
            )
        case ObjectIdentifier([Int16].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [Int16].self
                )
            )
        case ObjectIdentifier([Int32].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [Int32].self
                )
            )
        case ObjectIdentifier([Int64].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [Int64].self
                )
            )
        case ObjectIdentifier([UInt].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [UInt].self
                )
            )
        case ObjectIdentifier([UInt8].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [UInt8].self
                )
            )
        case ObjectIdentifier([UInt16].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [UInt16].self
                )
            )
        case ObjectIdentifier([UInt32].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [UInt32].self
                )
            )
        case ObjectIdentifier([UInt64].self):
            return JSON.primitives(
                in: unsafeBitCast(
                    value,
                    to: [UInt64].self
                )
            )
        default:
            if MemoryLayout<T>.size == 16,
               MemoryLayout<T>.alignment == 16,
               #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *) {
                if T.self == Int128.self {
                    return JSON(
                        unsafeBitCast(
                            value,
                            to: Int128.self
                        )
                    )
                } else if T.self == UInt128.self {
                    return JSON(
                        unsafeBitCast(
                            value,
                            to: UInt128.self
                        )
                    )
                }
            }
        }
        return try encode()
    }

    private static func primitives<Element>(
        in array: [Element]
    ) -> JSON where Element: JSONConvertible {
        var values = JSON.Array()
        values.reserveCapacity(array.count)
        for element in array {
            values.append(JSON(element))
        }
        return .array(values)
    }

}
