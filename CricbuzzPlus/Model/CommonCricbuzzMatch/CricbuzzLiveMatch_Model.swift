//
//  CricbuzzLiveMatch_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 07/09/24.
//

import Foundation


struct LiveTabListModel_Cricbuzz: Codable {
    let typeMatches: [TypeMatch_LiveTab?]?
    let filters: Filters_LiveTab?
    let responseLastUpdated: DynamicObject?
}

struct Filters_LiveTab: Codable {
    let matchType: [DynamicObject?]?
}

struct TypeMatch_LiveTab: Codable {
    let matchType: DynamicObject?
    let seriesMatches: [SeriesMatch_LiveTab?]?
}

struct SeriesMatch_LiveTab: Codable {
    let seriesAdWrapper: SeriesAdWrapper_LiveTab?
}

struct SeriesAdWrapper_LiveTab: Codable {
    let seriesID: DynamicObject?
    let seriesName: DynamicObject?
    let matches: [Match_LiveTab?]?
    let isFantasyHandbookEnabled: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case seriesID = "seriesId"
        case seriesName, matches, isFantasyHandbookEnabled
    }
}

struct Match_LiveTab: Codable {
    let matchInfo: MatchInfo_LiveTab?
    let matchScore: MatchScore_LiveTab?
}

struct MatchInfo_LiveTab: Codable {
    let matchID, seriesID: DynamicObject?
    let seriesName, matchDesc, matchFormat, startDate: DynamicObject?
    let endDate, state, status: DynamicObject?
    let team1, team2: Team_LiveTab?
    let venueInfo: VenueInfo_LiveTab?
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

struct Team_LiveTab: Codable {
    let teamID: DynamicObject?
    let teamName, teamSName: DynamicObject?
    let imageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamName, teamSName
        case imageID = "imageId"
    }
}

struct VenueInfo_LiveTab: Codable {
    let id: DynamicObject?
    let ground, city, timezone, latitude: DynamicObject?
    let longitude: DynamicObject?
}

struct MatchScore_LiveTab: Codable {
    let team1Score: Team1Score_LiveTab?
    let team2Score: Team2Score_LiveTab?
}

struct Team1Score_LiveTab: Codable {
    let inngs1: Inngs_LiveTab?
    let inngs2: Inngs_LiveTab?
}

struct Inngs_LiveTab: Codable {
    let inningsID, runs, wickets: DynamicObject?
    let overs: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case inningsID = "inningsId"
        case runs, wickets, overs
    }
}

struct Team2Score_LiveTab: Codable {
    let inngs1: Inngs_LiveTab?
}
