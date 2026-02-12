//
//  FatchAllPolls_Model.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 28/06/24.
//

import Foundation

// MARK: - Welcome
struct FatchAllPollsModel: Codable {
    let status: Bool
    let msg: String
    let data: [DataFatchAllPolls?]?
}

// MARK: - Datum
struct DataFatchAllPolls: Codable {
    let id, matchid: DynamicObject?
    let seriesName: DynamicObject?
    let userID: DynamicObject?
    let teamAShort, teamBShort, teamA, teamB: DynamicObject?
    let teamAImg, teamBImg: DynamicObject?
    let type: DynamicObject?
    let matchPredict: DynamicObject?
    let tossPredict: DynamicObject?
    let matchType: DynamicObject?
    let matchDate: DynamicObject?
    let active: Bool?
    let predictPassFail, matchWin, tossWin: DynamicObject?
    let createdAt, updatedAt: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, matchid, seriesName
        case userID = "userId"
        case teamAShort, teamBShort, teamA, teamB, teamAImg, teamBImg, type, matchPredict, tossPredict
        case matchType = "match_type"
        case matchDate, active, predictPassFail, matchWin, tossWin, createdAt, updatedAt
    }
}

