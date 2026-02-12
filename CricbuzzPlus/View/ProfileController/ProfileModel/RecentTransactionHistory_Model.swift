//
//  RecentTransactionHistory_Model.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 01/07/24.
//

import Foundation

// MARK: - Welcome
struct RecentTransactionHistoryModel: Codable {
    let status: Bool
    let msg: String
    let data: [DataRecentTransactionHistory]
    let errors: DynamicObject?
}

// MARK: - Datum
struct DataRecentTransactionHistory: Codable {
    let id: DynamicObject?
    let userID, title, amount: DynamicObject?
    let transactionID: DynamicObject?
    let kycID, type, status, createdAt: DynamicObject?
    let updatedAt: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id
        case userID = "userId"
        case title, amount
        case transactionID = "transactionId"
        case kycID = "kycId"
        case type, status, createdAt, updatedAt
    }
}

