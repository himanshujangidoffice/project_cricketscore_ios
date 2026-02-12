//
//  DocVerification_Model.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 30/06/24.
//

import Foundation

// MARK: - Welcome
struct DocVerificationModel: Codable {
    let status: Bool
    let msg: String
    let data: DataDocVerification?
    let errors: DynamicObject?
}

// MARK: - DataClass
struct DataDocVerification: Codable {
    let id: DynamicObject?
    let userID, aadharFront, aadharBack, aadharNumber: DynamicObject?
    let aadharVerify: DynamicObject?
    let panCardImg, panName, panNumber, dob: DynamicObject?
    let panVerify: DynamicObject?
    let accountHolderName, bankPassbook, bankName, ifscCode: DynamicObject?
    let accountNumber: DynamicObject?
    let accountVerify, upiNumber, createdAt, updatedAt: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id
        case userID = "userId"
        case aadharFront, aadharBack, aadharNumber, aadharVerify, panCardImg, panName, panNumber, dob, panVerify, accountHolderName, bankPassbook, bankName, ifscCode, accountNumber, accountVerify, upiNumber, createdAt, updatedAt
    }
}

