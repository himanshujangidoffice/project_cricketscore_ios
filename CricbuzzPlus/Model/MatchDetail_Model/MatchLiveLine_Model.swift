//
//  MatchLiveLine_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 07/09/24.
//

import Foundation

struct MatchLiveLineModel: Codable {
    let status: Bool
    let msg: String
    let data: LiveLineData
}

// MARK: - DataClass
struct LiveLineData: Codable {
    let matchID, seriesID, tvID: DynamicObject?
    let matchOver: DynamicObject?
    let minRate: DynamicObject?
    let min_rate_1: DynamicObject?
    let min_rate_2: DynamicObject?
    
    let trail_lead: DynamicObject?
    let maxRate: DynamicObject?
    let max_rate_1:DynamicObject?
    let max_rate_2:DynamicObject?
    
    let favTeam, toss, result, matchType: DynamicObject?
    let powerplay: DynamicObject?
    let teamAID: DynamicObject?
    let teamA, teamAShort: DynamicObject?
    let teamAImg: DynamicObject?
    let teamBID: DynamicObject?
    let teamB, teamBShort: DynamicObject?
    let teamBImg: DynamicObject?
    let nextBatsman: DynamicObject?
    let sBall, sRun: DynamicObject?
    let session, currentInning: DynamicObject?
    let batsman: [Batsman]
    let bolwer: Bolwer?
    let firstCircle, secondCircle, ballingTeam, battingTeam: DynamicObject?
    let teamAScore: TeamAScore?
    let teamAScores, teamAOver: DynamicObject?
    let teamAScoresOver: [TeamScoresOver?]?
    let sOvr, sMin, sMax: DynamicObject?
    let yetToBet: [DynamicObject?]?
    let lambi_max: DynamicObject?
    let lambi_min: DynamicObject?
    let lambi_ovr: DynamicObject?
    let partnership: Partnership?
    let currRate: DynamicObject?
    let need_run_ball: DynamicObject?
    let sHistory1: [SessionHistory]?
    let sHistory2: [SessionHistory]?
    let sHistory3: [SessionHistory]?
    let sHistory4: [SessionHistory]?
    let last4Overs: [Last4Over?]?
    let last36Ball: [DynamicObject?]?
    let lastwicket: Lastwicket?
    let teamBScore: TeamBScore?
    let teamBScores, teamBOver: DynamicObject?
    let teamBScoresOver: [TeamScoresOver?]?
    let target: DynamicObject?
    let rrRate: DynamicObject?
    let runNeed, ballRem: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case trail_lead
        case matchID = "match_id"
        case seriesID = "series_id"
        case tvID = "tv_id"
        case matchOver = "match_over"
        case minRate = "min_rate"
        case max_rate_1 = "max_rate_1"
        case max_rate_2 = "max_rate_2"
        case min_rate_1 = "min_rate_1"
        case min_rate_2 = "min_rate_2"
        case need_run_ball = "need_run_ball"
        case maxRate = "max_rate"
        case favTeam = "fav_team"
        case lambi_max = "lambi_max"
        case lambi_min = "lambi_min"
        case lambi_ovr = "lambi_ovr"
        case toss, result
        case matchType = "match_type"
        case powerplay
        case teamAID = "team_a_id"
        case teamA = "team_a"
        case teamAShort = "team_a_short"
        case teamAImg = "team_a_img"
        case teamBID = "team_b_id"
        case teamB = "team_b"
        case teamBShort = "team_b_short"
        case teamBImg = "team_b_img"
        case nextBatsman = "next_batsman"
        case sBall = "s_ball"
        case sRun = "s_run"
        case session
        case currentInning = "current_inning"
        case batsman
        case bolwer
        case firstCircle = "first_circle"
        case secondCircle = "second_circle"
        case ballingTeam = "balling_team"
        case battingTeam = "batting_team"
        case teamAScore = "team_a_score"
        case teamAScores = "team_a_scores"
        case teamAOver = "team_a_over"
        case teamAScoresOver = "team_a_scores_over"
        case sOvr = "s_ovr"
        case sMin = "s_min"
        case sMax = "s_max"
        case yetToBet = "yet_to_bet"
        case partnership
        case currRate = "curr_rate"
        case sHistory1 = "s_history_1"
        case sHistory2 = "s_history_2"
        case sHistory3 = "s_history_3"
        case sHistory4 = "s_history_4"
        case last4Overs = "last4overs"
        case last36Ball = "last36ball"
        case lastwicket
        case teamBScore = "team_b_score"
        case teamBScores = "team_b_scores"
        case teamBOver = "team_b_over"
        case teamBScoresOver = "team_b_scores_over"
        case target
        case rrRate = "rr_rate"
        case runNeed = "run_need"
        case ballRem = "ball_rem"
    }
}

// MARK: - SHistory1
struct SessionHistory: Codable {
    let favTeam: DynamicObject?
    let over: DynamicObject?
    let sOMax: DynamicObject?
    let sMax: DynamicObject?
    let minRate: DynamicObject?
    let wicket: DynamicObject?
    let score: DynamicObject?
    let teamID: DynamicObject?
    let sOMin: DynamicObject?
    let maxRate: DynamicObject?
    let sMin: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case favTeam = "fav_team"
        case over
        case sOMax = "s_o_max"
        case sMax = "s_max"
        case minRate = "min_rate"
        case wicket
        case score
        case teamID = "team_id"
        case sOMin = "s_o_min"
        case maxRate = "max_rate"
        case sMin = "s_min"
    }
}

// MARK: - Batsman
struct Batsman: Codable {
    let name: DynamicObject?
    let run, ball, fours, sixes: DynamicObject?
    let strikeRate: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case name, run, ball, fours, sixes
        case strikeRate = "strike_rate"
    }
}

// MARK: - Bolwer
struct Bolwer: Codable {
    let maiden: DynamicObject?
    let img: DynamicObject?
    let over: DynamicObject?
    let wicket: DynamicObject?
    let player_id: DynamicObject?
    let run: DynamicObject?
    let economy: DynamicObject?
    let name: DynamicObject?
}

// MARK: - Last4Over
struct Last4Over: Codable {
    let over, runs: DynamicObject?
    let balls: [DynamicObject?]
}

// MARK: - Lastwicket
struct Lastwicket: Codable {
    let player: DynamicObject?
    let run, ball: DynamicObject?
}

// MARK: - Partnership
struct Partnership: Codable {
    let ball, run: DynamicObject?
}

// MARK: - TeamAScore
struct TeamAScore: Codable {
    let the1: The1?
    let teamID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case the1 = "1"
        case teamID = "team_id"
    }
}

// MARK: - The1
struct The1: Codable {
    let score, wicket: DynamicObject?
    let ball: DynamicObject?
}

// MARK: - TeamScoresOver
struct TeamScoresOver: Codable {
    let score, over: DynamicObject?
}

// MARK: - TeamBScore
struct TeamBScore: Codable {
    let the2: The1?
    let teamID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case the2 = "2"
        case teamID = "team_id"
    }
}
