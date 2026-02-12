//
//  MatchOddScreen_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 25/08/24.
//

import Foundation

struct MatchOddScreen_Model: Codable {
    let status: Bool
    let msg: String
    let data: [OddScreenData]?
}

// MARK: - Datum
struct OddScreenData: Codable {
    let matchOddID: DynamicObject?
    let inning: DynamicObject?
    let team: DynamicObject?
    let score, overs, runs, minRate: DynamicObject?
    let maxRate, sMin, sMax, dateTime: DynamicObject?
    let time: DynamicObject?
    let fav_team: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchOddID = "match_odd_id"
        case inning, team, score, overs, runs
        case minRate = "min_rate"
        case maxRate = "max_rate"
        case sMin = "s_min"
        case sMax = "s_max"
        case dateTime = "date_time"
        case time, fav_team
    }
}

