//
//  CricbuzzUpcomingMatch_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 07/09/24.
//

import Foundation

struct UpcomingTabListModel_Cricbuzz: Codable {
    let typeMatches: [TypeMatch_UpcomingTab?]?
    let filters: Filters_UpcomingTab?
    let appIndex: AppIndex_UpcomingTab?
    let responseLastUpdated: DynamicObject?
}

struct AppIndex_UpcomingTab: Codable {
    let seoTitle, webURL: DynamicObject?
}

struct Filters_UpcomingTab: Codable {
    let matchType: [DynamicObject?]?
}

struct TypeMatch_UpcomingTab: Codable {
    let matchType: DynamicObject?
    let seriesMatches: [SeriesMatch_UpcomingTab?]?
}

struct SeriesMatch_UpcomingTab: Codable {
    let seriesAdWrapper: SeriesAdWrapper_UpcomingTab?
}

struct SeriesAdWrapper_UpcomingTab: Codable {
    let seriesID: DynamicObject?
    let seriesName: DynamicObject?
    let matches: [Match_UpcomingTab?]?
    let isLiveStreamEnabled, isFantasyHandbookEnabled: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case seriesID = "seriesId"
        case seriesName, matches, isLiveStreamEnabled, isFantasyHandbookEnabled
    }
}

struct Match_UpcomingTab: Codable {
    let matchInfo: MatchInfo_UpcomingTab?
}

struct MatchInfo_UpcomingTab: Codable {
    let matchID, seriesID: DynamicObject?
    let seriesName, matchDesc: DynamicObject?
    let matchFormat: DynamicObject?
    let startDate, endDate: DynamicObject?
    let state: DynamicObject?
    let status: DynamicObject?
    let team1, team2: Team_UpcomingTab?
    let venueInfo: VenueInfo_UpcomingTab?
    let seriesStartDt, seriesEndDt: DynamicObject?
    let isTimeAnnounced: DynamicObject?
    let stateTitle: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case seriesID = "seriesId"
        case seriesName, matchDesc, matchFormat, startDate, endDate, state, status, team1, team2, venueInfo, seriesStartDt, seriesEndDt, isTimeAnnounced, stateTitle
    }
}

struct Team_UpcomingTab: Codable {
    let teamID: DynamicObject?
    let teamName, teamSName: DynamicObject?
    let imageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamName, teamSName
        case imageID = "imageId"
    }
}

struct VenueInfo_UpcomingTab: Codable {
    let id: DynamicObject?
    let ground, city: DynamicObject?
    let timezone: DynamicObject?
    let latitude, longitude: DynamicObject?
}
