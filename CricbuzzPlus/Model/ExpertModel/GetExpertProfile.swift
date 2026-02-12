//
//  GetExpertProfile.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 28/06/24.
//

import Foundation

// MARK: - Welcome
struct GetExpertProfileModel: Codable {
    let data: DataGetExpertProfile?
    let status: Bool
    let msg: String
}

// MARK: - DataClass
struct DataGetExpertProfile: Codable {
    let id: DynamicObject?
    let name, email, mobileNo, otp: DynamicObject?
    let otpexpiry, loginType, socialID, mobileVerify: DynamicObject?
    let fcmToken: DynamicObject?
    let socialType, profilepicture: DynamicObject?
    let active: Bool?
    let points, tossPoint: DynamicObject?
    let ratting: DynamicObject?
    let followers, tossFail: DynamicObject?
    let matchFail, amount: DynamicObject?
    let matchPass, matchPred, tossPass, tossPred: Int?
    let referamount: DynamicObject?
    let referID: DynamicObject?
    let referBy: DynamicObject?
    let role, createdAt, updatedAt: DynamicObject?
    let prize: Prize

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
        case matchPass = "MatchPass"
        case matchPred = "MatchPred"
        case amount, referamount
        case referID = "referId"
        case referBy, role, createdAt, updatedAt, prize
    }
}

// MARK: - Prize
struct Prize: Codable {
    let id, firstPrize, secondPrize, thirdPrize: DynamicObject?
    let fourthPrize, referAmount: DynamicObject?
    let whatsappNumber, telegram, createdAt, updatedAt: DynamicObject?
}

