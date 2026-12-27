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
extension Document {

    // MARK: - Values

    @inline(__always)
    func isNull(
        at index: Int
    ) -> Bool {
        nodes[index].kind == Node.null
    }

    @inline(__always)
    func bool(
        at index: Int
    ) -> Bool? {
        let kind = nodes[index].kind
        if kind == Node.true {
            return true
        }
        if kind == Node.false {
            return false
        }
        return nil
    }

    @inline(__always)
    func string(
        at index: Int
    ) -> String? {
        let node = nodes[index]
        guard node.kind == Node.string else {
            return nil
        }
        return tape.checkedString(at: index)
    }

    @inline(__always)
    func integer<T>(
        at index: Int,
        _ type: T.Type
    ) -> T? where T: FixedWidthInteger {
        let node = nodes[index]
        if node.kind == Node.int {
            return T(exactly: node.integer)
        }
        if node.kind == Node.uint {
            return T(exactly: node.magnitude)
        }
        return nil
    }

    @inline(__always)
    func double(
        at index: Int
    ) -> Double? {
        nodes[index].double
    }

    @inline(__always)
    func number<T>(
        at index: Int,
        _ type: T.Type
    ) -> T? where T: JSONNumberInitializable {
        let node = nodes[index]
        guard node.isNumber else {
            return nil
        }
        return try? tape.number(node).convert(into: type)
    }

    @inline(never)
    func value(
        at index: Int
    ) -> JSON {
        let node = nodes[index]
        switch node.kind {
        case Node.null:
            return .null
        case Node.false:
            return .bool(false)
        case Node.true:
            return .bool(true)
        case Node.string:
            return .string(tape.checkedString(at: index))
        case Node.array:
            return .array([])
        case Node.object:
            return .object([:])
        default:
            return .number(tape.number(node))
        }
    }

    // MARK: - Conversions

    @inline(never)
    func convert<T>(
        _ index: Int,
        to type: T.Type,
        at path: @autoclosure () -> [any CodingKey]
    ) throws -> T where T: JSONInitializable {
        let value = value(at: index)
        do {
            return try value.convert()
        } catch {
            let context = DecodingError.Context(
                codingPath: path(),
                debugDescription: "Expected \(type) but found \(value.backingTypeDescription)",
                underlyingError: error
            )
            throw DecodingError.typeMismatch(
                type,
                context
            )
        }
    }

    @inline(never)
    func convertNumber<T>(
        _ index: Int,
        to type: T.Type,
        at path: @autoclosure () -> [any CodingKey]
    ) throws -> T where T: JSONInitializable {
        let value = value(at: index)
        do {
            return try value.convert()
        } catch {
            throw DecodingError.numberMismatch(
                type,
                value: value,
                codingPath: path(),
                underlyingError: error
            )
        }
    }

    @inline(never)
    func convertDouble(
        _ index: Int,
        at path: @autoclosure () -> [any CodingKey]
    ) throws -> Double {
        let value = value(at: index)
        do {
            return try value.decodeDouble(strategy.nonConformingFloatDecodingStrategy)
        } catch {
            throw DecodingError.numberMismatch(
                Double.self,
                value: value,
                codingPath: path(),
                underlyingError: error
            )
        }
    }

    @inline(never)
    func convertFloat(
        _ index: Int,
        at path: @autoclosure () -> [any CodingKey]
    ) throws -> Float {
        let value = value(at: index)
        do {
            return try value.decodeFloat(strategy.nonConformingFloatDecodingStrategy)
        } catch {
            throw DecodingError.numberMismatch(
                Float.self,
                value: value,
                codingPath: path(),
                underlyingError: error
            )
        }
    }

    // MARK: - Primitives

    @inline(__always)
    func decodePrimitive<T>(
        _ type: T.Type,
        at index: Int,
        otherwise decode: () throws -> T
    ) rethrows -> T {
        let node = nodes[index]
        switch node.kind {
        case Node.string:
            if type == String.self {
                return unsafeBitCast(
                    tape.checkedString(at: index),
                    to: type
                )
            }
        case Node.false,
             Node.true:
            if type == Bool.self {
                return unsafeBitCast(
                    node.kind == Node.true,
                    to: type
                )
            }
        case Node.int,
             Node.uint,
             Node.decimal,
             Node.wide:
            if type == Int.self,
               let primitive = integer(at: index, Int.self) ?? number(at: index, Int.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Float.self,
                      let primitive = number(at: index, Float.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Double.self,
                      let primitive = double(at: index) ?? number(at: index, Double.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Int8.self,
                      let primitive = integer(at: index, Int8.self) ?? number(at: index, Int8.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Int16.self,
                      let primitive = integer(at: index, Int16.self) ?? number(at: index, Int16.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Int32.self,
                      let primitive = integer(at: index, Int32.self) ?? number(at: index, Int32.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == Int64.self,
                      let primitive = integer(at: index, Int64.self) ?? number(at: index, Int64.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == UInt.self,
                      let primitive = integer(at: index, UInt.self) ?? number(at: index, UInt.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == UInt8.self,
                      let primitive = integer(at: index, UInt8.self) ?? number(at: index, UInt8.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == UInt16.self,
                      let primitive = integer(at: index, UInt16.self) ?? number(at: index, UInt16.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == UInt32.self,
                      let primitive = integer(at: index, UInt32.self) ?? number(at: index, UInt32.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == UInt64.self,
                      let primitive = integer(at: index, UInt64.self) ?? number(at: index, UInt64.self) {
                return unsafeBitCast(
                    primitive,
                    to: type
                )
            } else if type == JSON.Number.self {
                return unsafeBitCast(
                    tape.number(node),
                    to: type
                )
            } else if MemoryLayout<T>.size == 16,
                      #available(macOS 15.0, macCatalyst 18.0, iOS 18.0, watchOS 11.0, tvOS 18.0, *) {
                if type == Int128.self,
                   let primitive = number(at: index, Int128.self) {
                    return unsafeBitCast(
                        primitive,
                        to: type
                    )
                } else if type == UInt128.self,
                          let primitive = number(at: index, UInt128.self) {
                    return unsafeBitCast(
                        primitive,
                        to: type
                    )
                }
            }
        case Node.array:
            switch ObjectIdentifier(type) {
            case ObjectIdentifier([String].self):
                if let primitives = strings(in: index) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Bool].self):
                if let primitives = primitives(in: index, { node in node.kind == Node.true ? true : node.kind == Node.false ? false : nil }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Double].self):
                if let primitives = primitives(in: index, { node in node.double ?? self.number(node, Double.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Float].self):
                if let primitives = primitives(in: index, { node in self.number(node, Float.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Int].self):
                if let primitives = primitives(in: index, { node in self.integer(node, Int.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Int8].self):
                if let primitives = primitives(in: index, { node in self.integer(node, Int8.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Int16].self):
                if let primitives = primitives(in: index, { node in self.integer(node, Int16.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Int32].self):
                if let primitives = primitives(in: index, { node in self.integer(node, Int32.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([Int64].self):
                if let primitives = primitives(in: index, { node in self.integer(node, Int64.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([UInt].self):
                if let primitives = primitives(in: index, { node in self.integer(node, UInt.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([UInt8].self):
                if let primitives = primitives(in: index, { node in self.integer(node, UInt8.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([UInt16].self):
                if let primitives = primitives(in: index, { node in self.integer(node, UInt16.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([UInt32].self):
                if let primitives = primitives(in: index, { node in self.integer(node, UInt32.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            case ObjectIdentifier([UInt64].self):
                if let primitives = primitives(in: index, { node in self.integer(node, UInt64.self) }) {
                    return unsafeBitCast(
                        primitives,
                        to: type
                    )
                }
            default:
                break
            }
        default:
            break
        }
        return try decode()
    }

    // MARK: - Private

    @inline(__always)
    private func strings(
        in index: Int
    ) -> [String]? {
        let count = nodes[index].length
        let first = index &+ 1
        return try? [String](unsafeUninitializedCapacity: count) { buffer, initialized in
            let target = buffer.baseAddress.unsafelyUnwrapped
            for position in 0..<count {
                guard nodes[first &+ position].kind == Node.string else {
                    initialized = position
                    throw JSON.OperationError.illegalArrayConversion
                }
                (target + position).initialize(to: tape.checkedString(at: first &+ position))
            }
            initialized = count
        }
    }

    @inline(__always)
    private func primitives<Element>(
        in index: Int,
        _ convert: (Node) -> Element?
    ) -> [Element]? {
        let count = nodes[index].length
        let elements = nodes + (index &+ 1)
        return try? [Element](unsafeUninitializedCapacity: count) { buffer, initialized in
            let target = buffer.baseAddress.unsafelyUnwrapped
            for position in 0..<count {
                guard let element = convert(elements[position]) else {
                    initialized = position
                    throw JSON.OperationError.illegalArrayConversion
                }
                (target + position).initialize(to: element)
            }
            initialized = count
        }
    }

    @inline(__always)
    private func integer<T>(
        _ node: Node,
        _ type: T.Type
    ) -> T? where T: FixedWidthInteger & JSONNumberInitializable {
        if node.kind == Node.int {
            return T(exactly: node.integer)
        }
        if node.kind == Node.uint {
            return T(exactly: node.magnitude)
        }
        return number(
            node,
            type
        )
    }

    @inline(__always)
    private func number<T>(
        _ node: Node,
        _ type: T.Type
    ) -> T? where T: JSONNumberInitializable {
        guard node.isNumber else {
            return nil
        }
        return try? tape.number(node).convert(into: type)
    }

}
