//
//  NewsDetail_Model.swift
//  CricbuzzPlus
//
//  Created by Admin on 27/07/24.
//

import Foundation

// MARK: - NewsDetailModel
struct NewsDetailModel: Codable {
    let id: Int
    let context, headline, publishTime: DynamicObject?
    let coverImage: CoverImageNewsDetail?
    let content: [ContentElementNewsDetail]?
    let images: [ImageNewsDetail]?
    let format: [FormatNewsDetail]?
    let authors: [AuthorNewsDetail]?
    let tags: [TagNewsDetail]?
    let storyType, lastUpdatedTime, intro, source: DynamicObject?
}

// MARK: - Author
struct AuthorNewsDetail: Codable {
    let id: DynamicObject?
    let name: DynamicObject?
    let imageID: DynamicObject?
    let twitterHandle: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, name
        case imageID = "imageId"
        case twitterHandle
    }
}

// MARK: - ContentElement
struct ContentElementNewsDetail: Codable {
    let content: ContentContentNewsDetail?
    let ad: AdNewsDetail?
}

// MARK: - Ad
struct AdNewsDetail: Codable {
    let name, layout: DynamicObject?
    let position: DynamicObject?
}

// MARK: - ContentContent
struct ContentContentNewsDetail: Codable {
    let contentType: DynamicObject?
    let contentValue: DynamicObject?
    let hasFormat: DynamicObject?
}

// MARK: - CoverImage
struct CoverImageNewsDetail: Codable {
    let id, caption, source: DynamicObject?
}



// MARK: - Format
struct FormatNewsDetail: Codable {
    let type: DynamicObject?
    let value: [ValueNewsDetail]?
}

// MARK: - Value
struct ValueNewsDetail: Codable {
    let id, value: DynamicObject?
}

// MARK: - Image
struct ImageNewsDetail: Codable {
    let key, imageCaption: DynamicObject?
    let imageID: DynamicObject?
    let imageCopyright: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case key, imageCaption
        case imageID = "imageId"
        case imageCopyright
    }
}

// MARK: - Tag
struct TagNewsDetail: Codable {
    let itemName, itemType, itemID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case itemName, itemType
        case itemID = "itemId"
    }
}
