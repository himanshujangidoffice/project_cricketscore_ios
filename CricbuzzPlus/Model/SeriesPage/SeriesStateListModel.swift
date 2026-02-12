//
//  SeriesStateListModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 31/08/24.
//

import Foundation


// MARK: - SeriesStateListModel
struct SeriesStateListModel: Codable {
    let types: [TypeElement?]?
}

// MARK: - TypeElement
struct TypeElement: Codable {
    let header: DynamicObject?
    let value: DynamicObject?
    let category: DynamicObject?
}

