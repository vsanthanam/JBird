// JBird
// Event.swift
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

public struct Event: Codable, Sendable {

    public struct Context: Codable, Sendable {

        public var page: String?
        public var section: String?
        public var position: Int?
        public var query: String?
        public var campaign: String?
        public var group: String?

    }

    public var id: String
    public var type: String
    public var timestamp: Double
    public var userID: Int?
    public var session: String?
    public var device: String?
    public var os: String?
    public var appVersion: String?
    public var locale: String?
    public var country: String?
    public var referrer: String?
    public var durationMS: Int?
    public var success: Bool?
    public var error: String?
    public var value: Double?
    public var count: Int?
    public var tags: [String]?
    public var experiment: String?
    public var isTest: Bool?
    public var context: Context?

    enum CodingKeys: String, CodingKey {
        case id
        case type
        case timestamp
        case userID = "user_id"
        case session
        case device
        case os
        case appVersion = "app_version"
        case locale
        case country
        case referrer
        case durationMS = "duration_ms"
        case success
        case error
        case value
        case count
        case tags
        case experiment
        case isTest = "is_test"
        case context
    }

}
