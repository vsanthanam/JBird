// JBird
// Constant.swift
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

extension Int {
    static let exponentLimit = 100_000_000
    static let exactDigitLimit = 19
    static let maxShapes = 256
    static let shapeSlots = 512
    static let appendedArrayLimit = 32
    static let initialValueCapacity = 64
    static let initialKeyIDCapacity = 64
    static let initialFrameCapacity = 32
    static let initialSlotCapacity = 64
    static let minimumScratchCapacity = 25
}

extension UInt8 {
    static let quote: UInt8 = 0x22
    static let backslash: UInt8 = 0x5C
    static let leftBrace: UInt8 = 0x7B
    static let rightBrace: UInt8 = 0x7D
    static let leftBracket: UInt8 = 0x5B
    static let rightBracket: UInt8 = 0x5D
    static let comma: UInt8 = 0x2C
    static let colon: UInt8 = 0x3A
    static let slash: UInt8 = 0x2F
    static let digitNine: UInt8 = 0x39
    static let uppercaseA: UInt8 = 0x41
    static let uppercaseF: UInt8 = 0x46
    static let lowercaseA: UInt8 = 0x61
    static let lowercaseB: UInt8 = 0x62
    static let lowercaseF: UInt8 = 0x66
    static let lowercaseN: UInt8 = 0x6E
    static let lowercaseR: UInt8 = 0x72
    static let lowercaseT: UInt8 = 0x74
    static let lowercaseU: UInt8 = 0x75
    static let space: UInt8 = 0x20
    static let tab: UInt8 = 0x09
    static let newline: UInt8 = 0x0A
    static let carriageReturn: UInt8 = 0x0D
    static let backspace: UInt8 = 0x08
    static let formFeed: UInt8 = 0x0C
    static let byteOrderMark: (UInt8, UInt8, UInt8) = (0xEF, 0xBB, 0xBF)

}

extension UInt32 {
    static let literalTrue: UInt32 = 0x6575_7274
    static let literalFalseSuffix: UInt32 = 0x6573_6C61
    static let literalNull: UInt32 = 0x6C6C_756E
    static let highSurrogateStart: UInt32 = 0xD800
    static let highSurrogateEnd: UInt32 = 0xDBFF
    static let lowSurrogateStart: UInt32 = 0xDC00
    static let lowSurrogateEnd: UInt32 = 0xDFFF
}

extension UInt64 {
    static let ones: UInt64 = 0x0101_0101_0101_0101
    static let highBits: UInt64 = 0x8080_8080_8080_8080
    static let whitespaceMask: UInt64 = 0x1_0000_2600
    static let hashSeed: UInt64 = 0x9E37_79B9_7F4A_7C15
    static let hashMultiplier: UInt64 = 0xFF51_AFD7_ED55_8CCD
    static let hashFinalizer: UInt64 = 0xC4CE_B9FE_1A85_EC53
    static let signaturePrime: UInt64 = 0x100_0000_01B3
}
