// JBird
// NumberWriter.swift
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

package enum NumberWriter {

    // MARK: - API

    package static let capacity = 40

    package static func write(
        _ value: UInt64,
        to buffer: UnsafeMutablePointer<UInt8>
    ) -> Int {
        digitPairs.withUnsafeBufferPointer { pairs in
            digits(
                of: value,
                to: buffer,
                pairs: pairs.baseAddress.unsafelyUnwrapped
            )
        }
    }

    package static func write(
        _ value: Int64,
        to buffer: UnsafeMutablePointer<UInt8>
    ) -> Int {
        digitPairs.withUnsafeBufferPointer { pairs in
            digits(
                of: value,
                to: buffer,
                pairs: pairs.baseAddress.unsafelyUnwrapped
            )
        }
    }

    package static func write(
        _ value: Double,
        to buffer: UnsafeMutablePointer<UInt8>
    ) -> Int {
        ParserTables.powersOfFive.withUnsafeBufferPointer { powers in
            digitPairs.withUnsafeBufferPointer { pairs in
                write(
                    value.bitPattern,
                    to: buffer,
                    powers: powers.baseAddress.unsafelyUnwrapped,
                    pairs: pairs.baseAddress.unsafelyUnwrapped
                )
            }
        }
    }

    package static func write(
        _ values: UnsafeBufferPointer<UInt64>,
        to buffer: UnsafeMutablePointer<UInt8>
    ) -> Int {
        digitPairs.withUnsafeBufferPointer { pairs in
            let pairs = pairs.baseAddress.unsafelyUnwrapped
            var cursor = buffer
            for value in values {
                cursor += digits(
                    of: value,
                    to: cursor,
                    pairs: pairs
                )
                cursor.pointee = .comma
                cursor += 1
            }
            return cursor - buffer
        }
    }

    package static func write(
        _ values: UnsafeBufferPointer<Int64>,
        to buffer: UnsafeMutablePointer<UInt8>
    ) -> Int {
        digitPairs.withUnsafeBufferPointer { pairs in
            let pairs = pairs.baseAddress.unsafelyUnwrapped
            var cursor = buffer
            for value in values {
                cursor += digits(
                    of: value,
                    to: cursor,
                    pairs: pairs
                )
                cursor.pointee = .comma
                cursor += 1
            }
            return cursor - buffer
        }
    }

    package static func write(
        _ values: UnsafeBufferPointer<Double>,
        to buffer: UnsafeMutablePointer<UInt8>
    ) -> Int {
        ParserTables.powersOfFive.withUnsafeBufferPointer { powers in
            digitPairs.withUnsafeBufferPointer { pairs in
                let powers = powers.baseAddress.unsafelyUnwrapped
                let pairs = pairs.baseAddress.unsafelyUnwrapped
                return values.withMemoryRebound(to: UInt64.self) { values in
                    var cursor = buffer
                    for bits in values {
                        cursor += write(
                            bits,
                            to: cursor,
                            powers: powers,
                            pairs: pairs
                        )
                        cursor.pointee = .comma
                        cursor += 1
                    }
                    return cursor - buffer
                }
            }
        }
    }

    // MARK: - Private

    private static let zeros: UInt64 = 0x3030_3030_3030_3030

    @inline(__always)
    private static func digits(
        of value: UInt64,
        to buffer: UnsafeMutablePointer<UInt8>,
        pairs: UnsafePointer<UInt16>
    ) -> Int {
        if value < 10000 {
            let value = UInt32(truncatingIfNeeded: value)
            let high = (value &* 5243) &>> 19
            let low = value &- high &* 100
            let word = UInt32(pairs[Int(high)]) | UInt32(pairs[Int(low)]) &<< 16
            let skipped = Swift.min(word.trailingZeroBitCount &>> 3, 3)
            UnsafeMutableRawPointer(buffer).storeBytes(
                of: ((word | 0x3030_3030) &>> UInt32(truncatingIfNeeded: skipped &<< 3)).littleEndian,
                as: UInt32.self
            )
            return 4 &- skipped
        }
        if value < 100_000_000 {
            return write(
                leading: UInt32(truncatingIfNeeded: value),
                to: buffer
            )
        }
        if value < 10_000_000_000_000_000 {
            let high = value / 100_000_000
            let low = value &- high &* 100_000_000
            let count = write(
                leading: UInt32(truncatingIfNeeded: high),
                to: buffer
            )
            store(
                digits(UInt32(truncatingIfNeeded: low)) | zeros,
                to: buffer + count
            )
            return count &+ 8
        }
        let high = value / 10_000_000_000_000_000
        let rest = value &- high &* 10_000_000_000_000_000
        let middle = rest / 100_000_000
        let low = rest &- middle &* 100_000_000
        let count = write(
            leading: UInt32(truncatingIfNeeded: high),
            to: buffer
        )
        store(
            digits(UInt32(truncatingIfNeeded: middle)) | zeros,
            to: buffer + count
        )
        store(
            digits(UInt32(truncatingIfNeeded: low)) | zeros,
            to: buffer + count + 8
        )
        return count &+ 16
    }

    @inline(__always)
    private static func digits(
        of value: Int64,
        to buffer: UnsafeMutablePointer<UInt8>,
        pairs: UnsafePointer<UInt16>
    ) -> Int {
        buffer.pointee = .minus
        let sign = Int(truncatingIfNeeded: UInt64(bitPattern: value) >> 63)
        return sign &+ digits(
            of: value.magnitude,
            to: buffer + sign,
            pairs: pairs
        )
    }

    @inline(__always)
    private static func store(
        _ word: UInt64,
        to buffer: UnsafeMutablePointer<UInt8>
    ) {
        UnsafeMutableRawPointer(buffer).storeBytes(
            of: word.littleEndian,
            as: UInt64.self
        )
    }

    @inline(__always)
    private static func digits(
        _ value: UInt32
    ) -> UInt64 {
        let high = UInt64(value / 10000)
        let low = UInt64(value % 10000)
        let merged = high | low << 32
        let top = (merged &* 10486) >> 20 & 0x0000_007F_0000_007F
        let bottom = merged &- 100 &* top
        let hundreds = bottom << 16 &+ top
        let tens = (hundreds &* 103) >> 10 & 0x000F_000F_000F_000F
        return tens &+ (hundreds &- 10 &* tens) << 8
    }

    @inline(__always)
    private static func write(
        leading value: UInt32,
        to buffer: UnsafeMutablePointer<UInt8>
    ) -> Int {
        let word = digits(value)
        let skipped = Swift.min(word.trailingZeroBitCount >> 3, 7)
        store(
            (word | zeros) &>> UInt64(truncatingIfNeeded: skipped << 3),
            to: buffer
        )
        return 8 &- skipped
    }

    @inline(__always)
    private static func write(
        _ bits: UInt64,
        to buffer: UnsafeMutablePointer<UInt8>,
        powers: UnsafePointer<UInt64>,
        pairs: UnsafePointer<UInt16>
    ) -> Int {
        let magnitude = bits & 0x7FFF_FFFF_FFFF_FFFF
        buffer.pointee = .minus
        let start = buffer + Int(truncatingIfNeeded: bits >> 63)
        let biased = Int(truncatingIfNeeded: magnitude >> 52)
        guard biased >= .smallestBiasedExponent else {
            if magnitude == 0 {
                start.pointee = .digitZero
                return start - buffer &+ 1
            }
            return describe(
                Double(bitPattern: bits),
                to: buffer
            )
        }
        let fraction = bits & 0x000F_FFFF_FFFF_FFFF
        let significand = fraction | 0x0010_0000_0000_0000
        let exponent = biased &- 1075
        if UInt(bitPattern: 0 &- exponent) <= 52,
           significand.trailingZeroBitCount >= 0 &- exponent {
            let count = digits(
                of: significand &>> UInt64(truncatingIfNeeded: 0 &- exponent),
                to: start,
                pairs: pairs
            )
            return start - buffer &+ count
        }
        var scale = (exponent &* 315_653) >> 20
        let shift = exponent &+ ((0 &- scale) &* 217_707) >> 16
        let index = (0 &- scale &- ParserTables.smallestPowerOfTen) &* 2
        let high = powers[index]
        let low = powers[index &+ 1] &- (UInt(bitPattern: scale &- 1) < 27 ? 1 : 0)
        let scaled = significand &<< UInt64(truncatingIfNeeded: shift &+ 1)
        let upper = scaled.multipliedFullWidth(by: high)
        let sum = upper.low.addingReportingOverflow(scaled.multipliedFullWidth(by: low).high)
        let integer = upper.high &+ (sum.overflow ? 1 : 0)
        let remainder = sum.partialValue
        let tenth = integer / 10
        let unit = integer &- tenth &* 10
        let position = unit &<< 60 | remainder &>> 4
        let half = high &>> UInt64(truncatingIfNeeded: 4 &- shift)
        let limit: UInt64 = 10 << 60
        let reach = position &+ half
        let trimmed = tenth &* 10 &+ (reach >= limit ? 10 : 0)
        let nearest = integer &+ (remainder > 1 << 63 ? 1 : 0)
        var decimal = reach >= limit || half > position ? trimmed : nearest
        if fraction == 0 || remainder == 1 << 63 || half == position || limit &- reach <= 1 {
            (decimal, scale) = shortest(
                significand,
                exponent,
                isRegular: fraction != 0,
                powers: powers
            )
        }
        let length = decimal >= 10_000_000_000_000_000 ? 17 : 16
        let scientific = scale &+ length &- 1
        let lead = decimal / 10_000_000_000_000_000
        let second = decimal / 100_000_000_000_000
        let third = decimal / 1_000_000_000_000
        let fourth = decimal / 10_000_000_000
        let fifth = decimal / 100_000_000
        let sixth = decimal / 1_000_000
        let seventh = decimal / 10000
        let eighth = decimal / 100
        let highDigits = UInt64(pairs[Int(truncatingIfNeeded: second &- lead &* 100)])
            | UInt64(pairs[Int(truncatingIfNeeded: third &- second &* 100)]) &<< 16
            | UInt64(pairs[Int(truncatingIfNeeded: fourth &- third &* 100)]) &<< 32
            | UInt64(pairs[Int(truncatingIfNeeded: fifth &- fourth &* 100)]) &<< 48
        let lowDigits = UInt64(pairs[Int(truncatingIfNeeded: sixth &- fifth &* 100)])
            | UInt64(pairs[Int(truncatingIfNeeded: seventh &- sixth &* 100)]) &<< 16
            | UInt64(pairs[Int(truncatingIfNeeded: eighth &- seventh &* 100)]) &<< 32
            | UInt64(pairs[Int(truncatingIfNeeded: decimal &- eighth &* 100)]) &<< 48
        let isShort: UInt64 = lowDigits == 0 ? 1 : 0
        let significant = lowDigits | highDigits & (0 &- isShort)
        let trailing = significant.leadingZeroBitCount &>> 3 &+ Int(truncatingIfNeeded: isShort &<< 3)
        let count = length &- trailing
        if scientific < -4 || magnitude > 0x4340_0000_0000_0000 {
            let first = start + 1
            start.pointee = .digitZero &+ UInt8(truncatingIfNeeded: length == 17 ? lead : highDigits)
            store(
                highDigits | zeros,
                to: first + (length &- 16)
            )
            store(
                lowDigits | zeros,
                to: first + (length &- 8)
            )
            first.pointee = .decimalPoint
            var end = start + count + (count > 1 ? 1 : 0)
            end.pointee = .lowercaseE
            end[1] = scientific < 0 ? .minus : .plus
            end += 2
            var power = scientific.magnitude
            if power >= 100 {
                let hundreds = power / 100
                end.pointee = .digitZero &+ UInt8(truncatingIfNeeded: hundreds)
                end += 1
                power &-= hundreds &* 100
            }
            let tens = power / 10
            end.pointee = .digitZero &+ UInt8(truncatingIfNeeded: tens)
            end[1] = .digitZero &+ UInt8(truncatingIfNeeded: power &- tens &* 10)
            return end - buffer &+ 2
        }
        if scientific < 0 {
            store(
                0x3030_3030_3030_2E30,
                to: start
            )
            let first = start + (1 &- scientific)
            first.pointee = .digitZero &+ UInt8(truncatingIfNeeded: lead)
            store(
                highDigits | zeros,
                to: first + (length &- 16)
            )
            store(
                lowDigits | zeros,
                to: first + (length &- 8)
            )
            return first - buffer &+ count
        }
        start.pointee = .digitZero &+ UInt8(truncatingIfNeeded: lead)
        store(
            highDigits | zeros,
            to: start + (length &- 16)
        )
        store(
            lowDigits | zeros,
            to: start + (length &- 8)
        )
        let whole = scientific &+ 1
        guard count > whole else {
            return start - buffer &+ whole
        }
        let point = UnsafeMutableRawPointer(start + whole)
        let head = point.loadUnaligned(as: UInt64.self)
        let tail = (point + 8).loadUnaligned(as: UInt64.self)
        (point + 1).storeBytes(
            of: head,
            as: UInt64.self
        )
        (point + 9).storeBytes(
            of: tail,
            as: UInt64.self
        )
        start[whole] = .decimalPoint
        return start - buffer &+ count &+ 1
    }

    @inline(never)
    private static func shortest(
        _ significand: UInt64,
        _ exponent: Int,
        isRegular: Bool,
        powers: UnsafePointer<UInt64>
    ) -> (UInt64, Int) {
        let isIrregular = !isRegular
        let scale = (exponent &* 315_653 &- (isIrregular ? 131_237 : 0)) >> 20
        let shift = UInt64(truncatingIfNeeded: exponent &+ ((0 &- scale) &* 217_707) >> 16 &+ 1)
        let index = (0 &- scale &- ParserTables.smallestPowerOfTen) &* 2
        let high = powers[index]
        let low = powers[index &+ 1] &+ (UInt(bitPattern: scale &- 1) < 27 ? 0 : 1)
        let odd = significand & 1
        let below = roundedToOdd(
            (4 &* significand &- 2 &+ (isIrregular ? 1 : 0)) &<< shift,
            high,
            low
        ) &+ odd
        let value = roundedToOdd(
            (4 &* significand) &<< shift,
            high,
            low
        )
        let above = roundedToOdd(
            (4 &* significand &+ 2) &<< shift,
            high,
            low
        ) &- odd
        let integer = value >> 2
        if integer >= 10 {
            let tens = integer / 10
            let isDownInside = below <= 40 &* tens
            let isUpInside = above >= 40 &* tens &+ 40
            if isDownInside != isUpInside {
                return (tens &* 10 &+ (isUpInside ? 10 : 0), scale)
            }
        }
        let isDownInside = below <= 4 &* integer
        let isUpInside = above >= 4 &* integer &+ 4
        if isDownInside != isUpInside {
            return (integer &+ (isUpInside ? 1 : 0), scale)
        }
        let middle = 4 &* integer &+ 2
        let roundsUp = value > middle || value == middle && integer & 1 != 0
        return (integer &+ (roundsUp ? 1 : 0), scale)
    }

    @inline(__always)
    private static func roundedToOdd(
        _ value: UInt64,
        _ high: UInt64,
        _ low: UInt64
    ) -> UInt64 {
        let lower = value.multipliedFullWidth(by: low)
        let upper = value.multipliedFullWidth(by: high)
        let sum = upper.low.addingReportingOverflow(lower.high)
        let integer = upper.high &+ (sum.overflow ? 1 : 0)
        return integer | (sum.partialValue > 1 ? 1 : 0)
    }

    private static let digitPairs: [UInt16] = [
        0x0000, 0x0100, 0x0200, 0x0300, 0x0400, 0x0500, 0x0600, 0x0700, 0x0800, 0x0900,
        0x0001, 0x0101, 0x0201, 0x0301, 0x0401, 0x0501, 0x0601, 0x0701, 0x0801, 0x0901,
        0x0002, 0x0102, 0x0202, 0x0302, 0x0402, 0x0502, 0x0602, 0x0702, 0x0802, 0x0902,
        0x0003, 0x0103, 0x0203, 0x0303, 0x0403, 0x0503, 0x0603, 0x0703, 0x0803, 0x0903,
        0x0004, 0x0104, 0x0204, 0x0304, 0x0404, 0x0504, 0x0604, 0x0704, 0x0804, 0x0904,
        0x0005, 0x0105, 0x0205, 0x0305, 0x0405, 0x0505, 0x0605, 0x0705, 0x0805, 0x0905,
        0x0006, 0x0106, 0x0206, 0x0306, 0x0406, 0x0506, 0x0606, 0x0706, 0x0806, 0x0906,
        0x0007, 0x0107, 0x0207, 0x0307, 0x0407, 0x0507, 0x0607, 0x0707, 0x0807, 0x0907,
        0x0008, 0x0108, 0x0208, 0x0308, 0x0408, 0x0508, 0x0608, 0x0708, 0x0808, 0x0908,
        0x0009, 0x0109, 0x0209, 0x0309, 0x0409, 0x0509, 0x0609, 0x0709, 0x0809, 0x0909
    ]

    @inline(never)
    private static func describe(
        _ value: Double,
        to buffer: UnsafeMutablePointer<UInt8>
    ) -> Int {
        var text = value.description
        return text.withUTF8 { utf8 in
            var count = utf8.count
            if count > 2,
               utf8[count - 2] == .decimalPoint,
               utf8[count - 1] == .digitZero {
                count -= 2
            }
            buffer.update(
                from: utf8.baseAddress.unsafelyUnwrapped,
                count: count
            )
            return count
        }
    }

}

extension Int {

    fileprivate static let smallestBiasedExponent = 53

}

extension UInt8 {

    fileprivate static let comma: UInt8 = 0x2C

}
