// JBird
// SuperCodingKeyTests.swift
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

@testable import JBirdCodableSupport
import Testing

@Test("Test Super CodingKey")
func superCodingKey() throws {
    let key = SuperCodingKey()
    #expect(key.stringValue == "super")
    #expect(key.intValue == nil)
    let stringInitKey = try #require(SuperCodingKey(stringValue: "super"))
    #expect(stringInitKey.stringValue == "super")
    #expect(stringInitKey.intValue == nil)
    let invalidStringKey = SuperCodingKey(stringValue: "plop")
    #expect(invalidStringKey == nil)
    let invalidIntKey = SuperCodingKey(intValue: 12)
    #expect(invalidIntKey == nil)
}
