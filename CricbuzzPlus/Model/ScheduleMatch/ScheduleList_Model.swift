//
//  ScheduleList_Model.swift
//  Demo
//
//  Created by Admin on 03/09/24.
//

import Foundation

struct ScheduleListModel: Codable {
    let matchScheduleMap: [MatchScheduleMap_ScheduleList?]?
    let startDt: [DynamicObject?]
}

struct MatchScheduleMap_ScheduleList: Codable {
    let scheduleAdWrapper: ScheduleAdWrapper_ScheduleList
}

struct ScheduleAdWrapper_ScheduleList: Codable {
    let date: DynamicObject?
    let matchScheduleList: [MatchScheduleList_ScheduleList?]?
    let longDate: DynamicObject?
}

struct MatchScheduleList_ScheduleList: Codable {
    let seriesName: DynamicObject?
    let matchInfo: [MatchInfo_ScheduleList?]?
    let seriesID: DynamicObject?
    let seriesCategory: DynamicObject?
    let seriesHomeCountry: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case seriesName, matchInfo
        case seriesID = "seriesId"
        case seriesCategory, seriesHomeCountry
    }
}

struct MatchInfo_ScheduleList: Codable {
    let matchID, seriesID: DynamicObject?
    let matchDesc: DynamicObject?
    let matchFormat: DynamicObject?
    let startDate, endDate: DynamicObject?
    let team1, team2: Team_ScheduleList
    let venueInfo: VenueInfo_ScheduleList
    let isFantasyHandbookEnabled: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case seriesID = "seriesId"
        case matchDesc, matchFormat, startDate, endDate, team1, team2, venueInfo, isFantasyHandbookEnabled
    }
}

struct Team_ScheduleList: Codable {
    let teamID: DynamicObject?
    let teamName, teamSName: DynamicObject?
    let imageID: DynamicObject?
    let isFullMember: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamName, teamSName
        case imageID = "imageId"
        case isFullMember
    }
}

struct VenueInfo_ScheduleList: Codable {
    let ground, city, country: DynamicObject?
    let timezone: DynamicObject?
}

struct ScheduleListModelArray {
    var cellType: CellType
    var mainTitle: String?
    var subTitel: String?
    var matchInfo: MatchInfo_ScheduleList?
}


enum CellType {
    case MainTitle
    case SubTitle
    case DetailCEll
}
