// JBird
// NumberFormatter.swift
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
extension JSON.Number {

    static func format(
        significand: UInt64,
        exponent: Int32,
        isNegative: Bool,
        truncatingWholeValues: Bool,
        into bytes: inout [UInt8]
    ) {
        if isNegative {
            bytes.append(.minus)
        }
        let exponent = Int64(exponent)
        guard significand != 0 else {
            bytes.append(.digitZero)
            if exponent < -19 {
                bytes.append(.lowercaseE)
                bytes.append(contentsOf: String(exponent).utf8)
            } else if !truncatingWholeValues {
                bytes.append(.decimalPoint)
                bytes.append(contentsOf: repeatElement(.digitZero, count: Swift.max(1, Int(-exponent))))
            }
            return
        }
        let digits = Swift.Array(String(significand).utf8)
        let count = digits.count
        let scientificExponent = exponent + Int64(count) - 1
        guard scientificExponent >= -4,
              scientificExponent < 16 else {
            bytes.append(digits[0])
            if count > 1 {
                bytes.append(.decimalPoint)
                bytes.append(contentsOf: digits[1...])
            }
            bytes.append(.lowercaseE)
            bytes.append(scientificExponent < 0 ? .minus : .plus)
            if scientificExponent.magnitude < 10 {
                bytes.append(.digitZero)
            }
            bytes.append(contentsOf: String(scientificExponent.magnitude).utf8)
            return
        }
        let shift = Int(exponent)
        if shift >= 0 {
            bytes.append(contentsOf: digits)
            bytes.append(contentsOf: repeatElement(.digitZero, count: shift))
            if !truncatingWholeValues {
                bytes.append(.decimalPoint)
                bytes.append(.digitZero)
            }
        } else if -shift < count {
            let integer = digits[..<(count + shift)]
            let fraction = digits[(count + shift)...]
            bytes.append(contentsOf: integer)
            if !truncatingWholeValues || fraction.contains(where: { $0 != .digitZero }) {
                bytes.append(.decimalPoint)
                bytes.append(contentsOf: fraction)
            }
        } else {
            bytes.append(.digitZero)
            bytes.append(.decimalPoint)
            bytes.append(contentsOf: repeatElement(.digitZero, count: -shift - count))
            bytes.append(contentsOf: digits)
        }
    }

    static func format(
        text: [UInt8],
        truncatingWholeValues: Bool,
        into bytes: inout [UInt8]
    ) {
        if truncatingWholeValues,
           let point = text.firstIndex(of: .decimalPoint),
           text[(point + 1)...].allSatisfy({ $0 == .digitZero }) {
            bytes.append(contentsOf: text[..<point])
        } else {
            bytes.append(contentsOf: text)
        }
    }

}
