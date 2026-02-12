//
//  ArchiveDetails_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 03/09/24.
//

import Foundation

struct ArchiveDetailsModel: Codable {
    let seriesMapProto: [SeriesMapProto_ArchiveDetails?]?
}

// MARK: - SeriesMapProto
struct SeriesMapProto_ArchiveDetails: Codable {
    let date: DynamicObject?
    let series: [Series_ArchiveDetails?]?
}

// MARK: - Series
struct Series_ArchiveDetails: Codable {
    let id: DynamicObject?
    let name, startDt, endDt: DynamicObject?
}


struct ArchiveDetailsList {
    var isHeader: Bool
    var title: String
    var seriesArchiveDetails: Series_ArchiveDetails?
}
