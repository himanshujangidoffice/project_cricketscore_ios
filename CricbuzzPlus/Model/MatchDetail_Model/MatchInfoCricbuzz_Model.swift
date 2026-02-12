//
//  MatchInfoCricbuzz_Model.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 07/09/24.
//

import Foundation

struct MatchInfoCricbuzzModel: Codable {
    let matchInfo: MatchInfo_MatchInfoCricbuzz?
    let venueInfo: VenueInfo_MatchInfoCricbuzz?
    let broadcastInfo: [BroadcastInfo_MatchInfoCricbuzz?]?
}

struct BroadcastInfo_MatchInfoCricbuzz: Codable {
    let country: DynamicObject?
    let broadcaster: [Broadcaster_MatchInfoCricbuzz?]?
}

struct Broadcaster_MatchInfoCricbuzz: Codable {
    let broadcastType, value: DynamicObject?
}

struct MatchInfo_MatchInfoCricbuzz: Codable {
    let matchID: DynamicObject?
    let matchDescription, matchFormat, matchType: DynamicObject?
    let complete, domestic: DynamicObject?
    let matchStartTimestamp, matchCompleteTimestamp: DynamicObject?
    let dayNight: DynamicObject?
    let year: DynamicObject?
    let state: DynamicObject?
    let team1, team2: Team_MatchInfoCricbuzz?
    let series: Series_MatchInfoCricbuzz?
    let umpire1, umpire2, umpire3, referee: Referee_MatchInfoCricbuzz?
    let tossResults: TossResults_MatchInfoCricbuzz?
    let result: Result_MatchInfoCricbuzz?
    let venue: Venue_MatchInfoCricbuzz?
    let status: DynamicObject?
    let playersOfTheMatch: [PlayersOfTheMatch_MatchInfoCricbuzz?]?
    //let playersOfTheSeries: [DynamicObject?]?
    let revisedTarget: RevisedTarget_MatchInfoCricbuzz?
    let matchTeamInfo: [MatchTeamInfo_MatchInfoCricbuzz?]?
    let isMatchNotCovered: DynamicObject?
    let hysEnabled: DynamicObject?
    let livestreamEnabled, isFantasyEnabled: DynamicObject?
    let livestreamEnabledGeo: [DynamicObject?]?
    let alertType, shortStatus: DynamicObject?
    let matchImageID: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case matchID = "matchId"
        case matchDescription, matchFormat, matchType, complete, domestic, matchStartTimestamp, matchCompleteTimestamp, dayNight, year, state, team1, team2, series, umpire1, umpire2, umpire3, referee, tossResults, result, venue, status, playersOfTheMatch, revisedTarget, matchTeamInfo, isMatchNotCovered
        case hysEnabled = "HYSEnabled"
        case livestreamEnabled, isFantasyEnabled, livestreamEnabledGeo, alertType, shortStatus
        case matchImageID = "matchImageId"
        //case playersOfTheSeries
    }
}

struct Result_MatchInfoCricbuzz: Codable {
    let resultType, winningTeam: DynamicObject?
    let winningteamID, winningMargin: DynamicObject?
    let winByRuns, winByInnings: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case resultType, winningTeam
        case winningteamID = "winningteamId"
        case winningMargin, winByRuns, winByInnings
    }
}

struct MatchTeamInfo_MatchInfoCricbuzz: Codable {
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

struct PlayersOfTheMatch_MatchInfoCricbuzz: Codable {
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

struct Referee_MatchInfoCricbuzz: Codable {
    let id: DynamicObject?
    let name, country: DynamicObject?
}

struct RevisedTarget_MatchInfoCricbuzz: Codable {
    let reason: DynamicObject?
}

struct Series_MatchInfoCricbuzz: Codable {
    let id: DynamicObject?
    let name, seriesType: DynamicObject?
    let startDate, endDate: DynamicObject?
    let seriesFolder, odiSeriesResult, t20SeriesResult, testSeriesResult: DynamicObject?
    let tournament: DynamicObject?
}

struct Team_MatchInfoCricbuzz: Codable {
    let id: DynamicObject?
    let name: DynamicObject?
    let playerDetails: [PlayerDetail_MatchInfoCricbuzz?]?
    let shortName: DynamicObject?
}

struct PlayerDetail_MatchInfoCricbuzz: Codable {
    let id: DynamicObject?
    let name, fullName, nickName: DynamicObject?
    let captain: DynamicObject?
    let role: DynamicObject?
    let keeper, substitute: DynamicObject?
    let teamID: DynamicObject?
    let battingStyle: DynamicObject?
    let bowlingStyle: DynamicObject?
    let teamName: DynamicObject?
    let faceImageID: DynamicObject?
    let playingXIChange: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case id, name, fullName, nickName, captain, role, keeper, substitute
        case teamID = "teamId"
        case battingStyle, bowlingStyle, teamName
        case faceImageID = "faceImageId"
        case playingXIChange
    }
}

struct TossResults_MatchInfoCricbuzz: Codable {
    let tossWinnerID: DynamicObject?
    let tossWinnerName, decision: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case tossWinnerID = "tossWinnerId"
        case tossWinnerName, decision
    }
}

struct Venue_MatchInfoCricbuzz: Codable {
    let id: DynamicObject?
    let name, city, country, timezone: DynamicObject?
    let latitude, longitude: DynamicObject?
}

struct VenueInfo_MatchInfoCricbuzz: Codable {
    let established: DynamicObject?
    let capacity: DynamicObject?
    let knownAs: DynamicObject?
    let ends, city, country, timezone: DynamicObject?
    let homeTeam: DynamicObject?
    let floodlights: DynamicObject?
    let curator, profile: DynamicObject?
    let imageURL: DynamicObject?
    let ground: DynamicObject?
    let groundLength, groundWidth: DynamicObject?
    let otherSports: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case established, capacity, knownAs, ends, city, country, timezone, homeTeam, floodlights, curator, profile
        case imageURL = "imageUrl"
        case ground, groundLength, groundWidth, otherSports
    }
}
