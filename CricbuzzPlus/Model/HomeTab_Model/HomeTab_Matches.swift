//
//  HomeTab_Matches.swift
//  CricbuzzPlus
//
//  Created by Admin on 27/07/24.
//

import Foundation

// MARK: - Welcome
struct HomeTab_MatchesModel: Codable {
    let status : Bool?
    let msg : DynamicObject?
    let data : [HomeListData]?
    let live_count : DynamicObject?

    enum CodingKeys: String, CodingKey {
        case status = "status"
        case msg = "msg"
        case data = "data"
        case live_count = "live_count"
    }

}

struct HomeListData : Codable {
    let match_id : DynamicObject?
    let series_id : DynamicObject?
    let series : DynamicObject?
    let match_date : DynamicObject?
    let match_time : DynamicObject?
    let matchs : DynamicObject?
    let venue : DynamicObject?
    let toss : DynamicObject?
    let match_type : DynamicObject?
    let match_status : DynamicObject?
    let fav_team : DynamicObject?
    let min_rate : DynamicObject?
    let max_rate : DynamicObject?
    let s_max : DynamicObject?
    let s_min : DynamicObject?
    let s_ovr : DynamicObject?
    let session : DynamicObject?
    let result : DynamicObject?
    let team_a_id : DynamicObject?
    let team_a : DynamicObject?
    let team_a_short : DynamicObject?
    let team_a_img : DynamicObject?
    let team_a_score : Team_a_score?
    let team_a_scores : DynamicObject?
    let team_a_over : DynamicObject?
    let team_a_scores_over : [Team_a_scores_over]?
    let team_b_id : DynamicObject?
    let team_b : DynamicObject?
    let team_b_short : DynamicObject?
    let team_b_img : DynamicObject?
    let team_b_scores : DynamicObject?
    let team_b_over : DynamicObject?
    let team_b_scores_over : [teamScoresOver]?

    enum CodingKeys: String, CodingKey {

        case match_id = "match_id"
        case series_id = "series_id"
        case series = "series"
        case match_date = "match_date"
        case match_time = "match_time"
        case matchs = "matchs"
        case venue = "venue"
        case toss = "toss"
        case match_type = "match_type"
        case match_status = "match_status"
        case fav_team = "fav_team"
        case min_rate = "min_rate"
        case max_rate = "max_rate"
        case s_max = "s_max"
        case s_min = "s_min"
        case s_ovr = "s_ovr"
        case session = "session"
        case result = "result"
        case team_a_id = "team_a_id"
        case team_a = "team_a"
        case team_a_short = "team_a_short"
        case team_a_img = "team_a_img"
        case team_a_score = "team_a_score"
        case team_a_scores = "team_a_scores"
        case team_a_over = "team_a_over"
        case team_a_scores_over = "team_a_scores_over"
        case team_b_id = "team_b_id"
        case team_b = "team_b"
        case team_b_short = "team_b_short"
        case team_b_img = "team_b_img"
        case team_b_scores = "team_b_scores"
        case team_b_over = "team_b_over"
        case team_b_scores_over = "team_b_scores_over"
    }

}


struct teamScoresOver : Codable {
    let over : DynamicObject?
    let score : DynamicObject?

    enum CodingKeys: String, CodingKey {
        case score = "score"
        case over = "over"
    }

}


struct one : Codable {
    let score : DynamicObject?
    let wicket : DynamicObject?
    let over : DynamicObject?

    enum CodingKeys: String, CodingKey {

        case score = "score"
        case wicket = "wicket"
        case over = "over"
    }

}


struct Team_a_score : Codable {
    let onenew : one?

    enum CodingKeys: String, CodingKey {
        case onenew = "1"
    }
}


struct Team_a_scores_over : Codable {
    let score : DynamicObject?
    let over : DynamicObject?

    enum CodingKeys: String, CodingKey {

        case score = "score"
        case over = "over"
    }

}


