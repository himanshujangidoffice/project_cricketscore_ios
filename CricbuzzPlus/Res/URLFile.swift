//
//  URLFile.swift
//  CricbuzzPlus
//
//  Created by Admin on 20/07/24.
//

import Foundation

//var baseUrl = "http://68.183.94.44:25125"
var baseUrl = "https://blazerbob.com/cricbuzz" //MARK: Update on - 21 Dec 2024
var authToken = "ecb779212fb447b2940f4dc21fde7ae6"
let authTokenExp = "exp=1764493283~acl=/*~hmac=81267f30d2ffe4a483b1f8b553e4a3cda64fb8b10e213cfc9e071406b48ca254"


var baseURl_Old = "http://apicricketchampion.in/apiv4/"
//var apiToken = "098c75848518b201c05044f37787e6b7"
var apiToken = "0e4c9249db26a47deba80a71ea0182b0"
//let baseURlLogin = "https://backend.premiumcricketline.in/"
let baseURlLogin = "https://backend.cricbuzzplus.com/"


struct UrlConstant {
    
    private(set) var homeURL = "\(baseUrl)/home"
    private(set) var matchesUpcomingURL = "\(baseUrl)/matches/upcoming"
    private(set) var matchesLiveURL = "\(baseUrl)/matches/live"
    private(set) var newsDetailsURL = "\(baseUrl)/news/details/"
    private(set) var newsCricbuzzURL = "\(baseUrl)/news"
    private(set) var newsCategoryCricbuzzURL = "\(baseUrl)/news/category"
    private(set) var newsTopicsCricbuzzURL = "\(baseUrl)/news/topics"
    
    private(set) var matchDetailURL = "\(baseUrl)/match/"
    
    private(set) var internationalBrowseSeriesURL = "\(baseUrl)/browse/series/international"
    private(set) var leagueBrowseSeriesURL = "\(baseUrl)/browse/series/league"
    private(set) var domesticBrowseSeriesURL = "\(baseUrl)/browse/series/domestic"
    private(set) var womenBrowseSeriesURL = "\(baseUrl)/browse/series/women"
    
    
    private(set) var internationalArchivesDetailURL = "\(baseUrl)/archives/international"
    private(set) var leagueArchivesDetailURL = "\(baseUrl)/archives/league"
    private(set) var domesticArchivesDetailURL = "\(baseUrl)/archives/domestic"
    private(set) var womenArchivesDetailURL = "\(baseUrl)/archives/women"
    
    
    
    private(set) var internationalScheduleMatchURL = "\(baseUrl)/schedules/international"
    private(set) var leagueScheduleMatchURL = "\(baseUrl)/schedules/league"
    private(set) var domesticScheduleMatchURL = "\(baseUrl)/schedules/domestic"
    private(set) var womenScheduleMatchURL = "\(baseUrl)/schedules/women"
    
    private(set) var internationalBrowseTeamURL = "\(baseUrl)/browse/team/international"
    private(set) var leagueBrowseTeamURL = "\(baseUrl)/browse/team/league"
    private(set) var domesticBrowseTeamURL = "\(baseUrl)/browse/team/domestic"
    private(set) var womenBrowseTeamURL = "\(baseUrl)/browse/team/women"
    
    private(set) var photosURL = "\(baseUrl)/photos"
    private(set) var quotesURL = "\(baseUrl)/quotes"
    
    private(set) var seriesURL = "\(baseUrl)/series/"
    private(set) var venueURL = "\(baseUrl)/venue/"
    private(set) var teamURL = "\(baseUrl)/team/"
    
    private(set) var rankingsURL = "\(baseUrl)/rankings/"
    
    private(set) var browsePlayerURL = "\(baseUrl)/browse/player/"
    
    
    private(set) var playersByMatchId = "\(baseURl_Old)playersByMatchId/\(apiToken)"
    private(set) var homeListURL = "\(baseURl_Old)homeList/\(apiToken)"
    private(set) var seriesListURL = "\(baseURl_Old)seriesList/\(apiToken)"
    private(set) var newsListURL = "\(baseURl_Old)news/\(apiToken)"
    private(set) var matchesBySeriesIdURL = "\(baseURl_Old)matchesBySeriesId/\(apiToken)"
    private(set) var pointsTable = "\(baseURl_Old)pointsTable/\(apiToken)"
    private(set) var liveMatchURL = "\(baseURl_Old)liveMatch/\(apiToken)"
    private(set) var scorecardByMatchURL = "\(baseURl_Old)scorecardByMatchId/\(apiToken)"
    private(set) var squadByMatchId = "\(baseURl_Old)squadsByMatchId/\(apiToken)"
    private(set) var liveMatchList = "\(baseURl_Old)liveMatchList/\(apiToken)"
    private(set) var matchInfo = "\(baseURl_Old)matchInfo/\(apiToken)"
    private(set) var matchFancy = "\(baseURl_Old)matchFancy/\(apiToken)"
    private(set) var matchOddHistory = "\(baseURl_Old)matchOddHistory/\(apiToken)"
    private(set) var commentaryMatch = "\(baseURl_Old)commentary/\(apiToken)"
        
    private(set) var playerRanking = "\(baseURl_Old)playerRanking/\(apiToken)"
    private(set) var teamRanking = "\(baseURl_Old)teamRanking/\(apiToken)"
    
    
    private(set) var upcomingMatchesURL = "\(baseURl_Old)upcomingMatches/\(apiToken)"
    private(set) var recentMatchesURL = "\(baseURl_Old)recentMatches/\(apiToken)"
    private(set) var scorecardByMatchIdURL = "\(baseURl_Old)scorecardByMatchId/\(apiToken)"
    private(set) var playerInfoURL = "\(baseURl_Old)playerInfo/\(apiToken)"
        
    //MARK: Login Section --
    private(set) var login_EmailURl = "\(baseURlLogin)apiPublic/loginWithemail"
    private(set) var login_MobileURl = "\(baseURlLogin)apiPublic/loginWithmobile"
    private(set) var sendOtpForgetPassword_MobileURl = "\(baseURlLogin)apiPublic/sendOtpForgetPasswordmobile"
    private(set) var sendOtpForgetPassword_EmailURl = "\(baseURlLogin)apiPublic/sendOtpForgetPasswordemail"
    
    private(set) var otpVerify_EmailURl = "\(baseURlLogin)apiPublic/otpVerifywithEmail"
    private(set) var forgetPasswordemailURl = "\(baseURlLogin)apiPublic/ForgetPasswordemail"
    private(set) var ForgetPasswordnumberURL = "\(baseURlLogin)apiPublic/ForgetPasswordnumber"
    
    private(set) var userRegisterURl = "\(baseURlLogin)apiPublic/userRegister"
    private(set) var otpVerifyURl = "\(baseURlLogin)apiPublic/otpVerify"
    private(set) var socialLoginURl = "\(baseURlLogin)apiPublic/socialLogin"
    private(set) var getUserProfileURl = "\(baseURlLogin)apiPublic/getUserProfile"
    private(set) var topExpertsURl = "\(baseURlLogin)polls/topExperts"
    private(set) var allExpertsURl = "\(baseURlLogin)polls/allExperts/"
    private(set) var getExpertProfile = "\(baseURlLogin)polls/getExpertProfile"
    private(set) var fetchAllPoll = "\(baseURlLogin)polls/fetchAllPoll"
    private(set) var getUserURL = "\(baseURlLogin)api/getUser"
    private(set) var getDoucmentDetailsURL = "\(baseURlLogin)api/getDoucmentDetails"
    private(set) var withdrawalListURL = "\(baseURlLogin)api/withdrawalList"
    
    
    
    private(set) var userDeleteURL = "\(baseURlLogin)api/userDelete"
    private(set) var updateprofileURL = "\(baseURlLogin)api/updateprofile"
    
    private(set) var uploadPanCardDetailsURL = "\(baseURlLogin)api/uploadPanCardDetails"
    private(set) var uploadAadharDetailsURL = "\(baseURlLogin)api/uploadAadharDetails"
    private(set) var uploadBankDetailsURL = "\(baseURlLogin)api/uploadBankDetails"
    private(set) var uploadUpiDetailsURL = "\(baseURlLogin)api/uploadUpiDetails"
    private(set) var withdrawalAmountURL = "\(baseURlLogin)api/withdrawalAmount"
    
    private(set) var subscribeMatchDetailsURL = "\(baseURlLogin)users/subscribeMatchDetails"
    private(set) var subscribeMatchURL = "\(baseURlLogin)users/subscribeMatch"
    private(set) var fetchMatchwisePollURL = "\(baseURlLogin)polls/fetchMatchwisePoll"
    
    private(set) var pollscreatePollsURL = "\(baseURlLogin)polls/createPolls"
 
}


