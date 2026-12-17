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

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON {

    struct Framer {

        enum Mode {
            case values
            case arrayElements
        }

        init(
            mode: Mode = .values
        ) {
            phase = mode == .values ? .values : .beforeArray
        }

        var isIdle: Bool {
            depth == 0 && !inString && !inScalar
        }

        var canFinish: Bool {
            switch phase {
            case .values:
                depth == 0 && !inString
            case .afterArray:
                true
            case .beforeArray, .afterOpen, .afterComma, .afterElement:
                false
            }
        }

        private(set) var isMalformed = false

        mutating func skipSeparators(
            in bytes: UnsafeBufferPointer<UInt8>,
            at position: inout Int
        ) {
            while position < bytes.count {
                let byte = bytes[position]
                if !is_whitespace(byte),
                   phase == .values || !consumeStructure(byte) {
                    return
                }
                position += 1
            }
        }

        mutating func scanValue(
            in bytes: UnsafeBufferPointer<UInt8>,
            at position: inout Int
        ) -> Bool {
            let delimited = phase != .values
            while position < bytes.count {
                let byte = bytes[position]
                if inString {
                    position += 1
                    if escaped {
                        escaped = false
                    } else if byte == .backslash {
                        escaped = true
                    } else if byte == .quote {
                        inString = false
                        if depth == 0 {
                            return finishValue()
                        }
                    }
                } else if inScalar {
                    if is_whitespace(byte) || (delimited && (byte == .comma || byte == .rightBracket)) {
                        inScalar = false
                        return finishValue()
                    }
                    position += 1
                } else {
                    position += 1
                    switch byte {
                    case .quote:
                        inString = true
                    case .leftBrace, .leftBracket:
                        depth += 1
                    case .rightBrace where depth > 0,
                         .rightBracket where depth > 0:
                        depth -= 1
                        if depth == 0 {
                            return finishValue()
                        }
                    default:
                        if depth == 0,
                           !is_whitespace(byte) {
                            inScalar = true
                        }
                    }
                }
            }
            return false
        }

        private enum Phase {
            case values
            case beforeArray
            case afterOpen
            case afterComma
            case afterElement
            case afterArray
        }

        private var phase: Phase
        private var depth = 0
        private var inString = false
        private var escaped = false
        private var inScalar = false

        private mutating func consumeStructure(
            _ byte: UInt8
        ) -> Bool {
            switch (phase, byte) {
            case (.beforeArray, .leftBracket):
                phase = .afterOpen
            case (.afterOpen, .rightBracket),
                 (.afterElement, .rightBracket):
                phase = .afterArray
            case (.afterElement, .comma):
                phase = .afterComma
            case (.afterOpen, .comma),
                 (.afterComma, .comma),
                 (.afterComma, .rightBracket),
                 (.beforeArray, _),
                 (.afterElement, _),
                 (.afterArray, _):
                isMalformed = true
                return false
            case (.values, _),
                 (.afterOpen, _),
                 (.afterComma, _):
                return false
            }
            return true
        }

        private mutating func finishValue() -> Bool {
            if phase != .values {
                phase = .afterElement
            }
            return true
        }

    }

}
