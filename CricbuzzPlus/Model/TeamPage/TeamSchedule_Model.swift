//
//  TeamSchedule_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 02/09/24.
//

import Foundation

struct TeamScheduleListModel: Codable {
    let teamMatchesData: [TeamMatchesDatum_TeamSchedule?]?
}

struct TeamMatchesDatum_TeamSchedule: Codable {
    let matchDetailsMap: MatchDetailsMap_TeamSchedule?
}

struct MatchDetailsMap_TeamSchedule: Codable {
    let key: DynamicObject?
    let match: [Match_TeamSchedule?]?
    let seriesID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case key, match
        case seriesID = "seriesId"
    }
}

struct Match_TeamSchedule: Codable {
    let matchInfo: MatchInfo_TeamSchedule?
}

struct MatchInfo_TeamSchedule: Codable {
    let matchID, seriesID: DynamicObject?
    let seriesName, matchDesc: DynamicObject?
    let matchFormat: DynamicObject?
    let startDate, endDate: DynamicObject?
    let state: DynamicObject?
    let status: DynamicObject?
    let team1, team2: Team_TeamSchedule?
    let venueInfo: VenueInfo_TeamSchedule?
    let seriesStartDt, seriesEndDt: DynamicObject?
    let isTimeAnnounced: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case seriesID = "seriesId"
        case seriesName, matchDesc, matchFormat, startDate, endDate, state, status, team1, team2, venueInfo, seriesStartDt, seriesEndDt, isTimeAnnounced
    }
}

struct Team_TeamSchedule: Codable {
    let teamID: DynamicObject?
    let teamName: DynamicObject?
    let teamSName: DynamicObject?
    let imageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamName, teamSName
        case imageID = "imageId"
    }
}

struct VenueInfo_TeamSchedule: Codable {
    let id: DynamicObject?
    let ground, city, timezone: DynamicObject?
}
