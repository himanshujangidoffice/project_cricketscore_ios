//
//  BrowseSeriesInternational_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 29/08/24.
//

import Foundation

struct BrowseSeriesInternational_Model: Codable {
    let seriesMapProto: [SeriesMapProtoInternational?]
    let appIndex: AppIndexInternational?
}

// MARK: - AppIndex
struct AppIndexInternational: Codable {
    let seoTitle, webURL: DynamicObject?
}

// MARK: - SeriesMapProto
struct SeriesMapProtoInternational: Codable {
    let date: DynamicObject?
    let series: [SeriesInternational?]
}

// MARK: - Series
struct SeriesInternational: Codable {
    let id: DynamicObject?
    let name, startDt, endDt: DynamicObject?
    let isFantasyHandbookEnabled: DynamicObject?
}



struct BSInternationalCustom_Model {
    let id: Int64
    let isHeader: Bool
    let titleDate: String
    let title: String
    let dateStartEnd: String
}
