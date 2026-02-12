//
//  UserPoll_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 06/04/25.
//

import Foundation

// MARK: - UserPollModel
struct UserPollModel: Codable {
    let status: Bool
    let msg: DynamicObject?
    let data: DataUserPoll?
    let errors: DynamicObject?
}

// MARK: - DataClass
struct DataUserPoll: Codable {
    let toss, match: MatchUserPoll?
}

// MARK: - Match
struct MatchUserPoll: Codable {
    let myPrediction: DynamicObject?
    let matchPredictCount: DynamicObject?
    let teamAPredict, teamBPredict: DynamicObject?
    let tossPredictCount: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case myPrediction = "my_prediction"
        case matchPredictCount = "match_predict_count"
        case teamAPredict, teamBPredict
        case tossPredictCount = "toss_predict_count"
    }
}
