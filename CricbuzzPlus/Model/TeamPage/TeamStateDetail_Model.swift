//
//  TeamStateDetail_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 02/09/24.
//

import Foundation

struct TeamStatDetailListModel: Codable {
    let filter: Filter_TeamStat?
    let headers: [DynamicObject?]?
    let values: [Value_TeamStat?]?
    let appIndex: AppIndex_TeamStat?
}

struct AppIndex_TeamStat: Codable {
    let seoTitle, webURL: DynamicObject?
}

struct Filter_TeamStat: Codable {
    let matchtype: [Matchtype_TeamStat?]?
    let team: [Team_TeamStat?]?
    let selectedMatchType, selectedTeam: DynamicObject?
}

struct Matchtype_TeamStat: Codable {
    let matchTypeID, matchTypeDesc: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchTypeID = "matchTypeId"
        case matchTypeDesc
    }
}

struct Team_TeamStat: Codable {
    let id, teamShortName: DynamicObject?
}

struct Value_TeamStat: Codable {
    let values: [DynamicObject?]?
}
