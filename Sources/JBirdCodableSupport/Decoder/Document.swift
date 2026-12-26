// JBird
// Document.swift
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
import JBirdCore

/// A JSON document that is being decoded.
///
/// The document is kept as a tape, and it is never made into a tree of `JSON` values. A value of the document is the index of its node.
@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
final class Document {

    // MARK: - Initializers

    init(
        tape: consuming JSON.Tape,
        strategy: JSON.Decoder.DecodingStrategy,
        userInfo: [CodingUserInfoKey: Any]
    ) {
        nodes = UnsafePointer(tape.nodes)
        self.tape = tape
        self.strategy = strategy
        self.userInfo = userInfo
        if case .useDefaultKeys = strategy.keyDecodingStrategy {
            usesDefaultKeys = true
        } else {
            usesDefaultKeys = false
        }
    }

    // MARK: - API

    typealias Node = JSON.Tape.Node

    let tape: JSON.Tape

    /// The nodes of the tape. The first node is the document's value.
    let nodes: UnsafePointer<Node>

    let strategy: JSON.Decoder.DecodingStrategy

    let userInfo: [CodingUserInfoKey: Any]

    let usesDefaultKeys: Bool

    /// Copy the input, so that the document can be used after the input is gone.
    ///
    /// The strings of the tape are in the input, which is only there while the document is being decoded. A decoder or a container that is
    /// kept for longer than that keeps the document, so the document needs the input for as long.
    /// - Parameter buffer: The input that the tape was read from.
    func keep(
        _ buffer: UnsafeRawBufferPointer
    ) {
        guard input == nil,
              buffer.count > 0,
              let start = buffer.baseAddress?.assumingMemoryBound(to: UInt8.self) else {
            return
        }
        let copy = UnsafeMutablePointer<UInt8>.allocate(capacity: buffer.count)
        copy.update(
            from: start,
            count: buffer.count
        )
        tape.moveText(
            from: start,
            buffer.count,
            to: copy
        )
        input = copy
    }

    // MARK: - Private

    private var input: UnsafeMutablePointer<UInt8>?

    // MARK: - Deinit

    deinit {
        input?.deallocate()
    }

}
