//
//  SeriesStatsDetail_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import Foundation

// MARK: - SeriesStatsDetailModel
struct SeriesStatsDetailModel: Codable {
    let odiStatsList: OdiStatsList_StatsDetail?
    let filter: Filter_StatsDetail?
}

// MARK: - Filter
struct Filter_StatsDetail: Codable {
    let matchtype: [Matchtype_StatsDetail?]?
}

// MARK: - Matchtype
struct Matchtype_StatsDetail: Codable {
    let matchTypeID, matchTypeDesc: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchTypeID = "matchTypeId"
        case matchTypeDesc
    }
}

// MARK: - OdiStatsList
struct OdiStatsList_StatsDetail: Codable {
    let headers: [DynamicObject?]
    let values: [Value_StatsDetail?]?
}

// MARK: - Value
struct Value_StatsDetail: Codable {
    let values: [DynamicObject?]
}
