//
//  MatchesTabModel.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import Foundation

// MARK: - MatchesTabModel
struct MatchesTabModel: Codable {
    let typeMatches: [TypeMatchMatchesTab?]?
    let filters: FiltersMatchesTab?
    let appIndex: AppIndexMatchesTab?
    let responseLastUpdated: DynamicObject?
}

// MARK: - AppIndex
struct AppIndexMatchesTab: Codable {
    let seoTitle, webURL: DynamicObject?
}

// MARK: - Filters
struct FiltersMatchesTab: Codable {
    let matchType: [DynamicObject?]
}

// MARK: - TypeMatch
struct TypeMatchMatchesTab: Codable {
    let matchType: DynamicObject?
    let seriesMatches: [SeriesMatchMatchesTab?]?
}

// MARK: - SeriesMatch
struct SeriesMatchMatchesTab: Codable {
    let seriesAdWrapper: SeriesAdWrapperMatchesTab
}

// MARK: - SeriesAdWrapper
struct SeriesAdWrapperMatchesTab: Codable {
    let seriesID: DynamicObject?
    let seriesName: DynamicObject?
    let matches: [DynamicObject?]

    enum CodingKeys: String, CodingKey {
        case seriesID = "seriesId"
        case seriesName, matches
    }
}

// MARK: - Match
struct MatchMatchesTab: Codable {
    let matchInfo: MatchInfoMatchesTab
}

// MARK: - MatchInfo
struct MatchInfoMatchesTab: Codable {
    let matchID, seriesID: DynamicObject?
    let seriesName, matchDesc: DynamicObject?
    let matchFormat: DynamicObject?
    let startDate, endDate: DynamicObject?
    let state: DynamicObject?
    let status: DynamicObject?
    let team1, team2: TeamMatchesTab
    let venueInfo: VenueInfoMatchesTab
    let seriesStartDt, seriesEndDt: DynamicObject?
    let isTimeAnnounced: DynamicObject?
    let stateTitle: DynamicObject?
    let isFantasyEnabled: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case seriesID = "seriesId"
        case seriesName, matchDesc, matchFormat, startDate, endDate, state, status, team1, team2, venueInfo, seriesStartDt, seriesEndDt, isTimeAnnounced, stateTitle, isFantasyEnabled
    }
}


// MARK: - Team
struct TeamMatchesTab: Codable {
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
struct VenueInfoMatchesTab: Codable {
    let id: DynamicObject?
    let ground, city: DynamicObject?
    let timezone: DynamicObject?
    let latitude, longitude: DynamicObject?
}
