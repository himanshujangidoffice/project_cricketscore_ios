//
//  MatchTab_RecentModel.swift
//  CricbuzzPlus
//
//  Created by Admin on 27/07/24.
//

import Foundation


// MARK: - MatchTabUpcomingModel
struct MatchTabRecentModel: Codable {
    let status: Bool
    let msg: String
    let data: [DataMatchTabRecent]?
}

// MARK: - Datum
struct DataMatchTabRecent: Codable {
    let matchID, seriesID: DynamicObject?
    let series, dateWise, matchDate, matchTime: DynamicObject?
    let matchs: DynamicObject?
    let venueID: DynamicObject?
    let venue: DynamicObject?
    let isHundred: DynamicObject?
    let seriesType: DynamicObject?
    let matchType: DynamicObject?
    let matchStatus: DynamicObject?
    let result: DynamicObject?
    let teamAID: DynamicObject?
    let teamA, teamAShort: DynamicObject?
    let teamAImg: DynamicObject?
    let teamAScores, teamAOver: DynamicObject?
    let teamBID: DynamicObject?
    let teamB, teamBShort: DynamicObject?
    let teamBImg: DynamicObject?
    let teamBScores, teamBOver: DynamicObject?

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
        case result
        case teamAID = "team_a_id"
        case teamA = "team_a"
        case teamAShort = "team_a_short"
        case teamAImg = "team_a_img"
        case teamAScores = "team_a_scores"
        case teamAOver = "team_a_over"
        case teamBID = "team_b_id"
        case teamB = "team_b"
        case teamBShort = "team_b_short"
        case teamBImg = "team_b_img"
        case teamBScores = "team_b_scores"
        case teamBOver = "team_b_over"
    }
}

