//
//  SeriesVenuesList_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 29/08/24.
//

import Foundation

// MARK: - SeriesVenuesListModel
struct SeriesVenuesListModel: Codable {
    let seriesVenue: [SeriesVenue?]
    let seriesID: DynamicObject?
    let seriesName: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case seriesVenue
        case seriesID = "seriesId"
        case seriesName
    }
}

// MARK: - SeriesVenue
struct SeriesVenue: Codable {
    let id: DynamicObject?
    let ground, city, country, imageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, ground, city, country
        case imageID = "imageId"
    }
}
