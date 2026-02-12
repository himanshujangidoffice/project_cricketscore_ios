//
//  RegisterModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 30/03/25.
//

import Foundation

// MARK: - RegisterModel
struct RegisterModel: Codable {
    let status: DynamicObject?
    let msg: DynamicObject?
    let data: RegisterData?
    let errors: DynamicObject?
}

// MARK: - DataClass
struct RegisterData: Codable {
    let mobileVerify: DynamicObject?
    let role: DynamicObject?
    let id: DynamicObject?
    let name, email, mobileNo: DynamicObject?
    let otp: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case mobileVerify = "mobile_verify"
        case role, id, name, email
        case mobileNo = "mobile_no"
        case otp
    }
}
