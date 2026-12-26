// JBird
// Deserialization.swift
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

@available(macOS 14.0, macCatalyst 17.0, iOS 17.0, watchOS 10.0, tvOS 17.0, visionOS 2.0, *)
extension JSON {

    /// Create a typed JSON value from a JSON string
    /// - Parameters:
    ///   - string: The JSON string
    ///   - options: The deserialization options
    /// - Returns: The typed JSON value
    public static func value(
        for string: String,
        options: DeserializationOptions = .default
    ) throws -> JSON {
        let data = Data(string.utf8)
        return try value(
            for: data,
            options: options
        )
    }

    /// Create a typed JSON value from a UTF-8 encoded byte buffer
    /// - Parameters:
    ///   - data: The byte buffer
    ///   - options: The deserialization options
    /// - Returns: The typed JSON value
    public static func value(
        for data: Data,
        options: DeserializationOptions = .default
    ) throws -> JSON {
        try parse(
            data,
            options
        )
    }

    #if hasFeature(NonisolatedNonsendingByDefault)
        /// Create a typed JSON value from a UTF-8 encoded byte buffer, asynchronously
        ///
        /// Use this method if you need to be able to cancel the deserialization after you start it. This can be useful when deserializing large payloads.
        /// - Parameters:
        ///   - data: The byte buffer
        ///   - options: The deserialization options
        /// - Returns: The typed JSON value
        @available(*, deprecated, message: "Managed asynchronous deserialization is no longer supported.")
        @concurrent
        public static func deserialize(
            _ data: Data,
            options: DeserializationOptions = .default
        ) async throws -> JSON {
            try Task.checkCancellation()
            let json = try parse(
                data,
                options
            )
            try Task.checkCancellation()
            return json
        }
    #else
        /// Create a typed JSON value from a UTF-8 encoded byte buffer, asynchronously
        ///
        /// Use this method if you need to be able to cancel the deserialization after you start it. This can be useful when deserializing large payloads.
        /// - Parameters:
        ///   - data: The byte buffer
        ///   - options: The deserialization options
        /// - Returns: The typed JSON value
        @available(*, deprecated, message: "Managed asynchronous deserialization is no longer supported.")
        public static func deserialize(
            _ data: Data,
            options: DeserializationOptions = .default
        ) async throws -> JSON {
            try Task.checkCancellation()
            let json = try parse(
                data,
                options
            )
            try Task.checkCancellation()
            return json
        }
    #endif

    #if hasFeature(NonisolatedNonsendingByDefault)
        /// Create a typed JSON value from a JSON string, asynchronously
        ///
        /// Use this method if you need to be able to cancel the deserialization after you start it. This can be useful when deserializing large payloads.
        /// - Parameters:
        ///   - string: The JSON string
        ///   - options: The deserialization options
        /// - Returns: The typed JSON value
        @available(*, deprecated, message: "Managed asynchronous deserialization is no longer supported.")
        public static func deserialize(
            _ string: String,
            options: DeserializationOptions = .default
        ) async throws -> JSON {
            let data = Data(string.utf8)
            return try await deserialize(
                data,
                options: options
            )
        }
    #else
        /// Create a typed JSON value from a JSON string, asynchronously
        ///
        /// Use this method if you need to be able to cancel the deserialization after you start it. This can be useful when deserializing large payloads.
        /// - Parameters:
        ///   - string: The JSON string
        ///   - options: The deserialization options
        /// - Returns: The typed JSON value
        @available(*, deprecated, message: "Managed asynchronous deserialization is no longer supported.")
        public nonisolated(nonsending) static func deserialize(
            _ string: String,
            options: DeserializationOptions = .default
        ) async throws -> JSON {
            let data = Data(string.utf8)
            return try await deserialize(
                data,
                options: options
            )
        }
    #endif

    /// Read a document into a tape, the way that a decoder reads it: a document can be any value, and can start with a byte order mark.
    /// - Parameter buffer: The bytes of the document. The tape is only usable while they are.
    /// - Returns: The tape of the document. Its strings are not checked to be UTF-8, which ``JSON/Tape/verifyText()`` does.
    /// - Throws: The error that describes the first thing that is wrong with the document.
    package static func tape(
        for buffer: UnsafeRawBufferPointer
    ) throws -> Tape {
        if inputSizeLimit != 0,
           buffer.count > inputSizeLimit {
            throw DeserializationError.inputSizeLimitExceeded
        }
        guard let start = buffer.baseAddress?.assumingMemoryBound(to: UInt8.self) else {
            throw DeserializationError.invalidJSON
        }
        return try Tape.read(
            start,
            buffer.count,
            [.fragmentsAllowed, .allowByteOrderMark],
            recursionDepthLimit
        )
    }

    private static func parse(
        _ data: Data,
        _ options: DeserializationOptions
    ) throws -> JSON {
        if inputSizeLimit != 0,
           !options.contains(.ignoreInputSizeLimit),
           data.count > inputSizeLimit {
            throw DeserializationError.inputSizeLimitExceeded
        }
        let maxDepth = options.contains(.ignoreRecursionDepthLimit) ? 0 : recursionDepthLimit
        let json = try data.withUnsafeBytes { buffer in
            guard let start = buffer.baseAddress?.assumingMemoryBound(to: UInt8.self) else {
                throw DeserializationError.invalidJSON
            }
            let tape = try Tape.read(
                start,
                buffer.count,
                options,
                maxDepth
            )
            return try tape.json(options)
        }
        if !options.contains(.fragmentsAllowed) {
            switch json {
            case .array, .object:
                return json
            case .bool, .null, .number, .string:
                throw DeserializationError.illegalFragment
            }
        }
        if options.contains(.omitNullValues),
           json.isNull {
            throw DeserializationError.illegalFragment
        }
        return json
    }

}
