//
//  NewsTabModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 24/08/24.
//

import Foundation

// MARK: - UserPollModel
struct NewsTabModel: Codable {
    let storyList: [StoryListNewsTab]
    let lastUpdatedTime: DynamicObject?
}

// MARK: - StoryList
struct StoryListNewsTab: Codable {
    let story: StoryNewsTab?
}

// MARK: - Story
struct StoryNewsTab: Codable {
    let id: DynamicObject?
    let hline, intro, pubTime: DynamicObject?
    let source: DynamicObject?
    let storyType: DynamicObject?
    let imageID: DynamicObject?
    let seoHeadline, context: DynamicObject?
    let coverImage: CoverImageNewsTab?

    enum CodingKeys: String, CodingKey {
        case id, hline, intro, pubTime, source, storyType
        case imageID = "imageId"
        case seoHeadline, context, coverImage
    }
}

// MARK: - CoverImage
struct CoverImageNewsTab: Codable {
    let id, caption: DynamicObject?
    let source: DynamicObject?
}
