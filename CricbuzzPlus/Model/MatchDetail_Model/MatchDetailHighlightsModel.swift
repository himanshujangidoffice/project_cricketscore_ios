//
//  MatchDetailHighlightsModel.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 25/08/24.
//

import Foundation

// MARK: - MatchDetailHighlightsModel
struct MatchDetailHighlightsModel: Codable {
    let commentaryList: [CommentaryList_Highlights]
    let matchHeader: MatchHeader_Highlights?
}

// MARK: - CommentaryList
struct CommentaryList_Highlights: Codable {
    let commText: DynamicObject?
    let timestamp, ballNbr: DynamicObject?
    let overNumber: DynamicObject?
    let inningsID: DynamicObject?
    let event, batTeamName: DynamicObject?
    let commentaryFormats: CommentaryFormats_Highlights?
    let overSeparator: OverSeparator_Highlights?

    enum CodingKeys: String, CodingKey {
        case commText, timestamp, ballNbr, overNumber
        case inningsID = "inningsId"
        case event, batTeamName, commentaryFormats, overSeparator
    }
}

// MARK: - CommentaryFormats
struct CommentaryFormats_Highlights: Codable {
    let bold: Bold_Highlights?
}

// MARK: - Bold
struct Bold_Highlights: Codable {
    let formatID, formatValue: [DynamicObject?]

    enum CodingKeys: String, CodingKey {
        case formatID = "formatId"
        case formatValue
    }
}

// MARK: - OverSeparator
struct OverSeparator_Highlights: Codable {
    let score, wickets, inningsID: DynamicObject?
    let oSummary: DynamicObject?
    let runs: DynamicObject?
    let batStrikerIDS: [DynamicObject?]
    let batStrikerNames: [DynamicObject?]
    let batStrikerRuns, batStrikerBalls: DynamicObject?
    let batNonStrikerIDS: [DynamicObject?]
    let batNonStrikerNames: [DynamicObject?]
    let batNonStrikerRuns, batNonStrikerBalls: DynamicObject?
    let bowlIDS: [DynamicObject?]
    let bowlNames: [DynamicObject?]
    let bowlOvers, bowlMaidens, bowlRuns, bowlWickets: DynamicObject?
    let timestamp: DynamicObject?
    let overNum: DynamicObject?
    let batTeamName, event: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case score, wickets
        case inningsID = "inningsId"
        case oSummary = "o_summary"
        case runs
        case batStrikerIDS = "batStrikerIds"
        case batStrikerNames, batStrikerRuns, batStrikerBalls
        case batNonStrikerIDS = "batNonStrikerIds"
        case batNonStrikerNames, batNonStrikerRuns, batNonStrikerBalls
        case bowlIDS = "bowlIds"
        case bowlNames, bowlOvers, bowlMaidens, bowlRuns, bowlWickets, timestamp, overNum, batTeamName, event
    }
}

// MARK: - MatchHeader
struct MatchHeader_Highlights: Codable {
    let matchID: DynamicObject?
    let matchDescription, matchFormat, matchType: DynamicObject?
    let complete, domestic: DynamicObject?
    let matchStartTimestamp, matchCompleteTimestamp: DynamicObject?
    let dayNight: DynamicObject?
    let year: DynamicObject?
    let state, status: DynamicObject?
    let tossResults: TossResults_Highlights?
    let result: Result_Highlights?
    let revisedTarget: RevisedTarget_Highlights
    let playersOfTheMatch: [PlayersOfTheMatch_Highlights]
    //let playersOfTheSeries: [DynamicObject?]
    let matchTeamInfo: [MatchTeamInfo_Highlights]
    let isMatchNotCovered: DynamicObject?
    let team1, team2: Team_Highlights?
    let seriesDesc: DynamicObject?
    let seriesID: DynamicObject?
    let seriesName, alertType: DynamicObject?
    let livestreamEnabled: DynamicObject?

    enum CodingKeys: String, CodingKey {
        //case playersOfTheSeries
        case matchID = "matchId"
        case matchDescription, matchFormat, matchType, complete, domestic, matchStartTimestamp, matchCompleteTimestamp, dayNight, year, state, status, tossResults, result, revisedTarget, playersOfTheMatch, matchTeamInfo, isMatchNotCovered, team1, team2, seriesDesc
        case seriesID = "seriesId"
        case seriesName, alertType, livestreamEnabled
    }
}

// MARK: - MatchTeamInfo
struct MatchTeamInfo_Highlights: Codable {
    let battingTeamID: DynamicObject?
    let battingTeamShortName: DynamicObject?
    let bowlingTeamID: DynamicObject?
    let bowlingTeamShortName: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case battingTeamID = "battingTeamId"
        case battingTeamShortName
        case bowlingTeamID = "bowlingTeamId"
        case bowlingTeamShortName
    }
}

// MARK: - PlayersOfTheMatch
struct PlayersOfTheMatch_Highlights: Codable {
    let id: DynamicObject?
    let name, fullName, nickName: DynamicObject?
    let captain, keeper, substitute: DynamicObject?
    let teamName: DynamicObject?
    let faceImageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, name, fullName, nickName, captain, keeper, substitute, teamName
        case faceImageID = "faceImageId"
    }
}

// MARK: - Result
struct Result_Highlights: Codable {
    let resultType, winningTeam: DynamicObject?
    let winningteamID, winningMargin: DynamicObject?
    let winByRuns, winByInnings: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case resultType, winningTeam
        case winningteamID = "winningteamId"
        case winningMargin, winByRuns, winByInnings
    }
}

// MARK: - RevisedTarget
struct RevisedTarget_Highlights: Codable {
    let reason: DynamicObject?
}

// MARK: - Team
struct Team_Highlights: Codable {
    let id: DynamicObject?
    let name: DynamicObject?
    let playerDetails: [DynamicObject?]
    let shortName: DynamicObject?
}

// MARK: - TossResults
struct TossResults_Highlights: Codable {
    let tossWinnerID: DynamicObject?
    let tossWinnerName, decision: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case tossWinnerID = "tossWinnerId"
        case tossWinnerName, decision
    }
}

