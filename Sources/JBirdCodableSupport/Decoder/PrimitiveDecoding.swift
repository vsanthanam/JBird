// JBird
// PrimitiveDecoding.swift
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
    func decodePrimitive<T>(
        _ type: T.Type,
        otherwise decode: () throws -> T
    ) rethrows -> T {
        switch self {
        case let .string(string):
            if type == String.self {
                return unsafeBitCast(
                    string,
                    to: type
                )
            }
        case let .bool(bool):
            if type == Bool.self {
                return unsafeBitCast(
                    bool,
                    to: type
                )
            }
        case let .number(number):
            if type == Int.self,
               let primitive = try? number.convert(into: Int.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Float.self,
                      let primitive = try? number.convert(into: Float.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Double.self,
                      let primitive = try? number.convert(into: Double.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Int8.self,
                      let primitive = try? number.convert(into: Int8.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Int16.self,
                      let primitive = try? number.convert(into: Int16.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Int32.self,
                      let primitive = try? number.convert(into: Int32.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Int64.self,
                      let primitive = try? number.convert(into: Int64.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == UInt.self,
                      let primitive = try? number.convert(into: UInt.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == UInt8.self,
                      let primitive = try? number.convert(into: UInt8.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == UInt16.self,
                      let primitive = try? number.convert(into: UInt16.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == UInt32.self,
                      let primitive = try? number.convert(into: UInt32.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == UInt64.self,
                      let primitive = try? number.convert(into: UInt64.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == JSON.Number.self {
                return unsafeBitCast(
                    number,
                    to: type
                )
            } else if MemoryLayout<T>.size == 16,
                      #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *) {
                if type == Int128.self,
                   let primitive = try? number.convert(into: Int128.self) {
                    return unsafeBitCast(
                        primitive,
                        to: type
                    )
                } else if type == UInt128.self,
                          let primitive = try? number.convert(into: UInt128.self) {
                    return unsafeBitCast(
                        primitive,
                        to: type
                    )
                }
            }
        case let .array(array):
            switch ObjectIdentifier(type) {
            case ObjectIdentifier([String].self):
                if let primitives = JSON.primitives(of: String.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Int].self):
                if let primitives = JSON.primitives(of: Int.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Double].self):
                if let primitives = JSON.primitives(of: Double.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Bool].self):
                if let primitives = JSON.primitives(of: Bool.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Float].self):
                if let primitives = JSON.primitives(of: Float.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Int8].self):
                if let primitives = JSON.primitives(of: Int8.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Int16].self):
                if let primitives = JSON.primitives(of: Int16.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Int32].self):
                if let primitives = JSON.primitives(of: Int32.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Int64].self):
                if let primitives = JSON.primitives(of: Int64.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([UInt].self):
                if let primitives = JSON.primitives(of: UInt.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([UInt8].self):
                if let primitives = JSON.primitives(of: UInt8.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([UInt16].self):
                if let primitives = JSON.primitives(of: UInt16.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([UInt32].self):
                if let primitives = JSON.primitives(of: UInt32.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([UInt64].self):
                if let primitives = JSON.primitives(of: UInt64.self, in: array) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            default:
                break
            }
        case .object, .null:
            break
        @unknown default:
            break
        }
        return try decode()
    }

    private static func primitives<Element>(
        of type: Element.Type,
        in array: JSON.Array
    ) -> [Element]? where Element: JSONInitializable {
        var primitives: [Element] = []
        primitives.reserveCapacity(array.count)
        for value in array {
            guard let primitive = try? value.convert(into: type) else {
                return nil
            }
            primitives.append(primitive)
        }
        return primitives
    }

}
