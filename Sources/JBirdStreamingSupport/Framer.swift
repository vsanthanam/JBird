// JBird
// Framer.swift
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

import JBirdCore

extension JSON {

    struct Framer {

        var isIdle: Bool {
            fatalError()
        }

        func skipSeparators(
            in bytes: UnsafeBufferPointer<UInt8>,
            at position: inout Int
        ) {
            while position < bytes.count,
                  is_whitespace(bytes[position]) {
                position += 1
            }
        }

        mutating func scanValue(
            in bytes: UnsafeBufferPointer<UInt8>,
            at position: inout Int
        ) -> Bool {
            while position < bytes.count {
                let byte = bytes[position]
                if inString {
                    position += 1
                    if escaped {
                        escaped = false
                    } else if byte == 0x5C {
                        escaped = true
                    } else if byte == 0x22 {
                        inString = false
                        if depth == 0 {
                            return true
                        }
                    }
                } else if inScalar {
                    if Self.isWhitespace(byte) {
                        inScalar = false
                        return true
                    }
                    position += 1
                } else {
                    position += 1
                    switch byte {
                    case 0x22:
                        inString = true
                    case 0x7B, 0x5B:
                        depth += 1
                    case 0x7D where depth > 0, 0x5D where depth > 0:
                        depth -= 1
                        if depth == 0 {
                            return true
                        }
                    default:
                        if depth == 0, !is_whitespace(byte) {
                            inScalar = true
                        }
                    }
                }
            }
            return false
        }

        var canFinish: Bool

        private var depth = 0
        private var inString = false
        private var escaped = false
        private var inScalar = false

    }

}

@inline(__always)
func is_whitespace(
    _ byte: UInt8
) -> Bool {
    byte == 0x20 || byte == 0x0A || byte == 0x0D || byte == 0x09
}
