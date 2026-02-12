//
//  CricbuzzRecentMatch_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 07/09/24.
//

import Foundation

struct RecentTabListModel_Cricbuzz: Codable {
    let typeMatches: [TypeMatch_RecentTab?]?
    let filters: Filters_RecentTab?
    let appIndex: AppIndex_RecentTab?
    let responseLastUpdated: DynamicObject?
}

struct AppIndex_RecentTab: Codable {
    let seoTitle, webURL: DynamicObject?
}

struct Filters_RecentTab: Codable {
    let matchType: [DynamicObject?]?
}

struct TypeMatch_RecentTab: Codable {
    let matchType: DynamicObject?
    let seriesMatches: [SeriesMatch_RecentTab?]?
}

struct SeriesMatch_RecentTab: Codable {
    let seriesAdWrapper: SeriesAdWrapper_RecentTab?
}

struct SeriesAdWrapper_RecentTab: Codable {
    let seriesID: DynamicObject?
    let seriesName: DynamicObject?
    let matches: [Match_RecentTab?]?
    let isFantasyHandbookEnabled, isLiveStreamEnabled: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case seriesID = "seriesId"
        case seriesName, matches, isFantasyHandbookEnabled, isLiveStreamEnabled
    }
}

struct Match_RecentTab: Codable {
    let matchInfo: MatchInfo_RecentTab?
    let matchScore: MatchScore_RecentTab?
}

struct MatchInfo_RecentTab: Codable {
    let matchID, seriesID: DynamicObject?
    let seriesName, matchDesc: DynamicObject?
    let matchFormat: DynamicObject?
    let startDate, endDate: DynamicObject?
    let state: DynamicObject?
    let status: DynamicObject?
    let team1, team2: Team_RecentTab?
    let venueInfo: VenueInfo_RecentTab?
    let currBatTeamID: DynamicObject?
    let seriesStartDt, seriesEndDt: DynamicObject?
    let isTimeAnnounced: DynamicObject?
    let stateTitle: DynamicObject?
    let isFantasyEnabled: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case seriesID = "seriesId"
        case seriesName, matchDesc, matchFormat, startDate, endDate, state, status, team1, team2, venueInfo
        case currBatTeamID = "currBatTeamId"
        case seriesStartDt, seriesEndDt, isTimeAnnounced, stateTitle, isFantasyEnabled
    }
}


struct Team_RecentTab: Codable {
    let teamID: DynamicObject?
    let teamName, teamSName: DynamicObject?
    let imageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamName, teamSName
        case imageID = "imageId"
    }
}

struct VenueInfo_RecentTab: Codable {
    let id: DynamicObject?
    let ground, city: DynamicObject?
    let timezone: DynamicObject?
    let latitude, longitude: DynamicObject?
}

struct MatchScore_RecentTab: Codable {
    let team1Score, team2Score: TeamScore_RecentTab?
}

struct TeamScore_RecentTab: Codable {
    let inngs1: Inngs_RecentTab?
    let inngs2: Inngs_RecentTab?
}

struct Inngs_RecentTab: Codable {
    let inningsID, runs: DynamicObject?
    let wickets: DynamicObject?
    let overs: DynamicObject?
    let isDeclared, isFollowOn: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case inningsID = "inningsId"
        case runs, wickets, overs, isDeclared, isFollowOn
    }
}
