//
//  BrowseTeamList_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import Foundation

struct BrowseTeamListModel: Codable {
    let list: [List_BrowseTeam]
    let appIndex: AppIndex_BrowseTeam
}

struct AppIndex_BrowseTeam: Codable {
    let seoTitle, webURL: DynamicObject?
}

struct List_BrowseTeam: Codable {
    let teamName: DynamicObject?
    let teamID: DynamicObject?
    let teamSName: DynamicObject?
    let imageID: DynamicObject?
    let countryName: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamName
        case teamID = "teamId"
        case teamSName
        case imageID = "imageId"
        case countryName
    }
}
