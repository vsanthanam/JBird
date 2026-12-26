// JBird
// Profile.swift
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

public struct Profile: Codable, Sendable {

    public struct Location: Codable, Sendable {

        public var city: String
        public var country: String
        public var latitude: Double
        public var longitude: Double

    }

    public struct Settings: Codable, Sendable {

        public var theme: String
        public var language: String
        public var notifications: Bool
        public var newsletter: Bool

    }

    public struct Post: Codable, Sendable {

        public var id: Int
        public var title: String
        public var score: Double
        public var published: Bool

    }

    public var id: Int
    public var username: String
    public var displayName: String
    public var email: String
    public var verified: Bool
    public var createdAt: Double
    public var bio: String
    public var followers: Int
    public var following: Int
    public var avatar: String?
    public var location: Location
    public var settings: Settings
    public var tags: [String]
    public var recent: [Post]

}
