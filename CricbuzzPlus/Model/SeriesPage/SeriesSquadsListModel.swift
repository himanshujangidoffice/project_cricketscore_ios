//
//  SeriesSquadsListModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 31/08/24.
//

import Foundation

// MARK: - SeriesSquadsListModel
struct SeriesSquadsListModel: Codable {
    let squads: [Squad?]?
    let appIndex: AppIndex
    let seriesName: DynamicObject?
    let seriesID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case squads, appIndex, seriesName
        case seriesID = "seriesId"
    }
}

// MARK: - AppIndex
struct AppIndex: Codable {
    let seoTitle, webURL: DynamicObject?
}

// MARK: - Squad
struct Squad: Codable {
    let squadType: DynamicObject?
    let isHeader: DynamicObject?
    let squadID, imageID, teamID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case squadType, isHeader
        case squadID = "squadId"
        case imageID = "imageId"
        case teamID = "teamId"
    }
}
