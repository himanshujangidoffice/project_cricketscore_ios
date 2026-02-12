//
//  HomeDataModel.swift
//  CricbuzzPlus
//
//  Created by Admin on 20/07/24.
//

import Foundation

// MARK: - HomeDataModel
struct HomeDataModel: Codable {
    let homepage: [Homepage]?
    let matches: [MatchElement]?
    let settingsLastUpdated, endPointsLastUpdated, adsLastUpdated, surveyLastUpdated: DynamicObject?
    let responseLastUpdated: DynamicObject?
    let quickAccessList: [QuickAccessList]?
}

// MARK: - Homepage
struct Homepage: Codable {
    var stories: Stories?
}

// MARK: - Stories
struct Stories: Codable {
    let headline: DynamicObject?
    let intro: DynamicObject?
    let context: DynamicObject?
    let itemType: DynamicObject?
    let itemID: DynamicObject?
    let appIndexURL: DynamicObject?
    let imageID: DynamicObject?
    let cardType: DynamicObject?
    let publishedTime: DynamicObject?
    let analyticsTag: DynamicObject?
    let planID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case headline, intro, context, itemType
        case itemID = "itemId"
        case appIndexURL = "appIndexUrl"
        case imageID = "imageId"
        case cardType, publishedTime, analyticsTag
        case planID = "planId"
    }
}

// MARK: - MatchElement
struct MatchElement: Codable {
    let match: MatchMatch?
}

// MARK: - MatchMatch
struct MatchMatch: Codable {
    let matchInfo: MatchInfo?
    let matchScore: MatchScore?
}

// MARK: - MatchInfo
struct MatchInfo: Codable {
    let matchID, seriesID: DynamicObject?
    let seriesName, matchDesc, matchFormat, startDate: DynamicObject?
    let endDate, state, status: DynamicObject?
    let team1, team2: Team?
    let venueInfo: VenueInfo?
    let currBatTeamID: DynamicObject?
    let isTournament: DynamicObject?
    let seriesStartDt, seriesEndDt: DynamicObject?
    let isTimeAnnounced: DynamicObject?
    let stateTitle, matchType, shortStatus: DynamicObject?
    let matchImageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case seriesID = "seriesId"
        case seriesName, matchDesc, matchFormat, startDate, endDate, state, status, team1, team2, venueInfo
        case currBatTeamID = "currBatTeamId"
        case isTournament, seriesStartDt, seriesEndDt, isTimeAnnounced, stateTitle, matchType, shortStatus
        case matchImageID = "matchImageId"
    }
}

// MARK: - Team
struct Team: Codable {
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
struct VenueInfo: Codable {
    let id: DynamicObject?
    let ground, city, timezone: DynamicObject?
}

// MARK: - MatchScore
struct MatchScore: Codable {
    let team1Score, team2Score: TeamScore?
}

// MARK: - TeamScore
struct TeamScore: Codable {
    let inngs1: Inngs1?
}

// MARK: - Inngs1
struct Inngs1: Codable {
    let inningsID, runs, wickets: DynamicObject?
    let overs: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case inningsID = "inningsId"
        case runs, wickets, overs
    }
}

// MARK: - QuickAccessList
struct QuickAccessList: Codable {
    let itemName, appIndexURL, itemType: DynamicObject?
    let imageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case itemName
        case appIndexURL = "appIndexUrl"
        case itemType
        case imageID = "imageId"
    }
}



// MARK: - MatchElement
struct FeaturedHomepage {
    var stories: Stories?
    var homepage: [Homepage] = []
}
