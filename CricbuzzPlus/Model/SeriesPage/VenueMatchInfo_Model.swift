//
//  VenueMatchInfo_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import Foundation

// MARK: - VenueMatchesModel
struct VenueMatchesInfoModel: Codable {
    let ground, city, country, timezone: DynamicObject?
    let established: DynamicObject?
    let capacity, knownAs, ends, homeTeam: DynamicObject?
    let floodlights: DynamicObject?
    let profile: DynamicObject?
    let imageURL: DynamicObject?
    let imageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case ground, city, country, timezone, established, capacity, knownAs, ends, homeTeam, floodlights, profile
        case imageURL = "imageUrl"
        case imageID = "imageId"
    }
}
