//
//  AllExpertsList_Model.swift
//  CricbuzzPlus
//
//  Created by Admin on 29/07/24.
//

import Foundation

// MARK: - Welcome
struct AllExpertsList_Model: Codable {
    let data: [DataAllExpertsList]
    let status: Bool
    let message: String
}

// MARK: - Datum
struct DataAllExpertsList: Codable {
    let id: Int
    let name, email: DynamicObject?
    let profilepicture: DynamicObject?
    let points, tossPoint: Int
    let predicationPrecent: Int

    enum CodingKeys: String, CodingKey {
        case id, name, email
        case profilepicture,tossPoint, points
        case predicationPrecent
    }
}

