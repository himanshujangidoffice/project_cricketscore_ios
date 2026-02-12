//
//  UserData_Model.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 29/06/24.
//

import Foundation

// This file was generated from JSON Schema using quicktype, do not modify it directly.
// To parse the JSON, add this file to your project and do:
//
//   let userDataModel = try? JSONDecoder().decode(UserDataModel.self, from: jsonData)

import Foundation

// MARK: - UserDataModel
struct UserDataModel: Codable {
    let msg: String
    let status: Bool
    let data: UserDataData?
}

// MARK: - DataClass
struct UserDataData: Codable {
    let id: DynamicObject?
    let name, email, mobileNo: DynamicObject?
    let otp: DynamicObject?
    let otpexpiry, loginType, socialID: DynamicObject?
    let mobileVerify: DynamicObject?
    let fcmToken, socialType, profilepicture: DynamicObject?
    let active: DynamicObject?
    let points, tossPoint: DynamicObject?
    let ratting: DynamicObject?
    let followers, tossPass, tossPred, tossFail: DynamicObject?
    let matchFail: DynamicObject?
    let email2, mobile2: DynamicObject?
    let matchPass, matchPred, amount, referamount: DynamicObject?
    let referID, referBy, role, createdAt: DynamicObject?
    let updatedAt: DynamicObject?
    let prize: UserDataPrize?

    enum CodingKeys: String, CodingKey {
        case id, name, email
        case mobileNo = "mobile_no"
        case otp, otpexpiry
        case loginType = "login_type"
        case socialID = "social_id"
        case mobileVerify = "mobile_verify"
        case fcmToken = "fcm_token"
        case socialType, profilepicture, active, points, tossPoint, ratting, followers
        case tossPass = "TossPass"
        case tossPred = "TossPred"
        case tossFail = "TossFail"
        case matchFail = "MatchFail"
        case email2, mobile2
        case matchPass = "MatchPass"
        case matchPred = "MatchPred"
        case amount, referamount
        case referID = "referId"
        case referBy, role, createdAt, updatedAt, prize
    }
}

// MARK: - Prize
struct UserDataPrize: Codable {
    let id, firstPrize, secondPrize, thirdPrize: DynamicObject?
    let fourthPrize, referAmount: DynamicObject?
    let whatsappNumber, telegram, createdAt, updatedAt: DynamicObject?
}

