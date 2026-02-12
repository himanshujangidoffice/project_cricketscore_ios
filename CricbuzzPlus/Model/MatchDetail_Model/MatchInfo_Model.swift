//
//  MatchInfo_Model.swift
//  CricbuzzPlus
//
//  Created by Admin on 27/07/24.
//

import Foundation

// MARK: - MatchDetailInfoModel
struct MatchDetailInfoModel: Codable {
    let status: Bool
    let msg: String
    let data: DataInfoModel?
}

// MARK: - DataClass
struct DataInfoModel: Codable {
    let seriesID: DynamicObject?
    let series, matchs, matchDate, matchTime: DynamicObject?
    let venueID: DynamicObject?
    let venue: DynamicObject?
    let isHundred: DynamicObject?
    let place: DynamicObject?
    let paceSpin: PaceSpinInfoModel?
    let venueWeather: VenueWeatherInfoModel?
    let toss, umpire, thirdUmpire, referee: DynamicObject?
    let manOfMatch, manOfMatchPlayer, matchType: DynamicObject?
    let matchStatus: DynamicObject?
    let result: DynamicObject?
    let teamAID: DynamicObject?
    let teamA, teamAShort: DynamicObject?
    let teamAImg: DynamicObject?
    let teamBID: DynamicObject?
    let teamB, teamBShort: DynamicObject?
    let teamBImg: DynamicObject?
    let tossComparison, forms: FormsInfoModel?
    let headToHead: HeadToHeadInfoModel?
    let teamComparison: TeamComparisonInfoModel?

    enum CodingKeys: String, CodingKey {
        case seriesID = "series_id"
        case series, matchs
        case matchDate = "match_date"
        case matchTime = "match_time"
        case venueID = "venue_id"
        case venue
        case isHundred = "is_hundred"
        case place
        case paceSpin = "pace_spin"
        case venueWeather = "venue_weather"
        case toss, umpire
        case thirdUmpire = "third_umpire"
        case referee
        case manOfMatch = "man_of_match"
        case manOfMatchPlayer = "man_of_match_player"
        case matchType = "match_type"
        case matchStatus = "match_status"
        case result
        case teamAID = "team_a_id"
        case teamA = "team_a"
        case teamAShort = "team_a_short"
        case teamAImg = "team_a_img"
        case teamBID = "team_b_id"
        case teamB = "team_b"
        case teamBShort = "team_b_short"
        case teamBImg = "team_b_img"
        case tossComparison = "toss_comparison"
        case forms
        case headToHead = "head_to_head"
        case teamComparison = "team_comparison"
    }
}

// MARK: - Forms
struct FormsInfoModel: Codable {
    let teamB, teamA: [DynamicObject?]

    enum CodingKeys: String, CodingKey {
        case teamB = "team_b"
        case teamA = "team_a"
    }
}

// MARK: - HeadToHead
struct HeadToHeadInfoModel: Codable {
    let teamAWinCount, teamBWinCount: DynamicObject?
    let matches: [MatchInfoModel]?

    enum CodingKeys: String, CodingKey {
        case teamAWinCount = "team_a_win_count"
        case teamBWinCount = "team_b_win_count"
        case matches
    }
}

// MARK: - Match
struct MatchInfoModel: Codable {
    let matchID: DynamicObject?
    let winTeam, result, matchs, teamAScore: DynamicObject?
    let teamAOver, teamBScore, teamBOver: DynamicObject?
    let teamAScoreArr, teamBScoreArr: [TeamScoreArrInfoModel]?

    enum CodingKeys: String, CodingKey {
        case matchID = "match_id"
        case winTeam = "win_team"
        case result, matchs
        case teamAScore = "team_a_score"
        case teamAOver = "team_a_over"
        case teamBScore = "team_b_score"
        case teamBOver = "team_b_over"
        case teamAScoreArr = "team_a_score_arr"
        case teamBScoreArr = "team_b_score_arr"
    }
}

// MARK: - TeamScoreArr
struct TeamScoreArrInfoModel: Codable {
    let score, wicket: DynamicObject?
    let over: DynamicObject?
}

// MARK: - PaceSpin
struct PaceSpinInfoModel: Codable {
    let totalMatches, winBatFirst, winBowlFirst, paceWkt: DynamicObject?
    let spinWkt, pacePercent, spinPercent: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case totalMatches = "total_matches"
        case winBatFirst = "win_bat_first"
        case winBowlFirst = "win_bowl_first"
        case paceWkt = "pace_wkt"
        case spinWkt = "spin_wkt"
        case pacePercent = "pace_percent"
        case spinPercent = "spin_percent"
    }
}

// MARK: - TeamComparison
struct TeamComparisonInfoModel: Codable {
    let teamBLowScore, teamBHighScore: DynamicObject?
    let teamBAvgScore, teamBWin: DynamicObject?
    let teamALowScore, teamAHighScore: DynamicObject?
    let teamAAvgScore, teamAWin: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamBLowScore = "team_b_low_score"
        case teamBHighScore = "team_b_high_score"
        case teamBAvgScore = "team_b_avg_score"
        case teamBWin = "team_b_win"
        case teamALowScore = "team_a_low_score"
        case teamAHighScore = "team_a_high_score"
        case teamAAvgScore = "team_a_avg_score"
        case teamAWin = "team_a_win"
    }
}

// MARK: - VenueWeather
struct VenueWeatherInfoModel: Codable {
    let tempC: DynamicObject?
    let tempF: DynamicObject?
    let weather: DynamicObject?
    let weatherIcon: DynamicObject?
    let windMph, windKph: DynamicObject?
    let windDir: DynamicObject?
    let humidity, cloud: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case tempC = "temp_c"
        case tempF = "temp_f"
        case weather
        case weatherIcon = "weather_icon"
        case windMph = "wind_mph"
        case windKph = "wind_kph"
        case windDir = "wind_dir"
        case humidity, cloud
    }
}
