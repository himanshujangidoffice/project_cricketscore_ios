//
//  BrowsePlayerList_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 02/09/24.
//

import Foundation

// MARK: - TeamStatDetailListModel
struct BrowsePlayerListModel: Codable {
    let player: [Player_BrowsePlayerList?]?
    let category: DynamicObject?
}

// MARK: - Player
struct Player_BrowsePlayerList: Codable {
    let id, name: DynamicObject?
    let teamName: DynamicObject?
    let faceImageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, name, teamName
        case faceImageID = "faceImageId"
    }
}

