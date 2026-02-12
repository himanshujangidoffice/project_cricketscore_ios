//
//  QuotesModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 12/01/25.
//

import Foundation

struct QuotesModel: Codable {
    let quotes: [Quote?]?
}

struct Quote: Codable {
    let quoteID: DynamicObject
    let rawHTML, content: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case quoteID = "quoteId"
        case rawHTML = "rawHtml"
        case content
    }
}
