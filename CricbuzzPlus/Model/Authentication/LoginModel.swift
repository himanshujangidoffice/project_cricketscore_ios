//
//  LoginModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 30/03/25.
//

import Foundation

// MARK: - LoginModel
struct LoginModel: Codable {
    let status: DynamicObject?
    let msg: DynamicObject?
    let data: LoginData?
    let token: DynamicObject?
}

// MARK: - DataClass
struct LoginData: Codable {
    let id: DynamicObject?
    let name, email, mobileNo, password: DynamicObject?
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
    let referID: DynamicObject?
    let referBy: DynamicObject?
    let role, createdAt, updatedAt: DynamicObject?
    let prize: LoginPrize?
    let token: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, name, email
        case mobileNo = "mobile_no"
        case password, otp, otpexpiry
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
        case referBy, role, createdAt, updatedAt, prize, token
    }
}

// MARK: - Prize
struct LoginPrize: Codable {
    let id, firstPrize, secondPrize, thirdPrize: DynamicObject?
    let fourthPrize, referAmount: DynamicObject?
    let whatsappNumber, telegram, createdAt, updatedAt: DynamicObject?
}

