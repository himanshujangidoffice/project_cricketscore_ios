//
//  MatchOver_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 08/09/24.
//

import Foundation

// MARK: - BrowsePlayerModel
struct MatchOverModel: Codable {
    let miniscore: Miniscore_MatchOver?
    let overSepList: OverSepList_MatchOver?
    let matchHeaders: MatchHeaders_MatchOver?
    let responseLastUpdated: DynamicObject?
}

// MARK: - MatchHeaders
struct MatchHeaders_MatchOver: Codable {
    let state, status, matchFormat, matchStartTimestamp: DynamicObject?
    let teamDetails: TeamDetails_MatchOver?
    let momPlayers, mosPlayers: Players_MatchOver?
    let matchEndTimeStamp: DynamicObject?
    let seriesID: DynamicObject?
    let matchDesc, seriesName, alertType: DynamicObject?
    let tossResults: TossResults_MatchOver?
    let team1, team2: Team_MatchOver?

    enum CodingKeys: String, CodingKey {
        case state, status, matchFormat, matchStartTimestamp, teamDetails, momPlayers, mosPlayers, matchEndTimeStamp
        case seriesID = "seriesId"
        case matchDesc, seriesName, alertType, tossResults, team1, team2
    }
}

// MARK: - Players
struct Players_MatchOver: Codable {
}

// MARK: - Team
struct Team_MatchOver: Codable {
    let teamID: DynamicObject?
    let teamName: DynamicObject?
    let teamSName: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamName, teamSName
    }
}

// MARK: - TeamDetails
struct TeamDetails_MatchOver: Codable {
    let batTeamID: DynamicObject?
    let batTeamName: DynamicObject?
    let bowlTeamID: DynamicObject?
    let bowlTeamName: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case batTeamID = "batTeamId"
        case batTeamName
        case bowlTeamID = "bowlTeamId"
        case bowlTeamName
    }
}

// MARK: - TossResults
struct TossResults_MatchOver: Codable {
    let tossWinnerID: DynamicObject?
    let tossWinnerName, decision: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case tossWinnerID = "tossWinnerId"
        case tossWinnerName, decision
    }
}

// MARK: - Miniscore
struct Miniscore_MatchOver: Codable {
    let batsmanStriker, batsmanNonStriker: BatsmanNStriker_MatchOver?
    let bowlerStriker, bowlerNonStriker: BowlerStriker_MatchOver?
    let crr, rrr: DynamicObject?
    let inningsNbr, lastWkt, curOvsStats: DynamicObject?
    let inningsScores: InningsScores_MatchOver?
    let inningsID: DynamicObject?
    let performance: [Performance_MatchOver?]?
    let partnership: DynamicObject?
    let pp: Pp_MatchOver?
    let target: DynamicObject?
    let batTeamScore: BatTeamScore_MatchOver?
    let custStatus, responseLastUpdated, event: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case batsmanStriker, batsmanNonStriker, bowlerStriker, bowlerNonStriker, crr, rrr, inningsNbr, lastWkt, curOvsStats, inningsScores
        case inningsID = "inningsId"
        case performance, partnership, pp, target, batTeamScore, custStatus, responseLastUpdated, event
    }
}

// MARK: - BatTeamScore
struct BatTeamScore_MatchOver: Codable {
    let teamID, teamScore, teamWkts: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamScore, teamWkts
    }
}

// MARK: - BatsmanNStriker
struct BatsmanNStriker_MatchOver: Codable {
    let id, balls, runs, fours: DynamicObject?
    let sixes: DynamicObject?
    let strkRate, name, nickName: DynamicObject?
}

// MARK: - BowlerStriker
struct BowlerStriker_MatchOver: Codable {
    let id: DynamicObject?
    let overs: DynamicObject?
    let runs: DynamicObject?
    let economy, name: DynamicObject?
}

// MARK: - InningsScores
struct InningsScores_MatchOver: Codable {
    let inningsScore: [InningsScore_MatchOver?]?
}

// MARK: - InningsScore
struct InningsScore_MatchOver: Codable {
    let inningsID, batTeamID: DynamicObject?
    let batTeamShortName: DynamicObject?
    let runs, wickets: DynamicObject?
    let overs: DynamicObject?
    let target, balls: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case inningsID = "inningsId"
        case batTeamID = "batTeamId"
        case batTeamShortName, runs, wickets, overs, target, balls
    }
}

// MARK: - Performance
struct Performance_MatchOver: Codable {
    let runs: DynamicObject?
    let wickets: DynamicObject?
    let label: DynamicObject?
}

// MARK: - Pp
struct Pp_MatchOver: Codable {
    let powerPlay: [PowerPlay_MatchOver?]?
}

// MARK: - PowerPlay
struct PowerPlay_MatchOver: Codable {
    let id: DynamicObject?
    let ovrFrom: DynamicObject?
    let ovrTo: DynamicObject?
    let ppType: DynamicObject?
    let run: DynamicObject?
}

// MARK: - OverSepList
struct OverSepList_MatchOver: Codable {
    let overSep: [OverSep_MatchOver?]?
}

// MARK: - OverSep
struct OverSep_MatchOver: Codable {
    let score, wickets, inningsID: DynamicObject?
    let overSummary: DynamicObject?
    let runs: DynamicObject?
    let timestamp: DynamicObject?
    let overNum: DynamicObject?
    let ovrBatNames, ovrBowlNames: [DynamicObject?]?
    let battingTeamName: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case score, wickets
        case inningsID = "inningsId"
        case overSummary, runs, timestamp, overNum, ovrBatNames, ovrBowlNames, battingTeamName
    }
}
