// JBird
// Twitter.swift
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

public struct Twitter: Codable, Sendable {

    public struct URLEntity: Codable, Sendable {

        public var displayURL: String
        public var expandedURL: String
        public var indices: [Int]
        public var url: String

        enum CodingKeys: String, CodingKey {
            case displayURL = "display_url"
            case expandedURL = "expanded_url"
            case indices
            case url
        }

    }

    public struct URLList: Codable, Sendable {

        public var urls: [URLEntity]

    }

    public struct Entities: Codable, Sendable {

        public struct Hashtag: Codable, Sendable {

            public var indices: [Int]
            public var text: String

        }

        public struct Media: Codable, Sendable {

            public struct Size: Codable, Sendable {

                public var h: Int
                public var resize: String
                public var w: Int

            }

            public struct Sizes: Codable, Sendable {

                public var large: Size
                public var medium: Size
                public var small: Size
                public var thumb: Size

            }

            public var displayURL: String
            public var expandedURL: String
            public var id: Int
            public var idString: String
            public var indices: [Int]
            public var mediaURL: String
            public var mediaURLHTTPS: String
            public var sizes: Sizes
            public var sourceStatusID: Int?
            public var sourceStatusIDString: String?
            public var type: String
            public var url: String

            enum CodingKeys: String, CodingKey {
                case displayURL = "display_url"
                case expandedURL = "expanded_url"
                case id
                case idString = "id_str"
                case indices
                case mediaURL = "media_url"
                case mediaURLHTTPS = "media_url_https"
                case sizes
                case sourceStatusID = "source_status_id"
                case sourceStatusIDString = "source_status_id_str"
                case type
                case url
            }

        }

        public struct UserMention: Codable, Sendable {

            public var id: Int
            public var idString: String
            public var indices: [Int]
            public var name: String
            public var screenName: String

            enum CodingKeys: String, CodingKey {
                case id
                case idString = "id_str"
                case indices
                case name
                case screenName = "screen_name"
            }

        }

        public var hashtags: [Hashtag]
        public var media: [Media]?
        public var urls: [URLEntity]
        public var userMentions: [UserMention]

        enum CodingKeys: String, CodingKey {
            case hashtags
            case media
            case urls
            case userMentions = "user_mentions"
        }

    }

    public struct User: Codable, Sendable {

        public struct Entities: Codable, Sendable {

            public var description: URLList
            public var url: URLList?

        }

        public var contributorsEnabled: Bool
        public var createdAt: String
        public var defaultProfile: Bool
        public var defaultProfileImage: Bool
        public var description: String
        public var entities: Entities
        public var favouritesCount: Int
        public var followRequestSent: Bool
        public var followersCount: Int
        public var following: Bool
        public var friendsCount: Int
        public var geoEnabled: Bool
        public var id: Int
        public var idString: String
        public var isTranslationEnabled: Bool
        public var isTranslator: Bool
        public var lang: String
        public var listedCount: Int
        public var location: String
        public var name: String
        public var notifications: Bool
        public var profileBackgroundColor: String
        public var profileBackgroundImageURL: String
        public var profileBackgroundImageURLHTTPS: String
        public var profileBackgroundTile: Bool
        public var profileBannerURL: String?
        public var profileImageURL: String
        public var profileImageURLHTTPS: String
        public var profileLinkColor: String
        public var profileSidebarBorderColor: String
        public var profileSidebarFillColor: String
        public var profileTextColor: String
        public var profileUseBackgroundImage: Bool
        public var protected: Bool
        public var screenName: String
        public var statusesCount: Int
        public var timeZone: String?
        public var url: String?
        public var utcOffset: Int?
        public var verified: Bool

        enum CodingKeys: String, CodingKey {
            case contributorsEnabled = "contributors_enabled"
            case createdAt = "created_at"
            case defaultProfile = "default_profile"
            case defaultProfileImage = "default_profile_image"
            case description
            case entities
            case favouritesCount = "favourites_count"
            case followRequestSent = "follow_request_sent"
            case followersCount = "followers_count"
            case following
            case friendsCount = "friends_count"
            case geoEnabled = "geo_enabled"
            case id
            case idString = "id_str"
            case isTranslationEnabled = "is_translation_enabled"
            case isTranslator = "is_translator"
            case lang
            case listedCount = "listed_count"
            case location
            case name
            case notifications
            case profileBackgroundColor = "profile_background_color"
            case profileBackgroundImageURL = "profile_background_image_url"
            case profileBackgroundImageURLHTTPS = "profile_background_image_url_https"
            case profileBackgroundTile = "profile_background_tile"
            case profileBannerURL = "profile_banner_url"
            case profileImageURL = "profile_image_url"
            case profileImageURLHTTPS = "profile_image_url_https"
            case profileLinkColor = "profile_link_color"
            case profileSidebarBorderColor = "profile_sidebar_border_color"
            case profileSidebarFillColor = "profile_sidebar_fill_color"
            case profileTextColor = "profile_text_color"
            case profileUseBackgroundImage = "profile_use_background_image"
            case protected
            case screenName = "screen_name"
            case statusesCount = "statuses_count"
            case timeZone = "time_zone"
            case url
            case utcOffset = "utc_offset"
            case verified
        }

    }

    public struct Status: Codable, Sendable {

        public struct Metadata: Codable, Sendable {

            public var isoLanguageCode: String
            public var resultType: String

            enum CodingKeys: String, CodingKey {
                case isoLanguageCode = "iso_language_code"
                case resultType = "result_type"
            }

        }

        public var createdAt: String
        public var entities: Entities
        public var favoriteCount: Int
        public var favorited: Bool
        public var id: Int
        public var idString: String
        public var inReplyToScreenName: String?
        public var inReplyToStatusID: Int?
        public var inReplyToStatusIDString: String?
        public var inReplyToUserID: Int?
        public var inReplyToUserIDString: String?
        public var lang: String
        public var metadata: Metadata
        public var possiblySensitive: Bool?
        public var retweetCount: Int
        public var retweeted: Bool
        public var retweetedStatus: Indirect<Status>?
        public var source: String
        public var text: String
        public var truncated: Bool
        public var user: User

        enum CodingKeys: String, CodingKey {
            case createdAt = "created_at"
            case entities
            case favoriteCount = "favorite_count"
            case favorited
            case id
            case idString = "id_str"
            case inReplyToScreenName = "in_reply_to_screen_name"
            case inReplyToStatusID = "in_reply_to_status_id"
            case inReplyToStatusIDString = "in_reply_to_status_id_str"
            case inReplyToUserID = "in_reply_to_user_id"
            case inReplyToUserIDString = "in_reply_to_user_id_str"
            case lang
            case metadata
            case possiblySensitive = "possibly_sensitive"
            case retweetCount = "retweet_count"
            case retweeted
            case retweetedStatus = "retweeted_status"
            case source
            case text
            case truncated
            case user
        }

    }

    public struct SearchMetadata: Codable, Sendable {

        public var completedIn: Double
        public var count: Int
        public var maxID: Int
        public var maxIDString: String
        public var nextResults: String
        public var query: String
        public var refreshURL: String
        public var sinceID: Int
        public var sinceIDString: String

        enum CodingKeys: String, CodingKey {
            case completedIn = "completed_in"
            case count
            case maxID = "max_id"
            case maxIDString = "max_id_str"
            case nextResults = "next_results"
            case query
            case refreshURL = "refresh_url"
            case sinceID = "since_id"
            case sinceIDString = "since_id_str"
        }

    }

    public var statuses: [Status]
    public var searchMetadata: SearchMetadata

    enum CodingKeys: String, CodingKey {
        case statuses
        case searchMetadata = "search_metadata"
    }

}

public indirect enum Indirect<Value>: Codable, Sendable where Value: Codable & Sendable {

    case value(Value)

    public init(
        from decoder: any Decoder
    ) throws {
        self = try .value(Value(from: decoder))
    }

    public func encode(
        to encoder: any Encoder
    ) throws {
        switch self {
        case let .value(value):
            try value.encode(to: encoder)
        }
    }

}
