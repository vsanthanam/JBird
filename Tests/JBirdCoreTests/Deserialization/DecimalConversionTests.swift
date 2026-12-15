// JBird
// DecimalConversionTests.swift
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

import Foundation
@testable import JBirdCore
import Testing

@Suite("Decimal Conversion Tests")
struct DecimalConversionTests {

    static func expected(
        _ mantissa: UInt64,
        _ exponent: Int
    ) throws -> Double {
        try #require(Double("\(mantissa)e\(exponent)"))
    }

    @Test(
        "Known Rounding Cases Match The Standard Library",
        arguments: [
            (0, 0),
            (0, 400),
            (1, 0),
            (1, 22),
            (1, 23),
            (1, -22),
            (1, -23),
            (9_007_199_254_740_992, 0),
            (9_007_199_254_740_993, 0),
            (9_007_199_254_740_993, 1),
            (90_071_992_547_409_930, -1),
            (9_007_199_254_740_992, 22),
            (9_007_199_254_740_991, 37),
            (123_456_789, 41),
            (17_976_931_348_623_157, 292),
            (17_976_931_348_623_158, 292),
            (17_976_931_348_623_159, 292),
            (1, 308),
            (1, 309),
            (18_446_744_073_709_551_615, 289),
            (22_250_738_585_072_012, -324),
            (22_250_738_585_072_013, -324),
            (22_250_738_585_072_011, -324),
            (49_406_564_584_124_654, -340),
            (24_703_282_292_062_328, -340),
            (24_703_282_292_062_327, -340),
            (25, -325),
            (24, -325),
            (5, -324),
            (1, -323),
            (1, -342),
            (1, -343),
            (18_446_744_073_709_551_615, -343),
            (18_446_744_073_709_551_615, -342),
            (18_446_744_073_709_551_615, 0),
            (9_223_372_036_854_775_808, 0),
            (9_223_372_036_854_776_833, 0),
            (1_000_000_000_000_000_000, -18),
            (10_000_000_000_000_000_000, -19),
            (6_929_495_644_600_919, -3),
            (3_873_441_052_600_000_000, -18)
        ] as [(UInt64, Int)]
    )
    func knownCases(mantissa: UInt64, exponent: Int) throws {
        #expect(try decimal_to_double(mantissa, exponent).bitPattern == Self.expected(mantissa, exponent).bitPattern)
    }

    @Test("Random Values Match The Standard Library")
    func random() throws {
        var generator = SystemRandomNumberGenerator()
        for _ in 0..<20000 {
            let mantissa = generator.next() >> UInt64.random(in: 0..<64, using: &generator)
            let exponent = Int.random(in: -360...330, using: &generator)
            let expected = try Self.expected(mantissa, exponent)
            #expect(decimal_to_double(mantissa, exponent).bitPattern == expected.bitPattern, "\(mantissa)e\(exponent)")
        }
    }

    @Test("Random Doubles Are Recovered From Their Shortest Digits")
    func shortestDigits() throws {
        var generator = SystemRandomNumberGenerator()
        for _ in 0..<20000 {
            let double = Double(bitPattern: generator.next()).magnitude
            guard double.isFinite else {
                continue
            }
            let number = try #require(JSON.Number(double.description))
            guard case let .decimal(significand, exponent, _) = number.storage else {
                Issue.record("\(double) is not stored as a decimal")
                continue
            }
            #expect(decimal_to_double(significand, Int(exponent)).bitPattern == double.bitPattern, "\(double)")
        }
    }

}
