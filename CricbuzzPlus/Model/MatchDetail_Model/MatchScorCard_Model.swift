//
//  MatchScorCard_Model.swift
//  CricbuzzPlus
//
//  Created by Admin on 28/07/24.
//

import Foundation

struct MatchDetailScorCardModel: Codable {
    let scoreCard: [ScoreCard_MatchDetailScorCard?]?
    let matchHeader: MatchHeader_MatchDetailScorCard?
    let isMatchComplete: DynamicObject?
    let status: DynamicObject?
    //let videos: [JSONAny]
    let responseLastUpdated: DynamicObject?
}

struct MatchHeader_MatchDetailScorCard: Codable {
    let matchID: DynamicObject?
    let matchDescription, matchFormat, matchType: DynamicObject?
    let complete, domestic: DynamicObject?
    let matchStartTimestamp, matchCompleteTimestamp: DynamicObject?
    let dayNight: DynamicObject?
    let year: DynamicObject?
    let state, status: DynamicObject?
    let tossResults: TossResults_MatchDetailScorCard?
    let result: Result_MatchDetailScorCard?
    let revisedTarget: RevisedTarget_MatchDetailScorCard?
    let playersOfTheMatch: [PlayersOfTheMatch_MatchDetailScorCard?]?
    //let playersOfTheSeries: [JSONAny]
    let matchTeamInfo: [MatchTeamInfo_MatchDetailScorCard?]?
    let isMatchNotCovered: DynamicObject?
    let team1, team2: Team_MatchDetailScorCard?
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

struct MatchTeamInfo_MatchDetailScorCard: Codable {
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

struct PlayersOfTheMatch_MatchDetailScorCard: Codable {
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

struct Result_MatchDetailScorCard: Codable {
    let resultType, winningTeam: DynamicObject?
    let winningteamID, winningMargin: DynamicObject?
    let winByRuns, winByInnings: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case resultType, winningTeam
        case winningteamID = "winningteamId"
        case winningMargin, winByRuns, winByInnings
    }
}

struct RevisedTarget_MatchDetailScorCard: Codable {
    let reason: DynamicObject?
}

struct Team_MatchDetailScorCard: Codable {
    let id: DynamicObject?
    let name: DynamicObject?
    //let playerDetails: [JSONAny]
    let shortName: DynamicObject?
}

struct TossResults_MatchDetailScorCard: Codable {
    let tossWinnerID: DynamicObject?
    let tossWinnerName, decision: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case tossWinnerID = "tossWinnerId"
        case tossWinnerName, decision
    }
}

struct ScoreCard_MatchDetailScorCard: Codable {
    let matchID, inningsID, timeScore: DynamicObject?
    let batTeamDetails: BatTeamDetails_MatchDetailScorCard?
    let bowlTeamDetails: BowlTeamDetails_MatchDetailScorCard?
    let scoreDetails: ScoreDetails_MatchDetailScorCard?
    let extrasData: ExtrasData_MatchDetailScorCard?
    let ppData: PpData_MatchDetailScorCard?
    let wicketsData: [WicketsDatum_MatchDetailScorCard?]?
//    let partnershipsData: [String: PartnershipsDatum_MatchDetailScorCard?]?
    let partnershipsData: [PartnershipsDatum_MatchDetailScorCard?]?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case inningsID = "inningsId"
        case timeScore, batTeamDetails, bowlTeamDetails, scoreDetails, extrasData, ppData, wicketsData, partnershipsData
    }
}

struct BatTeamDetails_MatchDetailScorCard: Codable {
    let batTeamID: DynamicObject?
    let batTeamName, batTeamShortName: DynamicObject?
    let batsmenData: [BatsmenDatum_MatchDetailScorCard?]?

    enum CodingKeys: String, CodingKey {
        case batTeamID = "batTeamId"
        case batTeamName, batTeamShortName, batsmenData
    }
}

struct BatsmenDatum_MatchDetailScorCard: Codable {
    let batID: DynamicObject?
    let batName, batShortName: DynamicObject?
    let isCaptain, isKeeper: DynamicObject?
    let runs, balls, dots, fours: DynamicObject?
    let sixes, mins: DynamicObject?
    let strikeRate: DynamicObject?
    let outDesc: DynamicObject?
    let bowlerID, fielderId1, fielderId2, fielderId3: DynamicObject?
    let ones, twos, threes, fives: DynamicObject?
    let boundaries, sixers: DynamicObject?
    let wicketCode: DynamicObject?
    let isOverseas: DynamicObject?
    let inMatchChange: DynamicObject?
    let playingXIChange: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case batID = "batId"
        case batName, batShortName, isCaptain, isKeeper, runs, balls, dots, fours, sixes, mins, strikeRate, outDesc
        case bowlerID = "bowlerId"
        case fielderId1, fielderId2, fielderId3, ones, twos, threes, fives, boundaries, sixers, wicketCode, isOverseas, inMatchChange, playingXIChange
    }
}


struct BowlTeamDetails_MatchDetailScorCard: Codable {
    let bowlTeamID: DynamicObject?
    let bowlTeamName, bowlTeamShortName: DynamicObject?
    let bowlersData: [BowlersDatum_MatchDetailScorCard?]?

    enum CodingKeys: String, CodingKey {
        case bowlTeamID = "bowlTeamId"
        case bowlTeamName, bowlTeamShortName, bowlersData
    }
}

struct BowlersDatum_MatchDetailScorCard: Codable {
    let bowlerID: DynamicObject?
    let bowlName, bowlShortName: DynamicObject?
    let isCaptain, isKeeper: DynamicObject?
    let overs: DynamicObject?
    let maidens, runs, wickets: DynamicObject?
    let economy: DynamicObject?
    let noBalls, wides, dots, balls: DynamicObject?
    let runsPerBall: DynamicObject?
    let isOverseas: DynamicObject?
    let inMatchChange: DynamicObject?
    let playingXIChange: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case bowlerID = "bowlerId"
        case bowlName, bowlShortName, isCaptain, isKeeper, overs, maidens, runs, wickets, economy
        case noBalls = "no_balls"
        case wides, dots, balls, runsPerBall, isOverseas, inMatchChange, playingXIChange
    }
}

struct ExtrasData_MatchDetailScorCard: Codable {
    let noBalls, total, byes, penalty: DynamicObject?
    let wides, legByes: DynamicObject?
}

struct PartnershipsDatum_MatchDetailScorCard: Codable {
    let bat1ID: DynamicObject?
    let bat1Name: DynamicObject?
    let bat1Runs, bat1Fours, bat1Sixes, bat2ID: DynamicObject?
    let bat2Name: DynamicObject?
    let bat2Runs, bat2Fours, bat2Sixes, totalRuns: DynamicObject?
    let totalBalls, bat1Balls, bat2Balls, bat1Ones: DynamicObject?
    let bat1Twos, bat1Threes, bat1Fives, bat1Boundaries: DynamicObject?
    let bat1Sixers, bat2Ones, bat2Twos, bat2Threes: DynamicObject?
    let bat2Fives, bat2Boundaries, bat2Sixers: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case bat1ID = "bat1Id"
        case bat1Name, bat1Runs
        case bat1Fours = "bat1fours"
        case bat1Sixes = "bat1sixes"
        case bat2ID = "bat2Id"
        case bat2Name, bat2Runs
        case bat2Fours = "bat2fours"
        case bat2Sixes = "bat2sixes"
        case totalRuns, totalBalls
        case bat1Balls = "bat1balls"
        case bat2Balls = "bat2balls"
        case bat1Ones, bat1Twos, bat1Threes, bat1Fives, bat1Boundaries, bat1Sixers, bat2Ones, bat2Twos, bat2Threes, bat2Fives, bat2Boundaries, bat2Sixers
    }
}

struct PpData_MatchDetailScorCard: Codable {
    let pp1: Pp1_MatchDetailScorCard?

    enum CodingKeys: String, CodingKey {
        case pp1 = "pp_1"
    }
}

struct Pp1_MatchDetailScorCard: Codable {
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

struct ScoreDetails_MatchDetailScorCard: Codable {
    let ballNbr: DynamicObject?
    let isDeclared, isFollowOn: DynamicObject?
    let overs: DynamicObject?
    let revisedOvers: DynamicObject?
    let runRate: DynamicObject?
    let runs, wickets: DynamicObject?
    let runsPerBall: DynamicObject?
}

struct WicketsDatum_MatchDetailScorCard: Codable {
    let batID: DynamicObject?
    let batName: DynamicObject?
    let wktNbr: DynamicObject?
    let wktOver: DynamicObject?
    let wktRuns, ballNbr: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case batID = "batId"
        case batName, wktNbr, wktOver, wktRuns, ballNbr
    }
}

