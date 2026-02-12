//
//  TeamNewsList_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 02/09/24.
//

import Foundation

// MARK: - TeamNewsListModel
struct TeamNewsListModel: Codable {
    let storyList: [StoryList_TeamNews?]?
    let lastUpdatedTime, previousID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case storyList, lastUpdatedTime
        case previousID = "previousId"
    }
}

// MARK: - StoryList
struct StoryList_TeamNews: Codable {
    let story: Story_TeamNews?
}

// MARK: - Story
struct Story_TeamNews: Codable {
    let id: DynamicObject?
    let hline, intro, pubTime: DynamicObject?
    let source: DynamicObject?
    let storyType: DynamicObject?
    let imageID: DynamicObject?
    let seoHeadline, context: DynamicObject?
    let coverImage: CoverImage_TeamNews?

    enum CodingKeys: String, CodingKey {
        case id, hline, intro, pubTime, source, storyType
        case imageID = "imageId"
        case seoHeadline, context, coverImage
    }
}

// MARK: - CoverImage
struct CoverImage_TeamNews: Codable {
    let id, caption: DynamicObject?
    let source: DynamicObject?
}

