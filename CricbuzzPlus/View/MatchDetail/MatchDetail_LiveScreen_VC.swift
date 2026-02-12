//
//  MatchDetail_LiveScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit
import AVFAudio



class MatchDetail_LiveScreen_VC: UIViewController {
    var matchType: MatchDetailType?
    
    @IBOutlet weak var viewMatchIsLive: UIView!
    @IBOutlet weak var viewUpcomingMatches: UIView!
    @IBOutlet weak var viewMatchFinished: UIView!
    
    //MARK: Match Upcoming
    @IBOutlet weak var imgTeamA_MatchUpcoming: UIImageView!
    @IBOutlet weak var lblTeamA_MatchUpcoming: UILabel!
    
    @IBOutlet weak var lblVs: UILabel!
    
    @IBOutlet weak var imgTeamB_MatchUpcoming: UIImageView!
    @IBOutlet weak var lblTeamB_MatchUpcoming: UILabel!
    
    @IBOutlet weak var lblMatchStatus_MatchUpcoming: UILabel!
    
    
    //MARK: Match Finished
    @IBOutlet weak var lblTeamA_MatchFinished: UILabel!
    @IBOutlet weak var lblTeamA_Score_MatchFinished: UILabel!
    
    @IBOutlet weak var lblTeamB_MatchFinished: UILabel!
    @IBOutlet weak var lblTeamB_Score_MatchFinished: UILabel!

    @IBOutlet weak var lblMatchStatus_MatchFinished: UILabel!
    
    //MARK: Match Live
    @IBOutlet weak var lblTeamName: UILabel!
    @IBOutlet weak var lblScore: UILabel!
    
    @IBOutlet weak var stackCRR: UIStackView!
    @IBOutlet weak var lblCRR: UILabel!
    @IBOutlet weak var lblCRR_Value: UILabel!
    
    @IBOutlet weak var stackREQ: UIStackView!
    @IBOutlet weak var lblREQ: UILabel!
    @IBOutlet weak var lblREQ_Value: UILabel!
    
    @IBOutlet weak var lblCurrentStatus: UILabel!
    
    //MARK: Score List
    @IBOutlet weak var tblLiveData: UITableView!
    
    //MARK: Extra Parameter
    @IBOutlet weak var lblPartnerShip: UILabel!
    @IBOutlet weak var lblLastWicket: UILabel!
    
    @IBOutlet weak var lblBatterOne_Value_Name: UILabel!
    @IBOutlet weak var lblBatterOne_Value_R: UILabel!
    @IBOutlet weak var lblBatterOne_Value_B: UILabel!
    @IBOutlet weak var lblBatterOne_Value_4s: UILabel!
    @IBOutlet weak var lblBatterOne_Value_6s: UILabel!
    @IBOutlet weak var lblBatterOne_Value_SR: UILabel!
    
    @IBOutlet weak var lblBatterOne_Name: UILabel!
    @IBOutlet weak var lblBatterOne_R: UILabel!
    @IBOutlet weak var lblBatterOne_B: UILabel!
    @IBOutlet weak var lblBatterOne_4s: UILabel!
    @IBOutlet weak var lblBatterOne_6s: UILabel!
    @IBOutlet weak var lblBatterOne_SR: UILabel!
    
    @IBOutlet weak var lblBatterTwo_Name: UILabel!
    @IBOutlet weak var lblBatterTwo_R: UILabel!
    @IBOutlet weak var lblBatterTwo_B: UILabel!
    @IBOutlet weak var lblBatterTwo_4s: UILabel!
    @IBOutlet weak var lblBatterTwo_6s: UILabel!
    @IBOutlet weak var lblBatterTwo_SR: UILabel!
    
    @IBOutlet weak var lblBowler_Value_Name: UILabel!
    @IBOutlet weak var lblBowler_Value_O: UILabel!
    @IBOutlet weak var lblBowler_Value_M: UILabel!
    @IBOutlet weak var lblBowler_Value_R: UILabel!
    @IBOutlet weak var lblBowler_Value_W: UILabel!
    @IBOutlet weak var lblBowler_Value_ER: UILabel!
    
    @IBOutlet weak var lblBowler_Name: UILabel!
    @IBOutlet weak var lblBowler_O: UILabel!
    @IBOutlet weak var lblBowler_M: UILabel!
    @IBOutlet weak var lblBowler_R: UILabel!
    @IBOutlet weak var lblBowler_W: UILabel!
    @IBOutlet weak var lblBowler_ER: UILabel!
        
    var matchId = ""
    var cricbuzzMatchId = ""
    var liveTabListModel: LiveTabListModel?
    var liveListModel:[LiveListModel] = []
    var timerLive: Timer?
    
    var matchLiveLineModel: MatchLiveLineModel?
    var parentVC: MatchDetailScreen_VC?
    var isUpdateStatus_Live = true
    var isUpdateStatus_Commantry = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateFont()
        udpateScreen()
        
        liveLineAPI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        isUpdateStatus_Live = true
        isUpdateStatus_Commantry = true
        
        timerLive = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(refreshScreen), userInfo: nil, repeats: true)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        timerLive?.invalidate()
    }
    
    @objc func refreshScreen() {
        if(isUpdateStatus_Live) {
            isUpdateStatus_Live = false
            liveLineAPI()
        }
        
        if(isUpdateStatus_Commantry) {
            isUpdateStatus_Commantry = false
            matchCommantryAPI()
        }
    }

    func udpateScreen() {
        tblLiveData.delegate = self
        tblLiveData.dataSource = self
        
        tblLiveData.register(UINib(nibName: "CommonLiveMatchDetailCell_TVC", bundle: nil), forCellReuseIdentifier: "CommonLiveMatchDetailCell_TVC")
        tblLiveData.register(UINib(nibName: "Live_TopSectionCell_TVC", bundle: nil), forCellReuseIdentifier: "Live_TopSectionCell_TVC")
        tblLiveData.register(UINib(nibName: "Live_PlayerofMatch", bundle: nil), forCellReuseIdentifier: "Live_PlayerofMatch")
        tblLiveData.register(UINib(nibName: "Live_OverDetailCell_TVC", bundle: nil), forCellReuseIdentifier: "Live_OverDetailCell_TVC")
        tblLiveData.register(UINib(nibName: "Live_BallDetailCell_TVC", bundle: nil), forCellReuseIdentifier: "Live_BallDetailCell_TVC")
        tblLiveData.register(UINib(nibName: "Live_CommentryCell", bundle: nil), forCellReuseIdentifier: "Live_CommentryCell")
    }
    
    
        
    func updateFont() {
        viewMatchIsLive.isHidden = true
        viewUpcomingMatches.isHidden = true
        viewMatchFinished.isHidden = true
        
        if(parentVC?.matchType == .Live) {
            viewMatchIsLive.isHidden = false
        }else if(parentVC?.matchType == .Recent) {
            viewMatchFinished.isHidden = false
        }else if(parentVC?.matchType == .Upcoming) {
            viewUpcomingMatches.isHidden = false
        }
        
        //MARK: Upcoming Section
        imgTeamA_MatchUpcoming.layer.cornerRadius = imgTeamA_MatchUpcoming.frame.height/2
        lblTeamA_MatchUpcoming.setRobotoFont(style: ._400, size: 21)
        
        lblVs.setRobotoFont(style: ._500, size: 20)
        
        imgTeamB_MatchUpcoming.layer.cornerRadius = imgTeamB_MatchUpcoming.frame.height/2
        lblTeamB_MatchUpcoming.setRobotoFont(style: ._400, size: 21)
        
        lblMatchStatus_MatchUpcoming.setRobotoFont(style: ._400, size: 13)
        
        //MARK: Recent Section
        lblTeamA_MatchFinished.setRobotoFont(style: ._400, size: 21)
        lblTeamA_Score_MatchFinished.setRobotoFont(style: ._400, size: 21)
        
        lblTeamB_MatchFinished.setRobotoFont(style: ._400, size: 21)
        lblTeamB_Score_MatchFinished.setRobotoFont(style: ._400, size: 21)
        
        lblMatchStatus_MatchFinished.setRobotoFont(style: ._400, size: 13)
        
        
        //MARK: live Section
        lblTeamName.setRobotoFont(style: ._400, size: 21)

        lblCRR.setRobotoFont(style: ._400, size: 15)
        lblCRR_Value.setRobotoFont(style: ._400, size: 15)
        
        lblREQ.setRobotoFont(style: ._700, size: 15)
        lblREQ_Value.setRobotoFont(style: ._700, size: 15)
        
        lblCurrentStatus.setRobotoFont(style: ._400, size: 12)
        
        
        //MARK: Other Section
        lblBatterOne_Value_Name.setRobotoFont(style: ._400, size: 13)
        lblBatterOne_Value_R.setRobotoFont(style: ._400, size: 13)
        lblBatterOne_Value_B.setRobotoFont(style: ._400, size: 13)
        lblBatterOne_Value_4s.setRobotoFont(style: ._400, size: 13)
        lblBatterOne_Value_6s.setRobotoFont(style: ._400, size: 13)
        lblBatterOne_Value_SR.setRobotoFont(style: ._400, size: 13)
        
        lblBatterOne_Name.setRobotoFont(style: ._400, size: 13)
        lblBatterOne_R.setRobotoFont(style: ._500, size: 14)
        lblBatterOne_B.setRobotoFont(style: ._400, size: 13)
        lblBatterOne_4s.setRobotoFont(style: ._400, size: 13)
        lblBatterOne_6s.setRobotoFont(style: ._400, size: 13)
        lblBatterOne_SR.setRobotoFont(style: ._400, size: 13)
        
        lblBatterTwo_Name.setRobotoFont(style: ._400, size: 13)
        lblBatterTwo_R.setRobotoFont(style: ._500, size: 15)
        lblBatterTwo_B.setRobotoFont(style: ._400, size: 13)
        lblBatterTwo_4s.setRobotoFont(style: ._400, size: 13)
        lblBatterTwo_6s.setRobotoFont(style: ._400, size: 13)
        lblBatterTwo_SR.setRobotoFont(style: ._400, size: 13)
        
        lblBowler_Value_Name.setRobotoFont(style: ._400, size: 13)
        lblBowler_Value_O.setRobotoFont(style: ._400, size: 12)
        lblBowler_Value_M.setRobotoFont(style: ._400, size: 12)
        lblBowler_Value_R.setRobotoFont(style: ._400, size: 12)
        lblBowler_Value_W.setRobotoFont(style: ._400, size: 12)
        lblBowler_Value_ER.setRobotoFont(style: ._400, size: 12)
        
        lblBowler_Name.setRobotoFont(style: ._400, size: 12)
        lblBowler_O.setRobotoFont(style: ._400, size: 12)
        lblBowler_M.setRobotoFont(style: ._400, size: 12)
        lblBowler_R.setRobotoFont(style: ._400, size: 12)
        lblBowler_W.setRobotoFont(style: ._400, size: 12)
        lblBowler_ER.setRobotoFont(style: ._500, size: 12)
    }
    

}

extension MatchDetail_LiveScreen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return liveListModel.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let data = liveListModel[indexPath.row]
        
        switch data.cellType {
        case .partnerShipDetail:
            let cell = tableView.dequeueReusableCell(withIdentifier: "CommonLiveMatchDetailCell_TVC", for: indexPath) as! CommonLiveMatchDetailCell_TVC
            cell.cricbuzzMatchId = cricbuzzMatchId
            cell.matchLiveLineModel = self.matchLiveLineModel
            cell.updateFont()
            cell.matchCurrentScore()
            return cell
        case .playersOfTheMatch:
            let cell = tableView.dequeueReusableCell(withIdentifier: "Live_PlayerofMatch", for: indexPath) as! Live_PlayerofMatch
            cell.updateCell(hideExtraDetail: false)
            let imageId_A = Int64(Double("\(data.playersOfTheMatch?.faceImageID?.value ?? "0")") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
                cell.imgPlayerImage.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.lblPlayerName.text = data.playersOfTheMatch?.fullName?.value ?? ""

            return cell
        case .commentry:
            let cell = tableView.dequeueReusableCell(withIdentifier: "Live_CommentryCell", for: indexPath) as! Live_CommentryCell
            cell.lblCommantryDetail.attributedText = atributeForamte(makeBold: data.boldSectionList ?? [:], completeText: data.fullCommentaryText ?? "")
            return cell
        case .ballDetail:
            let cell = tableView.dequeueReusableCell(withIdentifier: "Live_BallDetailCell_TVC", for: indexPath) as! Live_BallDetailCell_TVC
            cell.viewBallStatus.layer.cornerRadius = 12.5
            cell.lbl_BallCount.text = data.commentaryList?.overNumber?.value ?? "0"
            cell.lbl_BallDetail.attributedText = atributeForamte(makeBold: data.boldSectionList ?? [:], completeText: data.fullCommentaryText ?? "")
            cell.lblBallStatus.text = data.ballStatus ?? ""
            cell.viewBallStatus.backgroundColor = UIColor(named: (data.ballStatusColor ?? ""))
            cell.viewBallStatus.isHidden = ((data.ballStatus ?? "") == "") ? true : false
            cell.mainBallViewCard.isHidden = ((data.ballStatus ?? "") == "") ? true : false
            return cell
        case .overDetail:
            let cell = tableView.dequeueReusableCell(withIdentifier: "Live_OverDetailCell_TVC", for: indexPath) as! Live_OverDetailCell_TVC
            
            let run = Int(Double(data.commentaryList?.overSeparator?.runs?.value ?? "0") ?? 0)
            let score = Int(Double(data.commentaryList?.overSeparator?.score?.value ?? "0") ?? 0)
            let wickets = Int(Double(data.commentaryList?.overSeparator?.wickets?.value ?? "0") ?? 0)
            
            let batStrikerRuns = Int(Double(data.commentaryList?.overSeparator?.batStrikerRuns?.value ?? "0") ?? 0)
            let batStrikerBalls = Int(Double(data.commentaryList?.overSeparator?.batStrikerBalls?.value ?? "0") ?? 0)
            
            let batNonStrikerRuns = Int(Double(data.commentaryList?.overSeparator?.batNonStrikerRuns?.value ?? "0") ?? 0)
            let batNonStrikerBalls = Int(Double(data.commentaryList?.overSeparator?.batNonStrikerBalls?.value ?? "0") ?? 0)
            
            let bowlOvers = Int(Double(data.commentaryList?.overSeparator?.bowlOvers?.value ?? "0") ?? 0)
            let bowlMaidens = Int(Double(data.commentaryList?.overSeparator?.bowlMaidens?.value ?? "0") ?? 0)
            let bowlRuns = Int(Double(data.commentaryList?.overSeparator?.bowlRuns?.value ?? "0") ?? 0)
            let bowlWickets = Int(Double(data.commentaryList?.overSeparator?.bowlWickets?.value ?? "0") ?? 0)
            
            cell.lbl_OverName.text = "OVER \(data.commentaryList?.overNumber?.value ?? "0")"
            cell.lbl_Run.text = "\(data.commentaryList?.overSeparator?.oSummary?.value ?? "") (\(run) RUNS)"
            cell.lbl_TeamName.text = "\(data.commentaryList?.batTeamName?.value ?? "")\n\(score)-\(wickets)"
            cell.lbl_BatStrikerNames.text = data.commentaryList?.overSeparator?.batStrikerNames?[0]?.value ?? ""
            cell.lbl_BatNonStrikerNames.text = data.commentaryList?.overSeparator?.batNonStrikerNames?[0]?.value ?? ""
            cell.lbl_BowlNames.text = data.commentaryList?.overSeparator?.bowlNames?[0]?.value ?? ""
            
            cell.lbl_BatStriker_Rate.text = "\(batStrikerRuns)(\(batStrikerBalls))"
            cell.lbl_BatNonStriker_Rate.text = "\(batNonStrikerRuns)(\(batNonStrikerBalls))"
            cell.lbl_BowlOver.text = "\(bowlOvers)-\(bowlMaidens)-\(bowlRuns)-\(bowlWickets)"
            return cell
        }
     
    }
    
}

extension MatchDetail_LiveScreen_VC {
    
    func matchCommantryAPI() {
        let id = Int(Double(cricbuzzMatchId) ?? 0)
        if(id == 0) { return }
        
        let urlStr = UrlConstant().matchDetailURL + "\(cricbuzzMatchId)/commentary"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.liveTabListModel = try? JSONDecoder().decode(LiveTabListModel.self, from: data!)
                    
                    DispatchQueue.main.asyncAfter(deadline: .now()+3, execute: {
                        //self.liveListModel.removeAll()
                        //self.tblLiveData.reloadData()
                        //self.liveLineAPI()
                    })
                    
                    DispatchQueue.main.async {
                        self.isUpdateStatus_Commantry = true
                        
                        self.view.isHidden = false
                        
                        self.lblLastWicket.attributedText = createAttributedString3_Live(scoreWickets: "Last Wkt", overs: "-")
                        if let lastWicket = self.liveTabListModel?.miniscore?.lastWicket?.value {
                            var scoreValue = ""
                            var lastWicketValue = ""
                            if let score = extractScoreFormat(lastWicket) {
                                scoreValue = score
                            }
                            
                            if(lastWicket.contains(" c ")) {
                                lastWicketValue = lastWicket.components(separatedBy: "c").first ?? ""
                            }else if(lastWicket.contains(" run out ")) {
                                lastWicketValue = lastWicket.components(separatedBy: "run out").first ?? ""
                            }else if(lastWicket.contains(" b ")) {
                                lastWicketValue = lastWicket.components(separatedBy: "b").first ?? ""
                            }
                            
                            self.lblLastWicket.attributedText = createAttributedString3_Live(scoreWickets: "Last Wkt", overs: "\(lastWicketValue) \(scoreValue)")
                        }
                        
                        if let status = self.liveTabListModel?.miniscore?.status?.value, status != "" {
                            self.lblCurrentStatus.text = status
                            self.lblMatchStatus_MatchFinished.text = status
                            self.lblMatchStatus_MatchUpcoming.text = status
                        }else if let status = self.liveTabListModel?.miniscore?.matchScoreDetails?.customStatus?.value, status != "" {
                            self.lblCurrentStatus.text = status
                            self.lblMatchStatus_MatchFinished.text = status
                            self.lblMatchStatus_MatchUpcoming.text = status
                        }else if let status = self.liveTabListModel?.matchHeader?.status?.value, status != "" {
                            self.lblCurrentStatus.text = status
                            self.lblMatchStatus_MatchFinished.text = status
                            self.lblMatchStatus_MatchUpcoming.text = status
                        }
                        
                        if let batsmanNonStriker = self.liveTabListModel?.miniscore?.batsmanNonStriker {
                            self.lblBatterOne_Name.text = batsmanNonStriker.batName?.value ?? ""
                            self.lblBatterOne_R.text = "\(Int(Double(batsmanNonStriker.batRuns?.value ?? "") ?? 0))"
                            self.lblBatterOne_B.text = "\(Int(Double(batsmanNonStriker.batBalls?.value ?? "") ?? 0))"
                            self.lblBatterOne_4s.text = "\(Int(Double(batsmanNonStriker.batFours?.value ?? "") ?? 0))"
                            self.lblBatterOne_6s.text = "\(Int(Double(batsmanNonStriker.batSixes?.value ?? "") ?? 0))"
                            self.lblBatterOne_SR.text = String(format: "%.2f", Double(batsmanNonStriker.batStrikeRate?.value ?? "") ?? 0)
                        }
                        
                        if let batsmanStriker = self.liveTabListModel?.miniscore?.batsmanStriker {
                            self.lblBatterTwo_Name.text = batsmanStriker.batName?.value ?? ""
                            self.lblBatterTwo_R.text = "\(Int(Double(batsmanStriker.batRuns?.value ?? "") ?? 0))"
                            self.lblBatterTwo_B.text = "\(Int(Double(batsmanStriker.batBalls?.value ?? "") ?? 0))"
                            self.lblBatterTwo_4s.text = "\(Int(Double(batsmanStriker.batFours?.value ?? "") ?? 0))"
                            self.lblBatterTwo_6s.text = "\(Int(Double(batsmanStriker.batSixes?.value ?? "") ?? 0))"
                            self.lblBatterTwo_SR.text = String(format: "%.2f", Double(batsmanStriker.batStrikeRate?.value ?? "") ?? 0)
                        }
                        
                        if let bowlerStriker = self.liveTabListModel?.miniscore?.bowlerStriker {
                            self.lblBowler_Name.text = bowlerStriker.bowlName?.value ?? ""
                            self.lblBowler_O.text = String(format: "%.2f", Double(bowlerStriker.bowlOvs?.value ?? "") ?? 0)
                            self.lblBowler_M.text = "\(Int(Double(bowlerStriker.bowlMaidens?.value ?? "") ?? 0))"
                            self.lblBowler_R.text = "\(Int(Double(bowlerStriker.bowlRuns?.value ?? "") ?? 0))"
                            self.lblBowler_W.text = "\(Int(Double(bowlerStriker.bowlWkts?.value ?? "") ?? 0))"
                            self.lblBowler_ER.text = String(format: "%.2f", Double(bowlerStriker.bowlEcon?.value ?? "") ?? 0)
                        }
                        
                        if let partnerShip = self.liveTabListModel?.miniscore?.partnerShip {
                            let run = Int(Double(partnerShip.runs?.value ?? "0") ?? 0)
                            let ball = Int(Double(partnerShip.balls?.value ?? "0") ?? 0)
                            self.lblPartnerShip.attributedText = createAttributedString2_Live(scoreWickets: "P'Ship", overs: "\(run)(\(ball))")
                        }
                    
                        if((self.liveTabListModel?.matchHeader?.playersOfTheMatch?.count ?? 0) != 0) {
                            for item in self.liveTabListModel?.matchHeader?.playersOfTheMatch ?? [] {
                                if(self.matchType != .Upcoming) {
                                    let data = LiveListModel(
                                        cellType: .playersOfTheMatch,
                                        playersOfTheMatch: item
                                    )
                                    self.liveListModel.append(data)
                                }
                            }
                        }else{
                            if(self.matchType != .Upcoming) {
                                let data = LiveListModel(
                                    cellType: .partnerShipDetail
                                )
                                self.liveListModel.append(data)
                            }
                        }
                        
                        
                        for item in self.liveTabListModel?.commentaryList ?? [] {
                        
                            var boldData:[String: String] = [:]
                            for i in 0..<(item?.commentaryFormats?.bold?.formatID?.count ?? 0) {
                                boldData[item?.commentaryFormats?.bold?.formatID?[i]?.value ?? ""] = item?.commentaryFormats?.bold?.formatValue?[i]?.value ?? ""
                            }
                            
                            if (item?.overSeparator) != nil {
                                let data = LiveListModel(
                                    cellType: .overDetail,
                                    commentaryList: item,
                                    boldSectionList: boldData,
                                    fullCommentaryText: "\(item?.commText?.value ?? "")".trimmingCharacters(in: .whitespacesAndNewlines)
                                )
                                self.liveListModel.append(data)
                            }else if (item?.overNumber) != nil {
                                var ballStatus = ""
                                var color = ""
                                let event = (item?.event?.value ?? "").lowercased()
                                if(event == "SIX".lowercased()) {
                                    ballStatus = "6"
                                    color = "six_color"
                                }else if(event == "WICKET".lowercased()) {
                                    ballStatus = "W"
                                    color = "wicket_color"
                                }else if(event == "FOUR".lowercased()) {
                                    ballStatus = "4"
                                    color = "four_color"
                                }else if(event == "NONE".lowercased()) {
                                    ballStatus = ""
                                    color = ""
                                }
                                let data = LiveListModel(
                                    cellType: .ballDetail,
                                    commentaryList: item,
                                    boldSectionList: boldData,
                                    fullCommentaryText: "\(item?.commText?.value ?? "")".trimmingCharacters(in: .whitespacesAndNewlines),
                                    ballStatus: ballStatus,
                                    ballStatusColor: color
                                )
                                self.liveListModel.append(data)
                            }else{
                                let data = LiveListModel(
                                    cellType: .commentry,
                                    commentaryList: item,
                                    boldSectionList: boldData,
                                    fullCommentaryText: "\(item?.commText?.value ?? "")".trimmingCharacters(in: .whitespacesAndNewlines)
                                )
                                self.liveListModel.append(data)
                            }
                        }
                        
                        self.tblLiveData.reloadData()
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
    
    func liveLineAPI() {
        let urlStr = UrlConstant().liveMatchURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        let params : [String:String] = [
            "match_id":matchId.replacingOccurrences(of: ".0", with: ""),
        ]
        ApiService.callPostAPI(url: url, params: params) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    
                    self.matchLiveLineModel = try JSONDecoder().decode(MatchLiveLineModel.self, from: data!)
                                        
                    DispatchQueue.main.async { [self] in
                        self.isUpdateStatus_Live = true
                        
                        //MARK: Match Live
                        let battingTeam = Double(self.matchLiveLineModel?.data.battingTeam?.value ?? "0") ?? 0
                        let teamA_ID = Double(self.matchLiveLineModel?.data.teamAID?.value ?? "0") ?? 0
                        let teamB_ID = Double(self.matchLiveLineModel?.data.teamBID?.value ?? "0") ?? 0
                        
                        if(battingTeam == teamA_ID){
                            let scoreTeamA = (matchLiveLineModel?.data.teamAScores?.value ?? "")
                            let overTeamA = (matchLiveLineModel?.data.teamAOver?.value ?? "")
                            
                            lblTeamName.text = matchLiveLineModel?.data.teamAShort?.value ?? ""
                            if(scoreTeamA != "" && overTeamA != "") {
                                lblScore.attributedText = createAttributedString_Live(scoreWickets: "\(scoreTeamA)",overs: "(\(overTeamA))")
                            }else{
                                lblScore.text = "-"
                            }
                            
                            
                            lblCRR_Value.text = String(format: "%.2f", Double(matchLiveLineModel?.data.currRate?.value ?? "0") ?? 0)
                            lblREQ_Value.text = String(format: "%.2f", Double(matchLiveLineModel?.data.rrRate?.value ?? "0") ?? 0)
                        }else{
                            let scoreTeamB = (matchLiveLineModel?.data.teamBScores?.value ?? "")
                            let overTeamB = (matchLiveLineModel?.data.teamBOver?.value ?? "")
                            
                            lblTeamName.text = matchLiveLineModel?.data.teamBShort?.value ?? ""
                            if(scoreTeamB != "" && overTeamB != "") {
                                lblScore.attributedText = createAttributedString_Live(scoreWickets: "\(scoreTeamB)",overs: "(\(overTeamB))")
                            }else{
                                lblScore.text = "-"
                            }
                            
                            lblCRR_Value.text = String(format: "%.2f", Double(matchLiveLineModel?.data.currRate?.value ?? "0") ?? 0)
                            lblREQ_Value.text = String(format: "%.2f", Double(matchLiveLineModel?.data.rrRate?.value ?? "0") ?? 0)
                        }
                        
                        //MARK: Match Finished
                        lblTeamA_MatchFinished.text = matchLiveLineModel?.data.teamAShort?.value ?? ""
                        lblTeamB_MatchFinished.text = matchLiveLineModel?.data.teamBShort?.value ?? ""
                        
                        let scoreTeamA = (matchLiveLineModel?.data.teamAScores?.value ?? "")
                        let overTeamA = (matchLiveLineModel?.data.teamAOver?.value ?? "")
                        if(scoreTeamA != "" && overTeamA != "") {
                            lblTeamA_Score_MatchFinished.text = "\(scoreTeamA) (\(overTeamA))"
                        }else{
                            lblTeamA_Score_MatchFinished.text = "-"
                        }
                        
                        
                        let scoreTeamB = (matchLiveLineModel?.data.teamAScores?.value ?? "")
                        let overTeamB = (matchLiveLineModel?.data.teamAOver?.value ?? "")
                        if(scoreTeamA != "" && overTeamA != "") {
                            lblTeamB_Score_MatchFinished.text = "\(scoreTeamB) (\(overTeamB))"
                        }else{
                            lblTeamA_Score_MatchFinished.text = "-"
                        }
                        
                        //MARK: Match Finished
                        lblTeamA_MatchUpcoming.text = matchLiveLineModel?.data.teamAShort?.value ?? ""
                        if let url = URL(string: self.matchLiveLineModel?.data.teamAImg?.value ?? "") {
                            imgTeamA_MatchUpcoming.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }

                        lblTeamB_MatchUpcoming.text = matchLiveLineModel?.data.teamBShort?.value ?? ""
                        if let url = URL(string: self.matchLiveLineModel?.data.teamBImg?.value ?? "") {
                            imgTeamB_MatchUpcoming.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        
                        tblLiveData.reloadData()
                    }
                }catch{
                    DispatchQueue.main.async {
                        print("\(error)")
                        self.showToast(message: "\(error)")
                    }
                }
            }else{
                DispatchQueue.main.async {
                    self.showToast(message: "\(message)")
                }
            }

        }
    }
}


struct LiveListModel {
    var cellType: LiveCellStatus
    var playersOfTheMatch: PlayersOfTheMatch_LiveTabList?
    var commentaryList: CommentaryList_LiveTabList?
    var boldSectionList: [String: String]?
    var fullCommentaryText: String?
    var ballStatus: String?
    var ballStatusColor: String?
}

enum LiveCellStatus {
    case partnerShipDetail
    case playersOfTheMatch
    case commentry
    case overDetail
    case ballDetail
}

func extractScoreFormat(_ input: String) -> String? {
    // Define the regex pattern for "Number(Number)"
    let pattern = #"\d+\(\d+\)"#
    
    do {
        let regex = try NSRegularExpression(pattern: pattern)
        let range = NSRange(input.startIndex..<input.endIndex, in: input)
        
        // Check if the pattern exists in the input string
        if let match = regex.firstMatch(in: input, options: [], range: range) {
            if let matchedRange = Range(match.range, in: input) {
                return String(input[matchedRange]) // Return the matched string
            }
        }
    } catch {
        print("Invalid regex pattern: \(error.localizedDescription)")
    }
    
    return nil // Return nil if no match found
}
