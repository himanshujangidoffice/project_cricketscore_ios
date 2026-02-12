//
//  MatchTab_LiveModel.swift
//  CricbuzzPlus
//
//  Created by Admin on 26/07/24.
//

import Foundation

// MARK: - HomeTabMatches
struct MatchTabLiveModel: Codable {
    let status: Bool
    let msg: String
    let data: [DataMatchTabLive]?
}

// MARK: - Datum
struct DataMatchTabLive: Codable {
    let matchID, seriesID, isHundred: DynamicObject?
    let series, matchDate, matchTime, matchs: DynamicObject?
    let venueID: DynamicObject?
    let venue, toss, result, seriesType: DynamicObject?
    let matchType, matchStatus, favTeam: DynamicObject?
    let minRate, maxRate: DynamicObject?
    let sOvr, sMin, sMax: DynamicObject?
    let session: DynamicObject?
    let teamAID: DynamicObject?
    let teamA, teamAShort: DynamicObject?
    let teamAImg: DynamicObject?
    let teamBID: DynamicObject?
    let teamB, teamBShort: DynamicObject?
    let teamBImg: DynamicObject?
    let battingTeam, ballingTeam, teamAScores, teamAOver: DynamicObject?
    let teamAScoresOver: [TeamScoresOverMatchTabLive]?
    let teamBScores, teamBOver: DynamicObject?
    let teamBScoresOver: [TeamScoresOverMatchTabLive]?
    let needRunBall, trailLead: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "match_id"
        case seriesID = "series_id"
        case isHundred = "is_hundred"
        case series
        case matchDate = "match_date"
        case matchTime = "match_time"
        case matchs
        case venueID = "venue_id"
        case venue, toss, result
        case seriesType = "series_type"
        case matchType = "match_type"
        case matchStatus = "match_status"
        case favTeam = "fav_team"
        case minRate = "min_rate"
        case maxRate = "max_rate"
        case sOvr = "s_ovr"
        case sMin = "s_min"
        case sMax = "s_max"
        case session
        case teamAID = "team_a_id"
        case teamA = "team_a"
        case teamAShort = "team_a_short"
        case teamAImg = "team_a_img"
        case teamBID = "team_b_id"
        case teamB = "team_b"
        case teamBShort = "team_b_short"
        case teamBImg = "team_b_img"
        case battingTeam = "batting_team"
        case ballingTeam = "balling_team"
        case teamAScores = "team_a_scores"
        case teamAOver = "team_a_over"
        case teamAScoresOver = "team_a_scores_over"
        case teamBScores = "team_b_scores"
        case teamBOver = "team_b_over"
        case teamBScoresOver = "team_b_scores_over"
        case needRunBall = "need_run_ball"
        case trailLead = "trail_lead"
    }
}

// MARK: - The2
struct The2MatchTabLive: Codable {
    let score, wicket, ball: DynamicObject?
    let over: DynamicObject?
}

// MARK: - TeamScoresOver
struct TeamScoresOverMatchTabLive: Codable {
    let score, over: DynamicObject?
}


