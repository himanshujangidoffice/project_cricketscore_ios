//
//  ExpertTab_Model.swift
//  CricbuzzPlus
//
//  Created by Admin on 29/07/24.
//

import Foundation

struct PollModel {
    var series : String
    var dateTime : String
    var venue : String
    var team_A_SortName : String
    var team_B_SortName : String
    var team_A_name : String
    var team_B_name : String
    var teamAImg : String
    var teamBImg : String
    var totalPoll : Int
    var yourVote : String
    var voteA : Int
    var voteB : Int
    var voteTie : Int
    var winningPercentage_A : Double
    var winningPercentage_B : Double
    var winningPercentage_Tie : Double
    //var voteGive: String
    //var yourVoteName:String
    var matchID:String
}



struct VoteGiven {
    var voteGive: Bool
    var matchID: String
    var yourVoteName: String
}
