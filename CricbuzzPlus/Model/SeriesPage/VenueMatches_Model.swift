//
//  VenueMatches_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import Foundation

// MARK: - VenueMatchesModel
struct VenueMatchesModel: Codable {
    let matchDetails: [MatchDetail_VenueMatches?]?
}

// MARK: - MatchDetail
struct MatchDetail_VenueMatches: Codable {
    let matchDetailsMap: MatchDetailsMap_VenueMatches?
}

// MARK: - MatchDetailsMap
struct MatchDetailsMap_VenueMatches: Codable {
    let key: DynamicObject?
    let match: [Match_VenueMatches?]?
    let seriesID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case key, match
        case seriesID = "seriesId"
    }
}

// MARK: - Match
struct Match_VenueMatches: Codable {
    let matchInfo: MatchInfo_VenueMatches?
}

// MARK: - MatchInfo
struct MatchInfo_VenueMatches: Codable {
    let matchID, seriesID: DynamicObject?
    let seriesName, matchDesc: DynamicObject?
    let matchFormat: DynamicObject?
    let startDate, endDate: DynamicObject?
    let state: DynamicObject?
    let status: DynamicObject?
    let team1, team2: Team_VenueMatches?
    let venueInfo: VenueInfo_VenueMatches?
    let seriesStartDt, seriesEndDt: DynamicObject?
    let isTimeAnnounced: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case seriesID = "seriesId"
        case seriesName, matchDesc, matchFormat, startDate, endDate, state, status, team1, team2, venueInfo, seriesStartDt, seriesEndDt, isTimeAnnounced
    }
}

// MARK: - Team
struct Team_VenueMatches: Codable {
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
struct VenueInfo_VenueMatches: Codable {
    let id: DynamicObject?
    let ground: DynamicObject?
    let city: DynamicObject?
    let timezone: DynamicObject?
}
