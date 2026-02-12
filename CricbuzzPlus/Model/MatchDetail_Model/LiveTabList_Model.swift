//
//  LiveTabList_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 06/09/24.
//

import Foundation


struct LiveTabListModel: Codable {
    let commentaryList: [CommentaryList_LiveTabList?]?
    let matchHeader: MatchHeader_LiveTabList?
    let miniscore: Miniscore_LiveTabList?
    //let commentarySnippetList: [JSONAny]
    let page: String
    let enableNoContent: Bool
    //let matchVideos: [JSONAny]
    let responseLastUpdated: Int
}

struct CommentaryList_LiveTabList: Codable {
    let commText: DynamicObject?
    let timestamp, ballNbr, inningsID: DynamicObject?
    let event: DynamicObject?
    let batTeamName: DynamicObject?
    let commentaryFormats: CommentaryFormats_LiveTabList?
    let overNumber: DynamicObject?
    let overSeparator: OverSeparator_LiveTabList?

    enum CodingKeys: String, CodingKey {
        case commText, timestamp, ballNbr
        case inningsID = "inningsId"
        case event, batTeamName, commentaryFormats, overNumber, overSeparator
    }
}

struct CommentaryFormats_LiveTabList: Codable {
    let bold: Bold_LiveTabList?
}

struct Bold_LiveTabList: Codable {
    let formatID: [DynamicObject?]?
    let formatValue: [DynamicObject?]?

    enum CodingKeys: String, CodingKey {
        case formatID = "formatId"
        case formatValue
    }
}

struct OverSeparator_LiveTabList: Codable {
    let score, wickets, inningsID: DynamicObject?
    let oSummary: DynamicObject?
    let runs: DynamicObject?
    let batStrikerIDS: [DynamicObject?]?
    let batStrikerNames: [DynamicObject?]?
    let batStrikerRuns, batStrikerBalls: DynamicObject?
    let batNonStrikerIDS: [DynamicObject?]?
    let batNonStrikerNames: [DynamicObject?]?
    let batNonStrikerRuns, batNonStrikerBalls: DynamicObject?
    let bowlIDS: [DynamicObject?]?
    let bowlNames: [DynamicObject?]?
    let bowlOvers, bowlMaidens, bowlRuns, bowlWickets: DynamicObject?
    let timestamp: DynamicObject?
    let overNum: DynamicObject?
    let batTeamName: DynamicObject?
    let event: DynamicObject?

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

struct MatchHeader_LiveTabList: Codable {
    let matchID: DynamicObject?
    let matchDescription, matchFormat, matchType: DynamicObject?
    let complete, domestic: DynamicObject?
    let matchStartTimestamp, matchCompleteTimestamp: DynamicObject?
    let dayNight: DynamicObject?
    let year: DynamicObject?
    let state, status: DynamicObject?
    let tossResults: TossResults_LiveTabList?
    let result: Result_LiveTabList?
    let revisedTarget: RevisedTarget_LiveTabList?
    let playersOfTheMatch: [PlayersOfTheMatch_LiveTabList?]?
    //let playersOfTheSeries: [JSONAny]
    let matchTeamInfo: [MatchTeamInfo_LiveTabList?]?
    let isMatchNotCovered: DynamicObject?
    let team1, team2: Team_LiveTabList?
    let seriesDesc: DynamicObject?
    let seriesID: DynamicObject?
    let seriesName, alertType: DynamicObject?
    let livestreamEnabled: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case matchDescription, matchFormat, matchType, complete, domestic, matchStartTimestamp, matchCompleteTimestamp, dayNight, year, state, status, tossResults, result, revisedTarget, playersOfTheMatch, matchTeamInfo, isMatchNotCovered, team1, team2, seriesDesc
        case seriesID = "seriesId"
        case seriesName, alertType, livestreamEnabled
        //case playersOfTheSeries
    }
}

struct MatchTeamInfo_LiveTabList: Codable {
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

struct PlayersOfTheMatch_LiveTabList: Codable {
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

struct Result_LiveTabList: Codable {
    let resultType, winningTeam: DynamicObject?
    let winningteamID, winningMargin: DynamicObject?
    let winByRuns, winByInnings: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case resultType, winningTeam
        case winningteamID = "winningteamId"
        case winningMargin, winByRuns, winByInnings
    }
}

struct RevisedTarget_LiveTabList: Codable {
    let reason: DynamicObject?
}

struct Team_LiveTabList: Codable {
    let id: DynamicObject?
    let name: DynamicObject?
    //let playerDetails: [JSONAny]
    let shortName: DynamicObject?
}

struct TossResults_LiveTabList: Codable {
    let tossWinnerID: DynamicObject?
    let tossWinnerName, decision: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case tossWinnerID = "tossWinnerId"
        case tossWinnerName, decision
    }
}

struct Miniscore_LiveTabList: Codable {
    let inningsID: DynamicObject?
    let batsmanStriker, batsmanNonStriker: BatsmanNStriker_LiveTabList?
    let batTeam: BatTeam_LiveTabList?
    let bowlerStriker, bowlerNonStriker: BowlerStriker_LiveTabList?
    let overs: DynamicObject?
    let recentOvsStats: DynamicObject?
    let target: DynamicObject?
    let partnerShip: PartnerShip_LiveTabList?
    let currentRunRate: DynamicObject?
    let requiredRunRate: DynamicObject?
    let lastWicket: DynamicObject?
    let matchScoreDetails: MatchScoreDetails_LiveTabList?
    let latestPerformance: [LatestPerformance_LiveTabList?]?
    let ppData: PpData_LiveTabList?
    let matchUdrs: MatchUdrs_LiveTabList?
    //let overSummaryList: [JSONAny]
    let status: DynamicObject?
    let lastWicketScore, remRunsToWin, responseLastUpdated: DynamicObject?
    let event: DynamicObject?

    enum CodingKeys: String, CodingKey {
        //case overSummaryList
        case inningsID = "inningsId"
        case batsmanStriker, batsmanNonStriker, batTeam, bowlerStriker, bowlerNonStriker, overs, recentOvsStats, target, partnerShip, currentRunRate, requiredRunRate, lastWicket, matchScoreDetails, latestPerformance, ppData, matchUdrs, status, lastWicketScore, remRunsToWin, responseLastUpdated, event
    }
}

struct BatTeam_LiveTabList: Codable {
    let teamID, teamScore, teamWkts: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case teamID = "teamId"
        case teamScore, teamWkts
    }
}

struct BatsmanNStriker_LiveTabList: Codable {
    let batBalls, batDots, batFours, batID: DynamicObject?
    let batName: DynamicObject?
    let batMins, batRuns, batSixes, batStrikeRate: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case batBalls, batDots, batFours
        case batID = "batId"
        case batName, batMins, batRuns, batSixes, batStrikeRate
    }
}

struct BowlerStriker_LiveTabList: Codable {
    let bowlID: DynamicObject?
    let bowlName: DynamicObject?
    let bowlMaidens, bowlNoballs, bowlOvs, bowlRuns: DynamicObject?
    let bowlWides, bowlWkts: DynamicObject?
    let bowlEcon: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case bowlID = "bowlId"
        case bowlName, bowlMaidens, bowlNoballs, bowlOvs, bowlRuns, bowlWides, bowlWkts, bowlEcon
    }
}

struct LatestPerformance_LiveTabList: Codable {
    let runs, wkts: DynamicObject?
    let label: DynamicObject?
}

struct MatchScoreDetails_LiveTabList: Codable {
    let matchID: DynamicObject?
    let inningsScoreList: [InningsScoreList_LiveTabList?]?
    let tossResults: TossResults_LiveTabList?
    let matchTeamInfo: [MatchTeamInfo_LiveTabList?]?
    let isMatchNotCovered: DynamicObject?
    let matchFormat, state, customStatus: DynamicObject?
    let highlightedTeamID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case inningsScoreList, tossResults, matchTeamInfo, isMatchNotCovered, matchFormat, state, customStatus
        case highlightedTeamID = "highlightedTeamId"
    }
}

struct InningsScoreList_LiveTabList: Codable {
    let inningsID, batTeamID: DynamicObject?
    let batTeamName: DynamicObject?
    let score, wickets: DynamicObject?
    let overs: DynamicObject?
    let isDeclared, isFollowOn: DynamicObject?
    let ballNbr: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case inningsID = "inningsId"
        case batTeamID = "batTeamId"
        case batTeamName, score, wickets, overs, isDeclared, isFollowOn, ballNbr
    }
}

struct MatchUdrs_LiveTabList: Codable {
    let matchID, inningsID: DynamicObject?
    let timestamp: DynamicObject?
    let team1ID, team1Remaining, team1Successful, team1Unsuccessful: DynamicObject?
    let team2ID, team2Remaining, team2Successful, team2Unsuccessful: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case inningsID = "inningsId"
        case timestamp
        case team1ID = "team1Id"
        case team1Remaining, team1Successful, team1Unsuccessful
        case team2ID = "team2Id"
        case team2Remaining, team2Successful, team2Unsuccessful
    }
}

struct PartnerShip_LiveTabList: Codable {
    let balls, runs: DynamicObject?
}

struct PpData_LiveTabList: Codable {
    let pp1: Pp1_LiveTabList?

    enum CodingKeys: String, CodingKey {
        case pp1 = "pp_1"
    }
}

struct Pp1_LiveTabList: Codable {
    let ppID: DynamicObject?
    let ppOversFrom: DynamicObject?
    let ppOversTo: DynamicObject?
    let ppType: DynamicObject?
    let runsScored: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case ppID = "ppId"
        case ppOversFrom, ppOversTo, ppType, runsScored
    }
}

