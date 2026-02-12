//
//  MatchDetail_INFO_Screen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit

class MatchDetail_INFO_Screen_VC: UIViewController {
    var matchType: MatchDetailType = .Live
    
    @IBOutlet var lblTitleArr: [UILabel]!
    @IBOutlet weak var lblSQUARDS_Tit: UILabel!
    
    //MARK: Info
    @IBOutlet weak var lblINFO_Title: UILabel!
    @IBOutlet weak var lbl_InfoMatch: UILabel!
    @IBOutlet weak var lbl_InfoSeries: UILabel!
    @IBOutlet weak var lbl_InfoDate: UILabel!
    @IBOutlet weak var lbl_InfoTime: UILabel!
    @IBOutlet weak var lbl_InfoToss: UILabel!
    @IBOutlet weak var lbl_InfoVenue: UILabel!
    @IBOutlet weak var lbl_InfoUmpires: UILabel!
    @IBOutlet weak var lbl_InfoThirdUmpires: UILabel!
    @IBOutlet weak var lbl_InfoReferee: UILabel!
    
    //MARK: Venue Guide
    @IBOutlet weak var lblVENUEGUIDE_Title: UILabel!
    @IBOutlet weak var lbl_VenueGuide_Stadium: UILabel!
    @IBOutlet weak var lbl_VenueGuide_City: UILabel!
    @IBOutlet weak var lbl_VenueGuide_Capacity: UILabel!
    @IBOutlet weak var lbl_VenueGuide_Ends: UILabel!
    @IBOutlet weak var lbl_VenueGuide_HostsTo: UILabel!
    
    //MARK: TV Guide In
    @IBOutlet weak var lblTVGUIDEIN_Title: UILabel!
    @IBOutlet weak var tbl_TVGuideList: UITableView!
    @IBOutlet weak var tvGuideHeight: NSLayoutConstraint!
    
    //MARK: Match Winner
    @IBOutlet weak var lblMatchWinner_Title: UILabel!
    @IBOutlet weak var lblTotlaVotes_Title: UILabel!
    @IBOutlet weak var lblTotlaTossVotes_Title: UILabel!
    @IBOutlet weak var lblTeamA: UILabel!
    @IBOutlet weak var lblTeamA_Percentge: UILabel!
    @IBOutlet weak var lblTeamB: UILabel!
    @IBOutlet weak var lblTeamB_Percentge: UILabel!
    @IBOutlet weak var lblTossWinner_Title: UILabel!
    @IBOutlet weak var lblTossTeamA: UILabel!
    @IBOutlet weak var lblTossTeamA_Percentge: UILabel!
    @IBOutlet weak var lblTossTeamB: UILabel!
    @IBOutlet weak var lblTossTeamB_Percentge: UILabel!
        
    //MARK: Teams Toss Compare
    @IBOutlet weak var lblTeamTossCompare_Title: UILabel!
    @IBOutlet weak var viewTeamAImage_TeamsToss: UIView!
    @IBOutlet weak var imgTeamA_TeamsToss: UIImageView!
    @IBOutlet weak var lblTeamA_TeamToss: UILabel!
    @IBOutlet weak var collectionTeamA_TeamToss: UICollectionView!
    @IBOutlet weak var width_TeamA_TeamToss: NSLayoutConstraint!
    
    @IBOutlet weak var viewTeamBImage_TeamsToss: UIView!
    @IBOutlet weak var imgTeamB_TeamsToss: UIImageView!
    @IBOutlet weak var lblTeamB_TeamToss: UILabel!
    @IBOutlet weak var collectionTeamB_TeamToss: UICollectionView!
    @IBOutlet weak var width_TeamB_TeamToss: NSLayoutConstraint!

    //MARK: Teams Form Compare
    @IBOutlet weak var lblTeamsForm_Title: UILabel!
    @IBOutlet weak var viewTeamAImage_TeamsForm: UIView!
    @IBOutlet weak var imgTeamA_TeamsForm: UIImageView!
    @IBOutlet weak var lblTeamA_TeamsForm: UILabel!
    @IBOutlet weak var collectionTeamA_TeamsForm: UICollectionView!
    @IBOutlet weak var width_TeamA_TeamsForm: NSLayoutConstraint!
    
    @IBOutlet weak var viewTeamBImage_TeamsForm: UIView!
    @IBOutlet weak var imgTeamB_TeamsForm: UIImageView!
    @IBOutlet weak var lblTeamB_TeamsForm: UILabel!
    @IBOutlet weak var collectionTeamB_TTeamsForm: UICollectionView!
    @IBOutlet weak var width_TeamB_TeamsForm: NSLayoutConstraint!
    
    //MARK: Teams Compare
    @IBOutlet weak var viewImageTeamA_TeamCompare: UIView!
    @IBOutlet weak var lblVsAllTeams: UILabel!
    @IBOutlet weak var imgTeamA_TeamCompare: UIImageView!
    @IBOutlet weak var lblTeamA_TeamCompare: UILabel!
    @IBOutlet weak var lblWinTeamA_TeamCompare: UILabel!
    @IBOutlet weak var lblAverageScoreTeamA_TeamCompare: UILabel!
    @IBOutlet weak var lblHighestScoreTeamA_TeamCompare: UILabel!
    @IBOutlet weak var lblLowestScoreTeamA_TeamCompare: UILabel!
    
    @IBOutlet weak var lblWin: UILabel!
    @IBOutlet weak var lblAverageScore: UILabel!
    @IBOutlet weak var lblHighestScore: UILabel!
    @IBOutlet weak var lblLowestScore: UILabel!
    
    @IBOutlet weak var viewImageTeamB_TeamCompare: UIView!
    @IBOutlet weak var lblVsAllTeamsB: UILabel!
    @IBOutlet weak var imgTeamB_TeamCompare: UIImageView!
    @IBOutlet weak var lblTeamB_TeamCompare: UILabel!
    @IBOutlet weak var lblWinTeamB_TeamCompare: UILabel!
    @IBOutlet weak var lblAverageScoreTeamB_TeamCompare: UILabel!
    @IBOutlet weak var lblHighestScoreTeamB_TeamCompare: UILabel!
    @IBOutlet weak var lblLowestScoreTeamB_TeamCompare: UILabel!
    
    
    func updateFont() {
        lblSQUARDS_Tit.setRobotoFont(style: ._400, size: 14)
        lblINFO_Title.setRobotoFont(style: ._400, size: 14)
        lbl_InfoMatch.setRobotoFont(style: ._400, size: 14)
        lbl_InfoSeries.setRobotoFont(style: ._400, size: 14)
        lbl_InfoDate.setRobotoFont(style: ._400, size: 14)
        lbl_InfoTime.setRobotoFont(style: ._400, size: 14)
        lbl_InfoToss.setRobotoFont(style: ._400, size: 14)
        lbl_InfoVenue.setRobotoFont(style: ._400, size: 14)
        lbl_InfoUmpires.setRobotoFont(style: ._400, size: 14)
        lbl_InfoThirdUmpires.setRobotoFont(style: ._400, size: 14)
        lbl_InfoReferee.setRobotoFont(style: ._400, size: 14)
        
        lblVENUEGUIDE_Title.setRobotoFont(style: ._400, size: 14)
        lbl_VenueGuide_Stadium.setRobotoFont(style: ._400, size: 14)
        lbl_VenueGuide_City.setRobotoFont(style: ._400, size: 14)
        lbl_VenueGuide_Capacity.setRobotoFont(style: ._400, size: 14)
        lbl_VenueGuide_Ends.setRobotoFont(style: ._400, size: 14)
        lbl_VenueGuide_HostsTo.setRobotoFont(style: ._400, size: 14)
        
        lblTVGUIDEIN_Title.setRobotoFont(style: ._400, size: 14)
        
        lblMatchWinner_Title.setRobotoFont(style: ._500, size: 16)
        lblTotlaVotes_Title.setRobotoFont(style: ._400, size: 14)
        lblTotlaTossVotes_Title.setRobotoFont(style: ._400, size: 14)
        lblTeamA.setRobotoFont(style: ._500, size: 14)
        lblTeamB.setRobotoFont(style: ._500, size: 14)
        lblTossWinner_Title.setRobotoFont(style: ._500, size: 16)
        lblTossTeamA.setRobotoFont(style: ._500, size: 14)
        lblTossTeamB.setRobotoFont(style: ._500, size: 14)
        
        lblTeamTossCompare_Title.setRobotoFont(style: ._400, size: 14)
        lblTeamA_TeamToss.setRobotoFont(style: ._500, size: 13)
        lblTeamB_TeamToss.setRobotoFont(style: ._500, size: 13)
        
        lblTeamsForm_Title.setRobotoFont(style: ._400, size: 14)
        lblTeamA_TeamsForm.setRobotoFont(style: ._500, size: 13)
        lblTeamB_TeamsForm.setRobotoFont(style: ._500, size: 13)
        
        
        lblTeamA_TeamCompare.setRobotoFont(style: ._500, size: 13)
        lblVsAllTeams.setRobotoFont(style: ._400, size: 9)
        lblWinTeamA_TeamCompare.setRobotoFont(style: ._500, size: 12)
        lblAverageScoreTeamA_TeamCompare.setRobotoFont(style: ._500, size: 12)
        lblHighestScoreTeamA_TeamCompare.setRobotoFont(style: ._500, size: 12)
        lblLowestScoreTeamA_TeamCompare.setRobotoFont(style: ._500, size: 12)
        
        lblWin.setRobotoFont(style: ._500, size: 12)
        lblAverageScore.setRobotoFont(style: ._500, size: 12)
        lblHighestScore.setRobotoFont(style: ._500, size: 12)
        lblLowestScore.setRobotoFont(style: ._500, size: 12)

        lblTeamB_TeamCompare.setRobotoFont(style: ._500, size: 13)
        lblVsAllTeamsB.setRobotoFont(style: ._400, size: 9)
        lblWinTeamB_TeamCompare.setRobotoFont(style: ._500, size: 12)
        lblAverageScoreTeamB_TeamCompare.setRobotoFont(style: ._500, size: 12)
        lblHighestScoreTeamB_TeamCompare.setRobotoFont(style: ._500, size: 12)
        lblLowestScoreTeamB_TeamCompare.setRobotoFont(style: ._500, size: 12)
        
        
        lblTeamAName_HeadToHead.setRobotoFont(style: ._700, size: 14)
        lblScoreTeamA_HeadToHead.setRobotoFont(style: ._700, size: 14)
        lblTeamBName_HeadToHead.setRobotoFont(style: ._700, size: 14)
        lblScoreTeamB_HeadToHead.setRobotoFont(style: ._700, size: 14)
        
        
        lblWEATHERINTO.setRobotoFont(style: ._400, size: 14)
        lblLoaction_WeatherInfo.setRobotoFont(style: ._400, size: 14)
        lblTemperature.setRobotoFont(style: ._700, size: 13)
        lbl_TempStatus.setRobotoFont(style: ._700, size: 12)
    }
    
    
    
    //MARK: Head To Head
    @IBOutlet weak var viewImgTeamA_HeadToHead: UIView!
    @IBOutlet weak var imgTeamA_HeadToHead: UIImageView!
    @IBOutlet weak var lblTeamAName_HeadToHead: UILabel!
    @IBOutlet weak var lblScoreTeamA_HeadToHead: UILabel!
    
    @IBOutlet weak var viewImgTeamB_HeadToHead: UIView!
    @IBOutlet weak var imgTeamB_HeadToHead: UIImageView!
    @IBOutlet weak var lblTeamBName_HeadToHead: UILabel!
    @IBOutlet weak var lblScoreTeamB_HeadToHead: UILabel!
    
    @IBOutlet weak var matchListHeight: NSLayoutConstraint!
    @IBOutlet weak var tblMatchList: UITableView!
    
    
    
    //MARK: Weather Into
    @IBOutlet weak var lblWEATHERINTO: UILabel!
    @IBOutlet weak var lblLoaction_WeatherInfo: UILabel!
    @IBOutlet weak var lblTemperature: UILabel!
    @IBOutlet weak var lbl_TempStatus: UILabel!
    @IBOutlet weak var lbl_Humidity: UILabel!
    @IBOutlet weak var lbl_WindSpeed: UILabel!
    
    @IBOutlet weak var imgMatchWinner_TeamA: UIImageView!
    @IBOutlet weak var lbl_MatchWinnerView_TeamA: UIView!
    @IBOutlet weak var widthMatchWinnerTeam_A: NSLayoutConstraint!
    @IBOutlet weak var viewMatchWinnerTeam_A: UIView!
    
    @IBOutlet weak var imgMatchWinner_TeamB: UIImageView!
    @IBOutlet weak var lbl_MatchWinnerView_TeamB: UIView!
    @IBOutlet weak var widthMatchWinnerTeam_B: NSLayoutConstraint!
    @IBOutlet weak var viewMatchWinnerTeam_B: UIView!
    
    @IBOutlet weak var imgTossWinner_TeamA: UIImageView!
    @IBOutlet weak var lbl_TossWinnerView_TeamA: UIView!
    @IBOutlet weak var widthTossWinnerTeam_A: NSLayoutConstraint!
    @IBOutlet weak var viewTossWinnerTeam_A: UIView!
    
    @IBOutlet weak var imgTossWinner_TeamB: UIImageView!
    @IBOutlet weak var lbl_TossWinnerView_TeamB: UIView!
    @IBOutlet weak var widthTossWinnerTeam_B: NSLayoutConstraint!
    @IBOutlet weak var viewTossWinnerTeam_B: UIView!
    
    
    @IBOutlet weak var btnMatchPredict_TeamA: UIButton!
    @IBOutlet weak var btnMatchPredict_TeamB: UIButton!
    
    @IBOutlet weak var btnTossPredict_TeamA: UIButton!
    @IBOutlet weak var btnTossPredict_TeamB: UIButton!
    
    var matchId = ""
    var cricbuzzMatchId = ""
    var parentVC: MatchDetailScreen_VC?
    var matchDetailInfoModel: MatchDetailInfoModel?
    var matchInfoCricbuzzModel: MatchInfoCricbuzzModel?
    var tvGuideDetail: [TVGuideDetail] = []
    
    var isObserverAddedForTblPlayerList = false
    var isObserverAddedForTblPlayerList_1 = false
    
    var userPollModel: UserPollModel?
    var isUpdateStatus = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewMatchWinnerTeam_A.isHidden = true
        viewMatchWinnerTeam_B.isHidden = true
        viewTossWinnerTeam_A.isHidden = true
        viewTossWinnerTeam_B.isHidden = true
        
        updateFont()
        updateScreen()
        
        NotificationCenter.default.addObserver( self, selector: #selector(handleTabChange(_:)), name: Notification.Name("MatchDetailScreen_RemoveTabData"), object: nil)
        NotificationCenter.default.addObserver( self, selector: #selector(currentScreenOpen(_:)), name: Notification.Name("MatchDetail_INFO_Screen_VC"), object: nil)
    }
    
    @objc private func handleTabChange(_ notification: Notification) {
        print("LiveScreen Removed")
        isUpdateStatus = false
    }
    
    @objc private func currentScreenOpen(_ notification: Notification) {
        print("LiveScreen Show")
        isUpdateStatus = true
    }
    
    deinit {
        print("Remove Observer !!")
        isUpdateStatus = false
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        matchDetailInfoModel = nil
        matchInfoCricbuzzModel = nil
        matchInfoAPI()
        matchInfoCricBuzzAPI()
    }
    
    @IBAction func actionVenue(_ sender: UIButton) {
        let stroy = UIStoryboard(name: "VenuesDetail", bundle: nil)
        let vc = stroy.instantiateViewController(withIdentifier: "VenuesDetal_MainScreen_VC") as! VenuesDetal_MainScreen_VC
        vc.venueId = "\(Int(Double(matchInfoCricbuzzModel?.matchInfo?.venue?.id?.value ?? "0") ?? 0))"
        vc.vanueTitle = "\(matchInfoCricbuzzModel?.matchInfo?.venue?.name?.value ?? "")"
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    
    @IBAction func actionMatchWinner_TeamA(_ sender: UIButton) {
        let isLogin = UserDefaultsManager.shared.isLoggedIn
        if(isLogin == true) {
            createPoll(matchPredict: "\(matchDetailInfoModel?.data?.teamAShort?.value ?? "")", type: "match")
        }else{
            showAlert(msg: "Please login first to add your poll")
        }
    }
    
    @IBAction func actionMatchWinner_TeamB(_ sender: UIButton) {
        let isLogin = UserDefaultsManager.shared.isLoggedIn
        if(isLogin == true) {
            createPoll(matchPredict: "\(matchDetailInfoModel?.data?.teamAShort?.value ?? "")", type: "match")
        }else{
            showAlert(msg: "Please login first to add your poll")
        }
    }
    
    @IBAction func actionTossWinner_TeamA(_ sender: UIButton) {
        let isLogin = UserDefaultsManager.shared.isLoggedIn
        if(isLogin == true) {
            createPoll(matchPredict: "\(matchDetailInfoModel?.data?.teamAShort?.value ?? "")", type: "toss")
        }else{
            showAlert(msg: "Please login first to add your poll")
        }
    }
    
    @IBAction func actionTossWinner_TeamB(_ sender: UIButton) {
        let isLogin = UserDefaultsManager.shared.isLoggedIn
        if(isLogin == true) {
            createPoll(matchPredict: "\(matchDetailInfoModel?.data?.teamBShort?.value ?? "")", type: "toss")
        }else{
            showAlert(msg: "Please login first to add your poll")
        }
    }
    
    @IBAction func actionSQuard(_ sender: Any) {
        parentVC?.selectedTab = 4
        parentVC?.collectionTabList.reloadData()
        parentVC?.scrollview.setContentOffset(CGPoint(x: Int(parentVC?.screenWidth ?? 0)*(4), y: 0), animated: true)
    }
    
    func createPoll(matchPredict:String,type:String) {
        guard let url = URL(string: UrlConstant().pollscreatePollsURL) else {
            print("Invalid URL")
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let userId = UserDefaultsManager.shared.userId ?? ""
        let teamAShort = matchDetailInfoModel?.data?.teamAShort?.value ?? ""
        let teamBShort = matchDetailInfoModel?.data?.teamBShort?.value ?? ""
        
        var parameters: [String: String] = [
            "matchid": matchId.replacingOccurrences(of: ".0", with: ""),
            "userId": "\(Int(Double(userId) ?? 0))",
            "seriesName": self.matchDetailInfoModel?.data?.series?.value ?? "",
            "teamAShort": self.matchDetailInfoModel?.data?.teamAShort?.value ?? "",
            "teamBShort": self.matchDetailInfoModel?.data?.teamBShort?.value ?? "",
            "teamA": self.matchDetailInfoModel?.data?.teamA?.value ?? "",
            "teamB": self.matchDetailInfoModel?.data?.teamB?.value ?? "",
            "teamAImg": self.matchDetailInfoModel?.data?.teamAImg?.value ?? "",
            "teamBImg": self.matchDetailInfoModel?.data?.teamBImg?.value ?? "",
            "type": type,
            "match_type": self.matchDetailInfoModel?.data?.matchType?.value ?? "",
            "matchDate": self.matchDetailInfoModel?.data?.matchDate?.value ?? "",
        ]
        
        if(type == "match") {
            parameters["matchPredict"] = matchPredict
        }else{
            parameters["tossPredict"] = matchPredict
        }
        print(url)
        print(parameters)
        
        request.httpBody = parameters
            .map { key, value in "\(key)=\(value)" }
            .joined(separator: "&")
            .data(using: .utf8)
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Error: \(error.localizedDescription)")
                return
            }
            if let response = response as? HTTPURLResponse {
                print("Response status code: \(response.statusCode)")
            }
            
            if let data = data {
                do {
                    let jsonObject = try JSONSerialization.jsonObject(with: data, options: [])
                    let prettyData = try JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted)

                    if let prettyString = String(data: prettyData, encoding: .utf8) {
                        print("Url: \(url)")
                        print("Param: \(parameters)")
                        print("Pretty JSON:\n\(prettyString)")
                    }
                } catch {
                    print("Error formatting JSON: \(error)")
                    if let fallbackString = String(data: data, encoding: .utf8) {
                        print("Raw Response:\n\(fallbackString)")
                    }
                }
            }
            
            DispatchQueue.main.async {
                self.getTossPridectionUPI()
            }
        }
        task.resume()
    }
    
    func getTossPridectionUPI() {
        let urlStr = UrlConstant().fetchMatchwisePollURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        let userId = UserDefaultsManager.shared.userId ?? ""
        let teamAShort = matchDetailInfoModel?.data?.teamAShort?.value ?? ""
        let teamBShort = matchDetailInfoModel?.data?.teamBShort?.value ?? ""
                
        let param = [
            "userId":"\(Int(Double(userId) ?? 0))",
            "matchid":matchId.replacingOccurrences(of: ".0", with: ""),
            "teamAShort":teamAShort,
            "teamBShort":teamBShort
        ]
        print(param)
        ApiService.callPostAPI(url: url, params: param) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                DispatchQueue.main.async {
                    self.userPollModel = try! JSONDecoder().decode(UserPollModel.self, from: data!)
                    if let userPollModel = self.userPollModel {
                        do {
                            let encoder = JSONEncoder()
                            encoder.outputFormatting = .prettyPrinted
                            
                            let jsonData = try encoder.encode(userPollModel)
                            if let jsonString = String(data: jsonData, encoding: .utf8) {
                                print("Url: \(url)")
                                print("Param: \(param)")
                                print("Pretty JSON:\n\(jsonString)")
                            }
                        } catch {
                            print("Error converting model to JSON: \(error)")
                        }
                    }
                    
                    
                    DispatchQueue.main.async {
                        if(self.userPollModel?.data?.match?.myPrediction?.value ?? "false" == "true") {
                            self.btnMatchPredict_TeamA.isHidden = true
                            self.btnMatchPredict_TeamB.isHidden = true
                            self.lbl_MatchWinnerView_TeamA.backgroundColor = UIColor.systemGray5
                            self.lbl_MatchWinnerView_TeamB.backgroundColor = UIColor.systemGray5
                        }
                       
                        if(self.userPollModel?.data?.toss?.myPrediction?.value ?? "false" == "true") {
                            self.btnTossPredict_TeamA.isHidden = true
                            self.btnTossPredict_TeamB.isHidden = true
                            self.lbl_TossWinnerView_TeamA.backgroundColor = UIColor.systemGray5
                            self.lbl_TossWinnerView_TeamB.backgroundColor = UIColor.systemGray5
                        }
                        
                        
                        let teamA_Prediction_match = Int(Double("\(self.userPollModel?.data?.match?.teamAPredict?.value ?? "0")") ?? 0)
                        let teamB_Prediction_match = Int(Double("\(self.userPollModel?.data?.match?.teamBPredict?.value ?? "0")") ?? 0)
                        let totalPredictionCount_match = Int(Double("\(self.userPollModel?.data?.match?.matchPredictCount?.value ?? "0")") ?? 0)
                        
                        self.lblTotlaVotes_Title.text = "( Total Votes: \(totalPredictionCount_match) )"
                        self.lblTeamA_Percentge.text = "\(teamA_Prediction_match)%"
                        self.lblTeamB_Percentge.text = "\(teamB_Prediction_match)%"
                        
                        self.viewMatchWinnerTeam_A.isHidden = false
                        self.viewMatchWinnerTeam_B.isHidden = false
                        self.viewTossWinnerTeam_A.isHidden = false
                        self.viewTossWinnerTeam_B.isHidden = false
                        
                        self.widthMatchWinnerTeam_B.constant = 0
                        self.widthMatchWinnerTeam_B.constant = 0
                        self.widthTossWinnerTeam_A.constant = 0
                        self.widthTossWinnerTeam_B.constant = 0
                        
                        DispatchQueue.main.asyncAfter(deadline: .now()+2, execute: {
                            let fullWidth_1 = self.lbl_MatchWinnerView_TeamA.frame.width
                            let calculatedWidth_A = (CGFloat(teamA_Prediction_match) / 100.0) * fullWidth_1
                            print("fullWidth_1 - \(fullWidth_1), calculatedWidth_A - \(calculatedWidth_A)")
                            self.widthMatchWinnerTeam_A.constant = calculatedWidth_A
                            
                            let fullWidth_2 = self.lbl_MatchWinnerView_TeamA.frame.width
                            let calculatedWidth_B = (CGFloat(teamB_Prediction_match) / 100.0) * fullWidth_2
                            print("fullWidth_2 - \(fullWidth_2), calculatedWidth_B - \(calculatedWidth_B)")
                            self.widthMatchWinnerTeam_B.constant = calculatedWidth_B
                        })
                        
                                                
                        let teamA_Prediction = Int(Double("\(self.userPollModel?.data?.toss?.teamAPredict?.value ?? "0")") ?? 0)
                        let teamB_Prediction = Int(Double("\(self.userPollModel?.data?.toss?.teamBPredict?.value ?? "0")") ?? 0)
                        let totalPredictionCount = Int(Double("\(self.userPollModel?.data?.toss?.tossPredictCount?.value ?? "0")") ?? 0)
                        
                        DispatchQueue.main.asyncAfter(deadline: .now()+2, execute: {
                            let fullWidthToss_1 = self.lbl_TossWinnerView_TeamA.frame.width
                            let calculatedWidthToss_A = (CGFloat(teamA_Prediction) / 100.0) * fullWidthToss_1
                            print("fullWidthToss_1 - \(fullWidthToss_1), calculatedWidthToss_A - \(calculatedWidthToss_A)")
                            self.widthTossWinnerTeam_A.constant = calculatedWidthToss_A
                            
                            let fullWidthToss_2 = self.lbl_TossWinnerView_TeamB.frame.width
                            let calculatedWidthToss_B = (CGFloat(teamB_Prediction) / 100.0) * fullWidthToss_2
                            print("fullWidthToss_2 - \(fullWidthToss_2), calculatedWidthToss_B - \(calculatedWidthToss_B)")
                            self.widthTossWinnerTeam_B.constant = calculatedWidthToss_B
                        })
                        self.lblTotlaTossVotes_Title.text = "( Total Votes: \(totalPredictionCount) )"
                        self.lblTossTeamA_Percentge.text = "\(teamA_Prediction)%"
                        self.lblTossTeamB_Percentge.text = "\(teamB_Prediction)%"
                    }
                    
                    DispatchQueue.main.async {
                        //self.collectionDetail.reloadData()
                    }
                }
            }
        }
    }
    
    func updateScreen() {
        viewImgTeamA_HeadToHead.clipsToBounds = true
        viewImgTeamA_HeadToHead.layer.cornerRadius = viewImgTeamA_HeadToHead.layer.frame.height/2
        
        viewImgTeamB_HeadToHead.clipsToBounds = true
        viewImgTeamB_HeadToHead.layer.cornerRadius = viewImgTeamB_HeadToHead.layer.frame.height/2
        
        lbl_MatchWinnerView_TeamA.clipsToBounds = true
        lbl_MatchWinnerView_TeamA.layer.cornerRadius = 4
        lbl_MatchWinnerView_TeamA.layer.borderWidth = 1
        lbl_MatchWinnerView_TeamA.layer.borderColor = UIColor(named: "1D1E20")?.cgColor
        lbl_MatchWinnerView_TeamA.backgroundColor = UIColor.clear
        
        lbl_MatchWinnerView_TeamB.clipsToBounds = true
        lbl_MatchWinnerView_TeamB.layer.cornerRadius = 4
        lbl_MatchWinnerView_TeamB.layer.borderWidth = 1
        lbl_MatchWinnerView_TeamB.layer.borderColor = UIColor(named: "1D1E20")?.cgColor
        lbl_MatchWinnerView_TeamB.backgroundColor = UIColor.clear
        
        lbl_TossWinnerView_TeamA.clipsToBounds = true
        lbl_TossWinnerView_TeamA.layer.cornerRadius = 4
        lbl_TossWinnerView_TeamA.layer.borderWidth = 1
        lbl_TossWinnerView_TeamA.layer.borderColor = UIColor(named: "1D1E20")?.cgColor
        lbl_TossWinnerView_TeamA.backgroundColor = UIColor.clear
        
        lbl_TossWinnerView_TeamB.clipsToBounds = true
        lbl_TossWinnerView_TeamB.layer.cornerRadius = 4
        lbl_TossWinnerView_TeamB.layer.borderWidth = 1
        lbl_TossWinnerView_TeamB.layer.borderColor = UIColor(named: "1D1E20")?.cgColor
        lbl_TossWinnerView_TeamB.backgroundColor = UIColor.clear
        
        
        collectionTeamA_TeamToss.register(UINib(nibName: "InfoCircularCell_CVC", bundle: nil), forCellWithReuseIdentifier: "InfoCircularCell_CVC")
        collectionTeamA_TeamToss.delegate = self
        collectionTeamA_TeamToss.dataSource = self
        
        collectionTeamB_TeamToss.register(UINib(nibName: "InfoCircularCell_CVC", bundle: nil), forCellWithReuseIdentifier: "InfoCircularCell_CVC")
        collectionTeamB_TeamToss.delegate = self
        collectionTeamB_TeamToss.dataSource = self
        
        collectionTeamA_TeamsForm.register(UINib(nibName: "InfoCircularCell_CVC", bundle: nil), forCellWithReuseIdentifier: "InfoCircularCell_CVC")
        collectionTeamA_TeamsForm.delegate = self
        collectionTeamA_TeamsForm.dataSource = self
        
        collectionTeamB_TTeamsForm.register(UINib(nibName: "InfoCircularCell_CVC", bundle: nil), forCellWithReuseIdentifier: "InfoCircularCell_CVC")
        collectionTeamB_TTeamsForm.delegate = self
        collectionTeamB_TTeamsForm.dataSource = self
        
        tblMatchList.register(UINib(nibName: "InfoHeadToHeadCell_TVC", bundle: nil), forCellReuseIdentifier: "InfoHeadToHeadCell_TVC")
        tblMatchList.delegate = self
        tblMatchList.dataSource = self
        tblMatchList.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        isObserverAddedForTblPlayerList = true
        
        tbl_TVGuideList.delegate = self
        tbl_TVGuideList.dataSource = self
        tbl_TVGuideList.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        isObserverAddedForTblPlayerList_1 = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        if isObserverAddedForTblPlayerList {
            tblMatchList.removeObserver(self, forKeyPath: "contentSize")
            isObserverAddedForTblPlayerList = false
        }
        
        if isObserverAddedForTblPlayerList_1 {
            tbl_TVGuideList.removeObserver(self, forKeyPath: "contentSize")
            isObserverAddedForTblPlayerList_1 = false
        }
        super.viewWillDisappear(true)
    }
    
    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        if(keyPath == "contentSize"){
            if let newvalue = change?[.newKey] as? CGSize {
                if object as? UITableView == tblMatchList {
                    matchListHeight.constant = newvalue.height
                } else if object as? UITableView == tbl_TVGuideList {
                    tvGuideHeight.constant = newvalue.height
                }
            }
        }
    }
    
    
}

extension MatchDetail_INFO_Screen_VC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if(collectionView == collectionTeamA_TeamToss) {
            let count = (matchDetailInfoModel?.data?.tossComparison?.teamA.count ?? 0) + 1
            width_TeamA_TeamToss.constant = CGFloat(count*35)
            return count
        }else if(collectionView == collectionTeamB_TeamToss) {
            let count = (matchDetailInfoModel?.data?.tossComparison?.teamB.count ?? 0) + 1
            width_TeamB_TeamToss.constant = CGFloat(count*35)
            return count
        }else if(collectionView == collectionTeamA_TeamsForm) {
            let count = (matchDetailInfoModel?.data?.forms?.teamA.count ?? 0) + 1
            width_TeamA_TeamsForm.constant = CGFloat(count*35)
            return count
        }else{
            let count = (matchDetailInfoModel?.data?.forms?.teamB.count ?? 0) + 1
            width_TeamB_TeamsForm.constant = CGFloat(count*35)
            return count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "InfoCircularCell_CVC", for: indexPath) as! InfoCircularCell_CVC
        cell.viewMainCard.layer.cornerRadius = 12.5
        
        if(collectionView == collectionTeamA_TeamToss) {
            cell.imgStar.tintColor = UIColor.white
            cell.lbl_Title.textColor = UIColor.white
            
            if(indexPath.row == 0) {
                cell.imgStar.isHidden = false
                cell.lbl_Title.isHidden = true
                cell.viewMainCard.backgroundColor = UIColor(named: "00B886")
            }else{
                let text = matchDetailInfoModel?.data?.tossComparison?.teamA[indexPath.row-1]?.value ?? ""
                if(text == "L") {
                    cell.viewMainCard.backgroundColor = UIColor.red
                }else if(text == "W") {
                    cell.viewMainCard.backgroundColor = UIColor.systemGreen
                }
                cell.lbl_Title.text = text
                cell.imgStar.isHidden = true
                cell.lbl_Title.isHidden = false
            }
        }else if(collectionView == collectionTeamB_TeamToss) {
            cell.imgStar.tintColor = UIColor.white
            cell.lbl_Title.textColor = UIColor.white
            
            if(indexPath.row == 0) {
                cell.imgStar.isHidden = false
                cell.lbl_Title.isHidden = true
                cell.viewMainCard.backgroundColor = UIColor(named: "00B886")
            }else{
                let text = matchDetailInfoModel?.data?.tossComparison?.teamB[indexPath.row-1]?.value ?? ""
                if(text == "L") {
                    cell.viewMainCard.backgroundColor = UIColor.red
                }else if(text == "W") {
                    cell.viewMainCard.backgroundColor = UIColor.systemGreen
                }
                cell.lbl_Title.text = text
                cell.imgStar.isHidden = true
                cell.lbl_Title.isHidden = false
            }
        }else if(collectionView == collectionTeamA_TeamsForm) {
            cell.imgStar.tintColor = UIColor.white
            cell.lbl_Title.textColor = UIColor.white
            
            if(indexPath.row == 0) {
                cell.imgStar.isHidden = false
                cell.lbl_Title.isHidden = true
                cell.viewMainCard.backgroundColor = UIColor(named: "00B886")
            }else{
                let text = matchDetailInfoModel?.data?.forms?.teamA[indexPath.row-1]?.value ?? ""
                if(text == "L") {
                    cell.viewMainCard.backgroundColor = UIColor.red
                }else if(text == "W") {
                    cell.viewMainCard.backgroundColor = UIColor.systemGreen
                }
                cell.lbl_Title.text = text
                cell.imgStar.isHidden = true
                cell.lbl_Title.isHidden = false
            }
        }else{
            cell.imgStar.tintColor = UIColor.white
            cell.lbl_Title.textColor = UIColor.white
            
            if(indexPath.row == 0) {
                cell.imgStar.isHidden = false
                cell.lbl_Title.isHidden = true
                cell.viewMainCard.backgroundColor = UIColor(named: "00B886")
            }else{
                let text = matchDetailInfoModel?.data?.forms?.teamB[indexPath.row-1]?.value ?? ""
                if(text == "L") {
                    cell.viewMainCard.backgroundColor = UIColor.red
                }else if(text == "W") {
                    cell.viewMainCard.backgroundColor = UIColor.systemGreen
                }
                cell.lbl_Title.text = text
                cell.imgStar.isHidden = true
                cell.lbl_Title.isHidden = false
            }
        }
        
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = CGFloat(25)
        let height = CGFloat(25)
        return CGSize(width: width, height: height)
    }
    
}

extension MatchDetail_INFO_Screen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if(tableView == tbl_TVGuideList) {
            return tvGuideDetail.count
        }else{
            return self.matchDetailInfoModel?.data?.headToHead?.matches?.count ?? 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if(tableView == tbl_TVGuideList) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "InfoTVGuideCell_TVC", for: indexPath) as! InfoTVGuideCell_TVC
            cell.lbl_broadcastType.text = tvGuideDetail[indexPath.row].key
            cell.lbl_value.text = tvGuideDetail[indexPath.row].value
            return cell
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "InfoHeadToHeadCell_TVC", for: indexPath) as! InfoHeadToHeadCell_TVC
            cell.updateFont()
            cell.viewMainCard.updateCornerRadius(cornerRadius: 4,shadowRadius: 1)
            
            
            
            cell.lbl_matchDate.text = self.matchDetailInfoModel?.data?.headToHead?.matches?[indexPath.row].matchs?.value ?? ""
            
            if let url = URL(string: "\(self.matchDetailInfoModel?.data?.teamAImg?.value ?? "")") {
                cell.imgTeamA.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            if let url = URL(string: "\(self.matchDetailInfoModel?.data?.teamBImg?.value ?? "")") {
                cell.imgTeamB.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            
            let teamAArr = self.matchDetailInfoModel?.data?.headToHead?.matches?[indexPath.row].teamAScoreArr ?? []
            if(teamAArr.count > 0) {
                var teamAScrore = ""
                var teamAOver = ""
                for item in teamAArr {
                    teamAScrore.append("\(Int(Double(item.score?.value ?? "") ?? 0))-\(Int(Double(item.wicket?.value ?? "") ?? 0)) & ")
                    teamAOver.append("(\(item.over?.value ?? "")) & ")
                }
                if teamAScrore.count >= 3 { teamAScrore = String(teamAScrore.dropLast(3)) }
                if teamAOver.count >= 3 { teamAOver = String(teamAOver.dropLast(3)) }
                cell.lblTeamA.attributedText = atributetString_TeamRunInfo(team: "\(self.matchDetailInfoModel?.data?.teamAShort?.value ?? "") ", run: " \(teamAScrore) ",over: "\(teamAOver)")
            }else{
                cell.lblTeamA.attributedText = attributedString_TeamRun(team: "Yet to Bat", run: "")
            }
            
            let teamBArr = self.matchDetailInfoModel?.data?.headToHead?.matches?[indexPath.row].teamBScoreArr ?? []
            if(teamBArr.count > 0) {
                var teamBScrore = ""
                var teamBOver = ""
                for item in teamBArr {
                    teamBScrore.append("\(Int(Double(item.score?.value ?? "") ?? 0))-\(Int(Double(item.wicket?.value ?? "") ?? 0)) & ")
                    teamBOver.append("(\(item.over?.value ?? "")) & ")
                }
                if teamBScrore.count >= 3 { teamBScrore = String(teamBScrore.dropLast(3)) }
                if teamBOver.count >= 3 { teamBOver = String(teamBOver.dropLast(3)) }
                cell.lblTeamB.attributedText = atributetString_TeamRunInfo(team: "\(self.matchDetailInfoModel?.data?.teamBShort?.value ?? "") ", run: " \(teamBScrore) ",over: "\(teamBOver)")
            }else{
                cell.lblTeamB.attributedText = attributedString_TeamRun(team: "Yet to Bat", run: "")
            }
            
            cell.lblStatus.text = self.matchDetailInfoModel?.data?.headToHead?.matches?[indexPath.row].result?.value ?? ""
            return cell
        }
    }
    
}

extension MatchDetail_INFO_Screen_VC {
    
    func matchInfoAPI() {
        self.imgTossWinner_TeamA.isHidden = true
        self.imgTossWinner_TeamB.isHidden = true
        self.imgMatchWinner_TeamA.isHidden = true
        self.imgMatchWinner_TeamB.isHidden = true
        
        
        let urlStr = UrlConstant().matchInfo
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        let params : [String:String] = [
            "match_id":matchId
        ]
        ApiService.callPostAPI(url: url, params: params) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.matchDetailInfoModel = try? JSONDecoder().decode(MatchDetailInfoModel.self, from: data!)
                    self.getTossPridectionUPI()
                    
                    DispatchQueue.main.async {
                        self.view.isHidden = false

                        self.lbl_InfoTime.text = "\(self.matchDetailInfoModel?.data?.matchTime?.value ?? ""), Your Time"
                        self.viewTeamAImage_TeamsToss.clipsToBounds = true
                        self.viewTeamAImage_TeamsToss.layer.cornerRadius = self.viewTeamAImage_TeamsToss.layer.frame.height/2
                        if let url = URL(string: "\(self.matchDetailInfoModel?.data?.teamAImg?.value ?? "")") {
                            self.imgTeamA_TeamsToss.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        self.lblTeamA_TeamToss.text = self.matchDetailInfoModel?.data?.teamAShort?.value ?? ""
                        
                        self.viewTeamBImage_TeamsToss.clipsToBounds = true
                        self.viewTeamBImage_TeamsToss.layer.cornerRadius = self.viewTeamBImage_TeamsToss.layer.frame.height/2
                        if let url = URL(string: "\(self.matchDetailInfoModel?.data?.teamBImg?.value ?? "")") {
                            self.imgTeamB_TeamsToss.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        self.lblTeamB_TeamToss.text = self.matchDetailInfoModel?.data?.teamBShort?.value ?? ""
                        
                        //MARK: Teams Toss Compare
                        self.viewTeamAImage_TeamsForm.clipsToBounds = true
                        self.viewTeamAImage_TeamsForm.layer.cornerRadius = self.viewTeamAImage_TeamsForm.layer.frame.height/2
                        if let url = URL(string: "\(self.matchDetailInfoModel?.data?.teamAImg?.value ?? "")") {
                            self.imgTeamA_TeamsForm.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        self.lblTeamA_TeamsForm.text = self.matchDetailInfoModel?.data?.teamAShort?.value ?? ""
                        
                        self.viewTeamBImage_TeamsForm.clipsToBounds = true
                        self.viewTeamBImage_TeamsForm.layer.cornerRadius = self.viewTeamBImage_TeamsForm.layer.frame.height/2
                        if let url = URL(string: "\(self.matchDetailInfoModel?.data?.teamBImg?.value ?? "")") {
                            self.imgTeamB_TeamsForm.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        self.lblTeamB_TeamsForm.text = self.matchDetailInfoModel?.data?.teamBShort?.value ?? ""
                        
                        //MARK: Teams Compare
                        self.viewImageTeamA_TeamCompare.clipsToBounds = true
                        self.viewImageTeamA_TeamCompare.layer.cornerRadius = self.viewImageTeamA_TeamCompare.layer.frame.height/2
                        if let url = URL(string: "\(self.matchDetailInfoModel?.data?.teamAImg?.value ?? "")") {
                            self.imgTeamA_TeamCompare.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        self.lblTeamA_TeamCompare.text = self.matchDetailInfoModel?.data?.teamAShort?.value ?? ""
                        
                        self.lblWinTeamA_TeamCompare.text = "\(Int(Double(self.matchDetailInfoModel?.data?.teamComparison?.teamAWin?.value ?? "0") ?? 0))"
                        self.lblAverageScoreTeamA_TeamCompare.text = "\(Int(Double(self.matchDetailInfoModel?.data?.teamComparison?.teamAAvgScore?.value ?? "0") ?? 0))"
                        self.lblHighestScoreTeamA_TeamCompare.text = "\(Int(Double(self.matchDetailInfoModel?.data?.teamComparison?.teamAHighScore?.value ?? "0") ?? 0))"
                        self.lblLowestScoreTeamA_TeamCompare.text = "\(Int(Double(self.matchDetailInfoModel?.data?.teamComparison?.teamALowScore?.value ?? "0") ?? 0))"
                        
                        
                        self.viewImageTeamB_TeamCompare.clipsToBounds = true
                        self.viewImageTeamB_TeamCompare.layer.cornerRadius = self.viewImageTeamB_TeamCompare.layer.frame.height/2
                        if let url = URL(string: "\(self.matchDetailInfoModel?.data?.teamBImg?.value ?? "")") {
                            self.imgTeamB_TeamCompare.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        self.lblTeamB_TeamCompare.text = self.matchDetailInfoModel?.data?.teamBShort?.value ?? ""
                        self.lblWinTeamB_TeamCompare.text = "\(Int(Double(self.matchDetailInfoModel?.data?.teamComparison?.teamBWin?.value ?? "0") ?? 0))"
                        self.lblAverageScoreTeamB_TeamCompare.text = "\(Int(Double(self.matchDetailInfoModel?.data?.teamComparison?.teamBAvgScore?.value ?? "0") ?? 0))"
                        self.lblHighestScoreTeamB_TeamCompare.text = "\(Int(Double(self.matchDetailInfoModel?.data?.teamComparison?.teamBHighScore?.value ?? "0") ?? 0))"
                        self.lblLowestScoreTeamB_TeamCompare.text = "\(Int(Double(self.matchDetailInfoModel?.data?.teamComparison?.teamBLowScore?.value ?? "0") ?? 0))"
                        
                        self.lblTeamA.text = self.matchDetailInfoModel?.data?.teamAShort?.value ?? ""
                        self.lblTeamB.text = self.matchDetailInfoModel?.data?.teamBShort?.value ?? ""
                        self.lblTossTeamA.text = self.matchDetailInfoModel?.data?.teamAShort?.value ?? ""
                        self.lblTossTeamB.text = self.matchDetailInfoModel?.data?.teamBShort?.value ?? ""
                        
                        //MARK: Head To Head
                        if let url = URL(string: "\(self.matchDetailInfoModel?.data?.teamAImg?.value ?? "")") {
                            self.imgTeamA_HeadToHead.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        self.lblTeamAName_HeadToHead.text = self.matchDetailInfoModel?.data?.teamAShort?.value ?? ""
                        self.lblScoreTeamA_HeadToHead.text = "\(Int(Double(self.matchDetailInfoModel?.data?.headToHead?.teamAWinCount?.value ?? "0") ?? 0))"
                        
                        if let url = URL(string: "\(self.matchDetailInfoModel?.data?.teamBImg?.value ?? "")") {
                            self.imgTeamB_HeadToHead.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        self.lblTeamBName_HeadToHead.text = self.matchDetailInfoModel?.data?.teamBShort?.value ?? ""
                        self.lblScoreTeamB_HeadToHead.text = "\(Int(Double(self.matchDetailInfoModel?.data?.headToHead?.teamBWinCount?.value ?? "0") ?? 0))"
                        
                        //MARK: Weather Into
                        self.lblLoaction_WeatherInfo.text = self.matchDetailInfoModel?.data?.venue?.value ?? ""
                        self.lblTemperature.text = self.matchDetailInfoModel?.data?.venueWeather?.tempC?.value ?? ""
                        self.lbl_TempStatus.text = "\(self.matchDetailInfoModel?.data?.venueWeather?.weather?.value ?? "")° C"
                        self.lbl_Humidity.text = "\(self.matchDetailInfoModel?.data?.venueWeather?.humidity?.value ?? "0")% humidity"
                        self.lbl_WindSpeed.text = "\(self.matchDetailInfoModel?.data?.venueWeather?.windKph?.value ?? "0")Km/h Wind Speed"
                        
                        self.tblMatchList.reloadData()
                        self.collectionTeamA_TeamToss.reloadData()
                        self.collectionTeamB_TeamToss.reloadData()
                        self.collectionTeamA_TeamsForm.reloadData()
                        self.collectionTeamB_TTeamsForm.reloadData()
                        
                        //MARK: Match Prediction Section
                        let toss = self.matchDetailInfoModel?.data?.toss?.value ?? ""
                        let result = self.matchDetailInfoModel?.data?.result?.value ?? ""
                        
                       
                        
                        if(toss.contains("\(self.matchDetailInfoModel?.data?.teamA?.value ?? "")")) {
                            self.btnTossPredict_TeamA.isHidden = true
                            self.btnTossPredict_TeamB.isHidden = true
                            
                            self.imgTossWinner_TeamA.isHidden = false
                            
                            self.lbl_TossWinnerView_TeamA.backgroundColor = UIColor.systemGray5
                            self.lbl_TossWinnerView_TeamB.backgroundColor = UIColor.systemGray5
                        }
                        
                        if(toss.contains("\(self.matchDetailInfoModel?.data?.teamB?.value ?? "")")) {
                            self.btnTossPredict_TeamA.isHidden = true
                            self.btnTossPredict_TeamB.isHidden = true
                            
                            self.imgTossWinner_TeamB.isHidden = false
                            
                            self.lbl_TossWinnerView_TeamA.backgroundColor = UIColor.systemGray5
                            self.lbl_TossWinnerView_TeamB.backgroundColor = UIColor.systemGray5
                        }
                        
                        if(result.contains("\(self.matchDetailInfoModel?.data?.teamA?.value ?? "")")) {
                            self.btnMatchPredict_TeamA.isHidden = true
                            self.btnMatchPredict_TeamB.isHidden = true
                            
                            self.imgMatchWinner_TeamA.isHidden = false
                            
                            self.lbl_MatchWinnerView_TeamA.backgroundColor = UIColor.systemGray5
                            self.lbl_MatchWinnerView_TeamB.backgroundColor = UIColor.systemGray5
                        }
                        
                        if(result.contains("\(self.matchDetailInfoModel?.data?.teamB?.value ?? "")")) {
                            self.btnMatchPredict_TeamA.isHidden = true
                            self.btnMatchPredict_TeamB.isHidden = true
                            
                            self.imgMatchWinner_TeamB.isHidden = false
                            
                            self.lbl_MatchWinnerView_TeamA.backgroundColor = UIColor.systemGray5
                            self.lbl_MatchWinnerView_TeamB.backgroundColor = UIColor.systemGray5
                        }
                    }
                }catch{
                    DispatchQueue.main.async {
                        print("\(error)")
                        self.showToast(message: "\(error)")
                    }
                }
            }else{
                print("Fail")
                DispatchQueue.main.async {
                    self.showToast(message: "\(message)")
                }
            }
            
        }
    }
    
    
    func matchInfoCricBuzzAPI() {
        let id = Int(Double(cricbuzzMatchId) ?? 0)
        if(id == 0) { return }
        
        let urlStr = UrlConstant().matchDetailURL + "\(cricbuzzMatchId)"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.matchInfoCricbuzzModel = try! JSONDecoder().decode(MatchInfoCricbuzzModel.self, from: data!)
                    DispatchQueue.main.async { [self] in
                        view.isHidden = false
                        lbl_InfoMatch.text = "\(matchInfoCricbuzzModel?.matchInfo?.matchDescription?.value ?? "")"
                        lbl_InfoSeries.text = "\(matchInfoCricbuzzModel?.matchInfo?.series?.name?.value ?? "")"
                        lbl_InfoDate.text = "\(giveDateFromTimeStamp(timeStamp: (matchInfoCricbuzzModel?.matchInfo?.matchCompleteTimestamp?.value ?? ""), dateFormate: "E, MMM d"))"
                        lbl_InfoToss.text = "\(matchInfoCricbuzzModel?.matchInfo?.status?.value ?? "")"
                        lbl_InfoVenue.text = "\(matchInfoCricbuzzModel?.matchInfo?.venue?.name?.value ?? "") \(matchInfoCricbuzzModel?.matchInfo?.venue?.city?.value ?? "")"
                        lbl_InfoUmpires.text = "\(matchInfoCricbuzzModel?.matchInfo?.umpire1?.name?.value ?? ""), \(matchInfoCricbuzzModel?.matchInfo?.umpire2?.name?.value ?? "")"
                        lbl_InfoThirdUmpires.text = "\(matchInfoCricbuzzModel?.matchInfo?.umpire3?.name?.value ?? "")"
                        lbl_InfoReferee.text = "\(matchInfoCricbuzzModel?.matchInfo?.referee?.name?.value ?? "")"
                        lbl_VenueGuide_Stadium.text = "\(matchInfoCricbuzzModel?.matchInfo?.venue?.name?.value ?? "")"
                        lbl_VenueGuide_City.text = "\(matchInfoCricbuzzModel?.venueInfo?.city?.value ?? "")"
                        lbl_VenueGuide_Capacity.text = "\(matchInfoCricbuzzModel?.venueInfo?.capacity?.value ?? "")"
                        lbl_VenueGuide_Ends.text = "\(matchInfoCricbuzzModel?.venueInfo?.ends?.value ?? "")"
                        lbl_VenueGuide_HostsTo.text = "\(matchInfoCricbuzzModel?.venueInfo?.homeTeam?.value ?? "")"
                        
                        let data = matchInfoCricbuzzModel?.broadcastInfo
                        print(data ?? [])
                        for item in data ?? [] {
                            print("- TV GUIDE - : \(item?.country?.value ?? "")")
                            for item2 in item?.broadcaster ?? [] {
                                tvGuideDetail.append(TVGuideDetail(key: "\(item2?.broadcastType?.value ?? "")", value: "\(item2?.value?.value ?? "")"))
                                print("- \(item2?.broadcastType?.value ?? ""): \(item2?.value?.value ?? "")")
                            }
                        }
                        
                        tbl_TVGuideList.reloadData()
                        
                        print("- Location: \(matchInfoCricbuzzModel?.matchInfo?.venue?.name?.value ?? ""), \((matchInfoCricbuzzModel?.matchInfo?.venue?.city?.value ?? ""))")
                        print("- : \(matchInfoCricbuzzModel?.venueInfo?.city?.value ?? "")")
                        print("- Capacity: \(matchInfoCricbuzzModel?.venueInfo?.capacity?.value ?? "")")
                        print("- Ends: \(matchInfoCricbuzzModel?.venueInfo?.ends?.value ?? "")")
                        print("- Host to: \(matchInfoCricbuzzModel?.venueInfo?.homeTeam?.value ?? "")")
                        
                    }
                }catch{
                    DispatchQueue.main.async {
                        print("\(error)")
                        self.showToast(message: "\(error)")
                    }
                }
            }else{
                print("Fail")
                DispatchQueue.main.async {
                    self.showToast(message: "\(message)")
                }
            }
        }
    }
    
    
}


struct TVGuideDetail {
    var key: String
    var value: String
}
