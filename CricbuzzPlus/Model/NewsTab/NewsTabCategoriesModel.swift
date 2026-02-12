//
//  NewsTabCategoriesModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 25/08/24.
//

import Foundation

struct NewsTabCategoriesModel: Codable {
    let storyType: [StoryType]
}

// MARK: - StoryType
struct StoryType: Codable {
    let id: DynamicObject?
    let name, description: DynamicObject?
}



struct TopicsNewNewsList: Codable {
    let topics: [Topic]
}

struct Topic: Codable {
    let id: DynamicObject?
    let headline, description: DynamicObject?
}
