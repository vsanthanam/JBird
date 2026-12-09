// JBird
// NumberScanner.swift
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

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON.Number {

    struct Lexeme {
        let isNegative: Bool
        let isInteger: Bool
        let integer: Range<Int>
        let fraction: Range<Int>
        let exponent: Int64
    }

    struct Exact: Equatable {

        init(
            isNegative: Bool,
            magnitude: UInt64,
            exponent: Int64
        ) {
            var magnitude = magnitude
            var exponent = exponent
            if magnitude == 0 {
                exponent = 0
            } else {
                while magnitude % 10 == 0 {
                    magnitude /= 10
                    exponent += 1
                }
            }
            self.isNegative = isNegative
            significand = .small(magnitude)
            self.exponent = exponent
        }

        init(
            lexeme: Lexeme,
            bytes: UnsafeBufferPointer<UInt8>
        ) {
            var digits = [UInt8]()
            digits.reserveCapacity(lexeme.integer.count + lexeme.fraction.count)
            for index in lexeme.integer where unsafe !digits.isEmpty || bytes[index] != .digitZero {
                unsafe digits.append(bytes[index])
            }
            for index in lexeme.fraction where unsafe !digits.isEmpty || bytes[index] != .digitZero {
                unsafe digits.append(bytes[index])
            }
            var exponent = lexeme.exponent - Int64(lexeme.fraction.count)
            while digits.last == .digitZero {
                digits.removeLast()
                exponent += 1
            }
            isNegative = lexeme.isNegative
            if digits.isEmpty {
                significand = .small(0)
                self.exponent = 0
            } else if let magnitude = UInt64(digits: digits) {
                significand = .small(magnitude)
                self.exponent = exponent
            } else {
                significand = .large(digits)
                self.exponent = exponent
            }
        }

        enum Significand: Equatable {
            case small(UInt64)
            case large([UInt8])
        }

        let isNegative: Bool
        let significand: Significand
        let exponent: Int64

        var isZero: Bool {
            significand == .small(0)
        }

        var nearestDouble: Double {
            let magnitude: Double
            switch significand {
            case let .small(value):
                if value == 0 || exponent < -400 {
                    magnitude = 0
                } else if exponent > 400 {
                    magnitude = .infinity
                } else {
                    magnitude = decimal_to_double(value, Int(exponent))
                }
            case let .large(digits):
                let scientificExponent = exponent.addingReportingOverflow(Int64(digits.count))
                if scientificExponent.overflow || scientificExponent.partialValue > 400 {
                    magnitude = .infinity
                } else if scientificExponent.partialValue < -400 {
                    magnitude = 0
                } else {
                    magnitude = Double(
                        String(
                            decoding: digits,
                            as: UTF8.self
                        ) + "e\(exponent)"
                    ) ?? .infinity
                }
            }
            return isNegative ? -magnitude : magnitude
        }

        func integer<T>(
            _ type: T.Type = T.self
        ) -> T? where T: FixedWidthInteger {
            if isZero {
                return 0
            }
            guard exponent >= 0,
                  exponent <= T.bitWidth,
                  !isNegative || T.isSigned else {
                return nil
            }
            var result: T
            switch significand {
            case let .small(value):
                if !isNegative {
                    guard let value = T(exactly: value) else {
                        return nil
                    }
                    result = value
                } else if let value = T(exactly: value) {
                    result = 0 - value
                } else if T.min.magnitude == value {
                    result = .min
                } else {
                    return nil
                }
            case let .large(digits):
                guard digits.count <= T.bitWidth else {
                    return nil
                }
                result = 0
                for digit in digits {
                    let scaled = result.multipliedReportingOverflow(by: 10)
                    let digit = T(truncatingIfNeeded: digit &- .digitZero)
                    let next = isNegative ? scaled.partialValue.subtractingReportingOverflow(digit) : scaled.partialValue.addingReportingOverflow(digit)
                    guard !scaled.overflow,
                          !next.overflow else {
                        return nil
                    }
                    result = next.partialValue
                }
            }
            for _ in 0..<exponent {
                let scaled = result.multipliedReportingOverflow(by: 10)
                guard !scaled.overflow else {
                    return nil
                }
                result = scaled.partialValue
            }
            return result
        }

        static func == (
            lhs: Exact,
            rhs: Exact
        ) -> Bool {
            if lhs.isZero || rhs.isZero {
                return lhs.isZero && rhs.isZero
            }
            return lhs.isNegative == rhs.isNegative && lhs.exponent == rhs.exponent && lhs.significand == rhs.significand
        }

    }

    init?(
        token bytes: UnsafeBufferPointer<UInt8>
    ) {
        guard let lexeme = unsafe JSON.Number.lexeme(of: bytes) else {
            return nil
        }
        if lexeme.isInteger {
            if let magnitude = unsafe UInt64(digits: bytes[lexeme.integer]) {
                if !lexeme.isNegative {
                    self.init(magnitude <= Int64.max.magnitude ? .int(Int64(magnitude)) : .uint(magnitude))
                    return
                }
                if magnitude != 0,
                   magnitude <= Int64.min.magnitude {
                    self.init(.int(Int64(truncatingIfNeeded: 0 &- magnitude)))
                    return
                }
            }
        } else {
            var significand: UInt64 = 0
            var dropped = false
            for index in [lexeme.integer, lexeme.fraction].joined() {
                guard significand < .decimalSignificandLimit else {
                    dropped = true
                    break
                }
                significand = unsafe significand &* 10 &+ UInt64(bytes[index] &- .digitZero)
            }
            if !dropped,
               let exponent = Int32(exactly: lexeme.exponent - Int64(lexeme.fraction.count)) {
                self.init(
                    .decimal(
                        significand: significand,
                        exponent: exponent,
                        isNegative: lexeme.isNegative
                    )
                )
                return
            }
        }
        unsafe self.init(.text(Swift.Array(bytes)))
    }

    var exact: Exact? {
        switch storage {
        case let .int(value):
            return Exact(
                isNegative: value < 0,
                magnitude: value.magnitude,
                exponent: 0
            )
        case let .uint(value):
            return Exact(
                isNegative: false,
                magnitude: value,
                exponent: 0
            )
        case let .decimal(significand, exponent, isNegative):
            return Exact(
                isNegative: isNegative,
                magnitude: significand,
                exponent: Int64(exponent)
            )
        case let .double(value):
            guard value.isFinite else {
                return nil
            }
            let magnitude = value.magnitude
            if magnitude < 9_007_199_254_740_992,
               magnitude.rounded(.towardZero) == magnitude {
                return Exact(
                    isNegative: value.sign == .minus,
                    magnitude: UInt64(magnitude),
                    exponent: 0
                )
            }
            var text = value.description
            return text.withUTF8 { bytes in
                unsafe Exact(
                    lexeme: JSON.Number.lexeme(of: bytes).unsafelyUnwrapped,
                    bytes: bytes
                )
            }
        case let .text(text):
            #if compiler(>=6.4)
                return text.withUnsafeBufferPointer { bytes in
                    unsafe Exact(
                        lexeme: JSON.Number.lexeme(of: bytes).unsafelyUnwrapped,
                        bytes: bytes
                    )
                }
            #else
                return unsafe text.withUnsafeBufferPointer { bytes in
                    unsafe Exact(
                        lexeme: JSON.Number.lexeme(of: bytes).unsafelyUnwrapped,
                        bytes: bytes
                    )
                }
            #endif
        }
    }

    static func lexeme(
        of bytes: UnsafeBufferPointer<UInt8>
    ) -> Lexeme? {
        let count = bytes.count
        var index = 0
        var isNegative = false
        if index < count,
           unsafe bytes[index] == .minus {
            isNegative = true
            index += 1
        }
        let integerStart = index
        guard index < count,
              unsafe bytes[index] &- .digitZero <= 9 else {
            return nil
        }
        if unsafe bytes[index] == .digitZero {
            index += 1
            if index < count,
               unsafe bytes[index] &- .digitZero <= 9 {
                return nil
            }
        } else {
            while index < count,
                  unsafe bytes[index] &- .digitZero <= 9 {
                index += 1
            }
        }
        let integer = integerStart..<index
        var fraction = index..<index
        var isInteger = true
        if index < count,
           unsafe bytes[index] == .decimalPoint {
            isInteger = false
            index += 1
            let fractionStart = index
            while index < count,
                  unsafe bytes[index] &- .digitZero <= 9 {
                index += 1
            }
            guard index > fractionStart else {
                return nil
            }
            fraction = fractionStart..<index
        }
        var exponent: Int64 = 0
        if index < count,
           unsafe bytes[index] | .lowercaseBit == .lowercaseE {
            isInteger = false
            index += 1
            var exponentIsNegative = false
            if index < count,
               unsafe bytes[index] == .plus || bytes[index] == .minus {
                exponentIsNegative = unsafe bytes[index] == .minus
                index += 1
            }
            let exponentStart = index
            while index < count {
                let digit = unsafe bytes[index] &- .digitZero
                guard digit <= 9 else {
                    break
                }
                let scaled = exponent.multipliedReportingOverflow(by: 10)
                let next = exponentIsNegative ? scaled.partialValue.subtractingReportingOverflow(Int64(digit)) : scaled.partialValue.addingReportingOverflow(Int64(digit))
                guard !scaled.overflow,
                      !next.overflow else {
                    return nil
                }
                exponent = next.partialValue
                index += 1
            }
            guard index > exponentStart else {
                return nil
            }
        }
        guard index == count,
              !exponent.subtractingReportingOverflow(Int64(fraction.count)).overflow,
              !exponent.addingReportingOverflow(Int64(integer.count)).overflow else {
            return nil
        }
        return Lexeme(
            isNegative: isNegative,
            isInteger: isInteger,
            integer: integer,
            fraction: fraction,
            exponent: exponent
        )
    }

}

extension UInt64 {

    static let decimalSignificandLimit: UInt64 = 1_000_000_000_000_000_000

    fileprivate init?(
        digits: some Collection<UInt8>
    ) {
        var value: UInt64 = 0
        for digit in digits {
            let scaled = value.multipliedReportingOverflow(by: 10)
            let next = scaled.partialValue.addingReportingOverflow(UInt64(digit &- .digitZero))
            guard !scaled.overflow,
                  !next.overflow else {
                return nil
            }
            value = next.partialValue
        }
        self = value
    }

}

extension UInt8 {
    static let minus: UInt8 = 0x2D
    static let plus: UInt8 = 0x2B
    static let decimalPoint: UInt8 = 0x2E
    static let digitZero: UInt8 = 0x30
    static let lowercaseE: UInt8 = 0x65
    static let lowercaseBit: UInt8 = 0x20
}
