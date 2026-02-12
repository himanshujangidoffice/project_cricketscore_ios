//
//  BrowsePlayerInfo_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 31/08/24.
//

import Foundation

// MARK: - BrowsePlayerInfoModel
struct BrowsePlayerInfoModel: Codable {
    let id, bat, bowl, name: DynamicObject?
    let nickName, role, birthPlace, intlTeam: DynamicObject?
    let teams, doB: DynamicObject?
    let image: DynamicObject?
    let bio: DynamicObject?
    let rankings: Rankings_PlayerInfo?
    let doBFormat, faceImageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, bat, bowl, name, nickName, role, birthPlace, intlTeam, teams
        case doB = "DoB"
        case image, bio, rankings
        case doBFormat = "DoBFormat"
        case faceImageID = "faceImageId"
    }
}

// MARK: - Rankings
struct Rankings_PlayerInfo: Codable {
    let bat, bowl, all: All_PlayerInfo?
}

// MARK: - All
struct All_PlayerInfo: Codable {
    let testBestRank, odiBestRank, t20BestRank, odiRank: DynamicObject?
    let t20Rank, testRank, odiDiffRank, t20DiffRank: DynamicObject?
    let testDiffRank: DynamicObject?
}
