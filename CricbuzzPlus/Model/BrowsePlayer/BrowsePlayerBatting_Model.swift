//
//  BrowsePlayerBatting_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import Foundation

// MARK: - BrowsePlayerBattingModel
struct BrowsePlayerBattingModel: Codable {
    let headers: [DynamicObject?]
    let values: [Value_PlayerBatting]
    let seriesSpinner: [SeriesSpinner]
}

// MARK: - SeriesSpinner
struct SeriesSpinner: Codable {
    let seriesName: DynamicObject?
    let seriesID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case seriesName
        case seriesID = "seriesId"
    }
}

// MARK: - Value
struct Value_PlayerBatting: Codable {
    let values: [DynamicObject?]
}
