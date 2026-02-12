//
//  SeriesMatchList_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 31/08/24.
//

import Foundation

// MARK: - SeriesMatchListModel
struct SeriesMatchListModel: Codable {
    let matchDetails: [MatchDetail_SeriesMatch?]?
}

// MARK: - MatchDetail
struct MatchDetail_SeriesMatch: Codable {
    let matchDetailsMap: MatchDetailsMap_SeriesMatch?
}

// MARK: - MatchDetailsMap
struct MatchDetailsMap_SeriesMatch: Codable {
    let key: DynamicObject?
    let match: [Match_SeriesMatch?]?
    let seriesID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case key, match
        case seriesID = "seriesId"
    }
}

// MARK: - Match
struct Match_SeriesMatch: Codable {
    let matchInfo: MatchInfo_SeriesMatch?
    let matchScore: MatchScore_SeriesMatch?
}

// MARK: - MatchInfo
struct MatchInfo_SeriesMatch: Codable {
    let matchID, seriesID: DynamicObject?
    let seriesName: DynamicObject?
    let matchDesc: DynamicObject?
    let matchFormat: DynamicObject?
    let startDate, endDate: DynamicObject?
    let state: DynamicObject?
    let status: DynamicObject?
    let team1, team2: Team_SeriesMatch?
    let venueInfo: VenueInfo_SeriesMatch?
    let currBatTeamID: DynamicObject?
    let seriesStartDt, seriesEndDt: DynamicObject?
    let isTimeAnnounced: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case seriesID = "seriesId"
        case seriesName, matchDesc, matchFormat, startDate, endDate, state, status, team1, team2, venueInfo
        case currBatTeamID = "currBatTeamId"
        case seriesStartDt, seriesEndDt, isTimeAnnounced
    }
}


// MARK: - Team
struct Team_SeriesMatch: Codable {
    let teamID: DynamicObject?
    let teamName, teamSName: DynamicObject?
    let imageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamName, teamSName
        case imageID = "imageId"
    }
}

// MARK: - VenueInfo
struct VenueInfo_SeriesMatch: Codable {
    let id: DynamicObject?
    let ground: DynamicObject?
    let city: DynamicObject?
    let timezone: DynamicObject?
}


// MARK: - MatchScore
struct MatchScore_SeriesMatch: Codable {
    let team1Score, team2Score: TeamScore_SeriesMatch?
}

// MARK: - TeamScore
struct TeamScore_SeriesMatch: Codable {
    let inngs1: Inngs1_SeriesMatch?
}

// MARK: - Inngs1
struct Inngs1_SeriesMatch: Codable {
    let inningsID, runs, wickets: DynamicObject?
    let overs: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case inningsID = "inningsId"
        case runs, wickets, overs
    }
}
