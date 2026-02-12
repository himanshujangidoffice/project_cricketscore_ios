//
//  PlayerRanking_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 05/09/24.
//

import Foundation

//MARK: Player Ranking
struct PlayerRankingModel: Codable {
    let status: Bool
    let msg: String
    let data: [DataPlayerRanking?]?
    let type: String
}

struct DataPlayerRanking: Codable {
    let rank: DynamicObject?
    let name, country: DynamicObject?
    let rating: DynamicObject?
}


//MARK: Team Ranking
struct TeamRankingModel: Codable {
    let status: Bool
    let msg: String
    let data: [DataTeamRanking]
    let type: String
}

// MARK: - Datum
struct DataTeamRanking: Codable {
    let rank: DynamicObject?
    let team: DynamicObject?
    let rating, point: DynamicObject?
}
