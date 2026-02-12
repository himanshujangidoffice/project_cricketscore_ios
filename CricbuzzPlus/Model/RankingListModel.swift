//
//  RankingListModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 24/12/24.
//

import Foundation

// MARK: - RankingListModel
struct RankingListModel: Codable {
    let rank: [RankRanking?]?
}

// MARK: - Rank
struct RankRanking: Codable {
    let id, rank, name, country: DynamicObject?
    let rating, points, lastUpdatedOn: DynamicObject?
    let trend: DynamicObject?
    let faceImageID, countryID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, rank, name, country, rating, points, lastUpdatedOn, trend
        case faceImageID = "faceImageId"
        case countryID = "countryId"
    }
}

