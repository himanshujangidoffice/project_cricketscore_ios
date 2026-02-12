//
//  withdrawModel.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 02/07/24.
//

import Foundation


// MARK: - Welcome
struct WithdrawModel: Codable {
    let data: DataWithdrawModel?
    let msg: DynamicObject?
    let status: DynamicObject?
}

// MARK: - DataClass
struct DataWithdrawModel: Codable {
    let amount: DynamicObject?
    let status, title, type: DynamicObject?
    let userDetails: UserDetails?
    let userID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case amount, status, title, type, userDetails
        case userID = "userId"
    }
}

// MARK: - UserDetails
struct UserDetails: Codable {
    let amount: DynamicObject?
}
