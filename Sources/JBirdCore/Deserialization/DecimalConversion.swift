// JBird
// DecimalConversion.swift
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
@inline(__always)
func decimal_to_double(
    _ mantissa: UInt64,
    _ exponent: Int
) -> Double {
    if mantissa == 0 {
        return 0
    }
    if mantissa <= .clingerMaxMantissa {
        if exponent >= -22, exponent <= 22 {
            let value = Double(mantissa)
            return exponent < 0 ? value / ParserTables.powersOfTen[-exponent] : value * ParserTables.powersOfTen[exponent]
        }
        if exponent > 22,
           exponent <= 22 + 19 {
            let scale = ParserTables.integerPowersOfTen[exponent - 22]
            if mantissa <= .clingerMaxMantissa / scale {
                return Double(mantissa * scale) * ParserTables.powersOfTen[22]
            }
        }
    }
    if exponent < ParserTables.smallestPowerOfTen {
        return 0
    }
    if exponent > ParserTables.largestPowerOfTen {
        return .infinity
    }
    return eisel_lemire(mantissa, exponent)
}

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
func eisel_lemire(
    _ mantissa: UInt64,
    _ exponent: Int
) -> Double {
    let leadingZeros = mantissa.leadingZeroBitCount
    let normalized = mantissa << UInt64(leadingZeros)
    let index = (exponent - ParserTables.smallestPowerOfTen) * 2
    var (high, low) = normalized.multipliedFullWidth(by: ParserTables.powersOfFive[index])

    if high & 0x1FF == 0x1FF {
        let second = normalized.multipliedFullWidth(by: ParserTables.powersOfFive[index + 1])
        low = low &+ second.high
        if second.high > low {
            high &+= 1
        }
    }

    let upperBit = high >> 63
    let shift = upperBit + 9
    var binaryMantissa = high >> shift
    var power = ((217_706 * exponent) >> 16) + 63 + Int(upperBit) - leadingZeros + 1023

    if power <= 0 {
        if -power + 1 >= 64 {
            return 0
        }
        binaryMantissa >>= UInt64(-power + 1)
        binaryMantissa += binaryMantissa & 1
        binaryMantissa >>= 1
        power = binaryMantissa < (1 << 52) ? 0 : 1
        return Double(bitPattern: binaryMantissa | (UInt64(power) << 52))
    }

    if low <= 1,
       exponent >= -4,
       exponent <= 23,
       binaryMantissa & 3 == 1,
       (binaryMantissa << shift) == high {
        binaryMantissa &= ~1
    }

    binaryMantissa += binaryMantissa & 1
    binaryMantissa >>= 1

    if binaryMantissa >= (2 << 52) {
        binaryMantissa = 1 << 52
        power += 1
    }
    binaryMantissa &= ~(1 << 52)

    if power >= 2047 {
        return .infinity
    }
    return Double(bitPattern: binaryMantissa | (UInt64(power) << 52))
}

extension UInt64 {

    fileprivate static let clingerMaxMantissa: UInt64 = 1 << 53

}
