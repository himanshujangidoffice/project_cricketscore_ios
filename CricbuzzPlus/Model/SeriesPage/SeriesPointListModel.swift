//
//  SeriesPointListModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 19/01/25.
//

import Foundation

// MARK: - SeriesPointListModel
struct SeriesPointListModel: Codable {
    let pointsTable: [PointsTable?]?
    let appIndex: AppIndex_PointsTable?
}

// MARK: - AppIndex
struct AppIndex_PointsTable: Codable {
    let seoTitle, webURL: DynamicObject?
}

// MARK: - PointsTable
struct PointsTable: Codable {
    let groupName: DynamicObject?
    let pointsTableInfo: [PointsTableInfo]
}

// MARK: - PointsTableInfo
struct PointsTableInfo: Codable {
    let teamID: DynamicObject?
    let teamName: DynamicObject?
    let matchesPlayed, matchesWon, matchesLost, points: DynamicObject?
    let nrr: DynamicObject?
    let teamFullName: DynamicObject?
    let teamMatches: [TeamMatch?]
    let form: [DynamicObject?]
    let teamImageID: DynamicObject?
    let noRes: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamName, matchesPlayed, matchesWon, matchesLost, points, nrr, teamFullName, teamMatches, form
        case teamImageID = "teamImageId"
        case noRes
    }
}



// MARK: - TeamMatch
struct TeamMatch: Codable {
    let opponent: DynamicObject?
    let startdt, result: DynamicObject?
    let opponentSName: DynamicObject?
    let matchID: DynamicObject?
    let matchName: DynamicObject?
    let winner: DynamicObject?
    let opponentID, opponentImageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case opponent, startdt, result, opponentSName
        case matchID = "matchId"
        case matchName, winner
        case opponentID = "opponentId"
        case opponentImageID = "opponentImageId"
    }
}

