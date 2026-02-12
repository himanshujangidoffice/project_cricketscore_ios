//
//  MatchTab_UpcomingModel.swift
//  CricbuzzPlus
//
//  Created by Admin on 27/07/24.
//

import Foundation

struct MatchTabUpcomingModel: Codable {
    let status: Bool
    let msg: String
    let data: [DataMatchTabUpcoming]?
}

// MARK: - Datum
struct DataMatchTabUpcoming: Codable {
    let matchID, seriesID: DynamicObject?
    let series, dateWise, matchDate, matchTime: DynamicObject?
    let matchs: DynamicObject?
    let venueID: DynamicObject?
    let venue: DynamicObject?
    let isHundred: DynamicObject?
    let seriesType: DynamicObject?
    let matchType: DynamicObject?
    let matchStatus: DynamicObject?
    let favTeam: DynamicObject?
    let minRate, maxRate: DynamicObject?
    let teamAID: DynamicObject?
    let teamA, teamAShort: DynamicObject?
    let teamAImg: DynamicObject?
    let teamBID: DynamicObject?
    let teamB, teamBShort: DynamicObject?
    let teamBImg: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "match_id"
        case seriesID = "series_id"
        case series
        case dateWise = "date_wise"
        case matchDate = "match_date"
        case matchTime = "match_time"
        case matchs
        case venueID = "venue_id"
        case venue
        case isHundred = "is_hundred"
        case seriesType = "series_type"
        case matchType = "match_type"
        case matchStatus = "match_status"
        case favTeam = "fav_team"
        case minRate = "min_rate"
        case maxRate = "max_rate"
        case teamAID = "team_a_id"
        case teamA = "team_a"
        case teamAShort = "team_a_short"
        case teamAImg = "team_a_img"
        case teamBID = "team_b_id"
        case teamB = "team_b"
        case teamBShort = "team_b_short"
        case teamBImg = "team_b_img"
    }
}
