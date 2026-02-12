//
//  SeriesSquardPlayerList_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 31/08/24.
//

import Foundation

struct SeriesSquardPlayerListModel: Codable {
    let player: [Player_SeriesSquardPlayer?]?
}

struct Player_SeriesSquardPlayer: Codable {
    let name: DynamicObject?
    let isHeader: DynamicObject?
    let id, role: DynamicObject?
    let imageID: DynamicObject?
    let battingStyle: DynamicObject?
    let bowlingStyle: DynamicObject?
    let captain: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case name, isHeader, id, role
        case imageID = "imageId"
        case battingStyle, bowlingStyle, captain
    }
}

