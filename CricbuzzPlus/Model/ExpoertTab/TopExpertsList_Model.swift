//
//  TopExpertsList_Model.swift
//  CricbuzzPlus
//
//  Created by Admin on 29/07/24.
//

import Foundation

// MARK: - Welcome
struct TopExpertsList_Model: Codable {
    let data: DataTopExpertsList
    let status: Bool
    let msg: String
}

// MARK: - DataClass
struct DataTopExpertsList: Codable {
    let tossList, matchList: [ListTopExpertsList]
}

// MARK: - List
struct ListTopExpertsList: Codable {
    let id: Int
    let profilepicture: DynamicObject?
    let tossPred, points, matchPred: Int
    let name: DynamicObject?
    let predicationPrecenttoss, predicationPrecentMatch: Int

    enum CodingKeys: String, CodingKey {
        case id, profilepicture
        case tossPred = "TossPred"
        case points
        case matchPred = "MatchPred"
        case name, predicationPrecenttoss, predicationPrecentMatch
    }
}

