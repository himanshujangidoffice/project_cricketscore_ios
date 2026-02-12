//
//  MatchSquad_Model.swift
//  CricbuzzPlus
//
//  Created by Admin on 28/07/24.
//

import Foundation

// MARK: - MatchDetailSquadsModel
struct MatchDetailSquadsModel: Codable {
    let team1, team2: Team1Class?
}

// MARK: - Team1Class
struct Team1Class: Codable {
    let team: TeamClass?
    let players: Players?
}

// MARK: - Players
struct Players: Codable {
    let playingXI, bench: [Bench?]?
    let squad: [SquadMatchDetail?]?
    let supportstaff: [SupportStaff?]?
    
    enum CodingKeys: String, CodingKey {
        case playingXI = "playing XI"
        case bench
        case squad = "Squad"
        case supportstaff = "support staff"
    }
}


// MARK: - Bench
struct Bench: Codable {
    let id: DynamicObject?
    let name, fullName, nickName: DynamicObject?
    let captain: DynamicObject?
    let role: DynamicObject?
    let keeper, substitute: DynamicObject?
    let teamID: DynamicObject?
    let battingStyle: DynamicObject?
    let bowlingStyle: DynamicObject?
    let faceImageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, name, fullName, nickName, captain, role, keeper, substitute
        case teamID = "teamId"
        case battingStyle, bowlingStyle
        case faceImageID = "faceImageId"
    }
}

//MARK: Support Staff
struct SupportStaff: Codable {
    let teamId: DynamicObject?
    let id: DynamicObject?
    let role: DynamicObject?
    let isSupportStaff: DynamicObject?
    let fullName, teamName, name, nickName: DynamicObject?
    let faceImageId: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamId
        case id
        case role
        case isSupportStaff
        case fullName, teamName, name, nickName
        case faceImageId
    }
}

// MARK: - TeamClass
struct TeamClass: Codable {
    let teamID: DynamicObject?
    let teamName, teamSName: DynamicObject?
    let imageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamName, teamSName
        case imageID = "imageId"
    }
}


//MARK: Live - Data
struct SquadMatchDetail: Codable {
    let id: DynamicObject?
    let name, fullName, nickName: DynamicObject?
    let captain: DynamicObject?
    let role: DynamicObject?
    let keeper, substitute: DynamicObject?
    let teamID: DynamicObject?
    let battingStyle: DynamicObject?
    let bowlingStyle: DynamicObject?
    let faceImageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, name, fullName, nickName, captain, role, keeper, substitute
        case teamID = "teamId"
        case battingStyle, bowlingStyle
        case faceImageID = "faceImageId"
    }
}

