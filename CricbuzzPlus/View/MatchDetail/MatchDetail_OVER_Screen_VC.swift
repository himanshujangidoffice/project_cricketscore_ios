//
//  MatchDetail_OVER_Screen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit

class MatchDetail_OVER_Screen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    var matchType: MatchDetailType = .Live
    
    var matchId = ""
    var cricbuzzMatchId = ""
    
    @IBOutlet weak var lblTeamName: UILabel!
    @IBOutlet weak var lblScore: UILabel!
    
    @IBOutlet weak var lblCRR: UILabel!
    @IBOutlet weak var lblCRR_Value: UILabel!
    
    @IBOutlet weak var lblREQ: UILabel!
    @IBOutlet weak var lblREQ_Value: UILabel!
    
    @IBOutlet weak var lblCurrentStatus: UILabel!
    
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
    
    func updateFont() {
        lblTeamName.setRobotoFont(style: ._400, size: 16)
        //lblScore.setRobotoFont(style: ._400, size: 14)
        
        lblCRR.setRobotoFont(style: ._400, size: 15)
        lblCRR_Value.setRobotoFont(style: ._400, size: 15)
        
        lblREQ.setRobotoFont(style: ._700, size: 15)
        lblREQ_Value.setRobotoFont(style: ._700, size: 15)
        
        lblCurrentStatus.setRobotoFont(style: ._400, size: 13)
        
        //lblPartnerShip.setRobotoFont(style: ._400, size: 14)
        //lblLastWicket.setRobotoFont(style: ._400, size: 14)
        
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
    
    @IBOutlet weak var tblOversList: UITableView!
    var matchOverModel: MatchOverModel?
    var overDetail:[OverDetail] = []
    
    var liveTabListModel: LiveTabListModel?
    var liveListModel:[LiveListModel] = []
    
    var parentVC: MatchDetailScreen_VC?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateFont()
        onLoadScreen()
        
        matchOverModel = nil
        overDetail.removeAll()
        tblOversList.reloadData()
        
        MatchOverList()
        matchCommantryAPI()
    }

    func onLoadScreen() {
        tblOversList.delegate = self
        tblOversList.dataSource = self
        tblOversList.register(UINib(nibName: "MatchDetailOverCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchDetailOverCell_TVC")
        tblOversList.register(UINib(nibName: "MatchDetail_Over_PlayerOfMatchCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchDetail_Over_PlayerOfMatchCell_TVC")
    }
    
}

extension MatchDetail_OVER_Screen_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return overDetail.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let data = overDetail[indexPath.row]
        
        //if(data.isPrayerofMatch == true) {
            //let cell = tableView.dequeueReusableCell(withIdentifier: "MatchDetail_Over_PlayerOfMatchCell_TVC") as! //MatchDetail_Over_PlayerOfMatchCell_TVC
            //cell.viewImgProfiel.clipsToBounds = true
            //cell.viewImgProfiel.layer.cornerRadius = cell.viewImgProfiel.frame.height/2
            //let imageId_A = Int64(Double("\(data.playersOfTheMatch?.faceImageID?.value ?? "0")") ?? 0)
            //if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
            //    cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            //}
            //cell.lbl_Profile.text = "\(data.playersOfTheMatch?.fullName?.value ?? "")"
            //return cell
        //}else{
            //let cell = tableView.dequeueReusableCell(withIdentifier: "MatchDetailOverCell_TVC") as! MatchDetailOverCell_TVC
            //let over = Double(data.overSummaryList?.overNum?.value ?? "0") ?? 0
            //cell.lbl_Over.text = "Ov \(Int(ceil(over)))"
            //
            //let run = "\(Int(Double(data.overSummaryList?.runs?.value ?? "0") ?? 0))"
            //cell.lbl_Run.text = "\(run) runs"
            //
            //var overDetial = ""
            //for item in data.overSummaryList?.bowlNames ?? [] {
            //    overDetial.append("& \(item?.value ?? "")")
            //}
            //overDetial.append(" to")
            //for item in data.overSummaryList?.batStrikerNames ?? [] {
            //    overDetial.append(" \(item?.value ?? "") &")
            //}
            //cell.lbl_OverDetail.text = String(overDetial.dropFirst().dropLast())
//
            //let dataArr = "\(data.overSummaryList?.oSummary?.value ?? "")".components(separatedBy: " ")
            //cell.overList = dataArr.filter({ value in
            //    return !(value == "")
            //})
            //cell.updateCell()
            //return cell
        //}
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "MatchDetailOverCell_TVC") as! MatchDetailOverCell_TVC
        let over = Double(data.overSepMatchOver?.overNum?.value ?? "0") ?? 0
        cell.lbl_Over.text = "Ov \(Int(ceil(over)))"
        
        let run = "\(Int(Double(data.overSepMatchOver?.runs?.value ?? "0") ?? 0))"
        cell.lbl_Run.text = "\(run) runs"
        
        var overDetial = ""
        for item in data.overSepMatchOver?.ovrBowlNames ?? [] {
            overDetial.append("& \(item?.value ?? "")")
        }
        overDetial.append(" to")
        for item in data.overSepMatchOver?.ovrBatNames ?? [] {
            overDetial.append(" \(item?.value ?? "") &")
        }
        cell.lbl_OverDetail.text = String(overDetial.dropFirst().dropLast())

        let dataArr = "\(data.overSepMatchOver?.overSummary?.value ?? "")".components(separatedBy: " ")
        cell.overList = dataArr.filter({ value in
            return !(value == "")
        })
        
        cell.updateCell()
        return cell
    }
    
}

extension MatchDetail_OVER_Screen_VC {
    
    func MatchOverList() {
        let id = Int(Double(cricbuzzMatchId) ?? 0)
        if(id == 0) { return }
        
        let urlStr = UrlConstant().matchDetailURL + "\(cricbuzzMatchId)/overs"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                self.matchOverModel = try! JSONDecoder().decode(MatchOverModel.self, from: data!)
                //print("matchOverModel - \(self.matchOverModel)")
                DispatchQueue.main.async {
                    
//                    for item in self.matchOverModel?.matchScoreDetails?.inningsScoreList ?? [] {
//                        let inningsID = Int(Double(item?.inningsID?.value ?? "0") ?? 0)
//                        if(inningsID == 1) {
//                            self.lblTeamA_name.text = "\(item?.batTeamName?.value ?? "")"
//                            let score = Int(Double(item?.score?.value ?? "0") ?? 0)
//                            let wickets = Int(Double(item?.wickets?.value ?? "0") ?? 0)
//                            let overs = "\(item?.overs?.value ?? "")"
//                            self.lblTeamA_score.text = "\(score)-\(wickets)(\(overs))"
//                        }else{
//                            self.lblTeamB_name.text = "\(item?.batTeamName?.value ?? "")"
//                            let score = Int(Double(item?.score?.value ?? "0") ?? 0)
//                            let wickets = Int(Double(item?.wickets?.value ?? "0") ?? 0)
//                            let overs = "\(item?.overs?.value ?? "")"
//                            self.lblTeamB_score.text = "\(score)-\(wickets)(\(overs))"
//                        }
//                    }
//                    self.lbl_Status.text = "\(self.matchOverModel?.matchScoreDetails?.customStatus?.value ?? "")"
                    
//                    for item in self.matchOverModel?.matchHeader?.playersOfTheMatch ?? [] {
//                        let data = OverDetail(
//                            isPrayerofMatch: true,
//                            playersOfTheMatch: item
//                        )
//                        self.overDetail.append(data)
//                    }
                    
                    for item in self.matchOverModel?.overSepList?.overSep ?? [] {
                        let data = OverDetail(
                            isPrayerofMatch: false,
                            overSepMatchOver: item
                        )
                        self.overDetail.append(data)
                    }
                    self.tblOversList.reloadData()
                }
            }else{
                print("Error")
            }
        })
    }
    
    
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
                    self.liveTabListModel = try! JSONDecoder().decode(LiveTabListModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.view.isHidden = false
                        if let matchesDetail = self.liveTabListModel?.miniscore?.matchScoreDetails?.inningsScoreList?.first {
                            let score = Int(Double(matchesDetail?.score?.value ?? "0") ?? 0)
                            let wickets = Int(Double(matchesDetail?.wickets?.value ?? "0") ?? 0)
                            let overs = Double(matchesDetail?.overs?.value ?? "0") ?? 0
                            
                            //self.lblScore.text = "\(score)-\(wickets) (\(overs))"
                            self.lblScore.attributedText = createAttributedString_Live(scoreWickets: "\(score)-\(wickets)",overs: "(\(overs))")
                            self.lblTeamName.text = matchesDetail?.batTeamName?.value ?? ""
                        }
                        
                        if let currentRunRate = self.liveTabListModel?.miniscore?.currentRunRate?.value {
                            let currentRunRateValue = String(format: "%.2f", Double(currentRunRate) ?? 0)
                            self.lblCRR_Value.text = "\(currentRunRateValue)"
                        }
                        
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
                        
                        if let requiredRunRate = self.liveTabListModel?.miniscore?.requiredRunRate?.value {
                            let requiredRunRateValue = String(format: "%.2f", Double(requiredRunRate) ?? 0)
                            self.lblREQ_Value.text = "\(requiredRunRateValue)"
                        }
                        
                        if let status = self.liveTabListModel?.miniscore?.status?.value {
                            self.lblCurrentStatus.text = status
                        }else if let status = self.liveTabListModel?.miniscore?.status?.value {
                            self.lblCurrentStatus.text = status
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
                        
                        
                        //self.lblTeamA.text = self.liveTabListModel?.matchHeader?.team1?.shortName?.value ?? ""
                        //self.lblTeamB.text = self.liveTabListModel?.matchHeader?.team2?.shortName?.value ?? ""
                        
                        let TeamList = self.liveTabListModel?.miniscore?.matchScoreDetails?.inningsScoreList ?? []
                        for item in TeamList {
                            let inningsID = Int(Double(item?.inningsID?.value ?? "0") ?? 0)
                            if(inningsID == 1) {
                                let score = Int(Double(item?.score?.value ?? "0") ?? 0)
                                let wickets = Int(Double(item?.wickets?.value ?? "0") ?? 0)
                                let over = Double(item?.overs?.value ?? "0") ?? 0
                                
                                //self.lblTeamA.text = item?.batTeamName?.value ?? ""
                                //self.lblTeamA_Score.text = "\(score)-\(wickets) (\(over))"
                            }else if(inningsID == 2) {
                                let score = Int(Double(item?.score?.value ?? "0") ?? 0)
                                let wickets = Int(Double(item?.wickets?.value ?? "0") ?? 0)
                                let over = Double(item?.overs?.value ?? "0") ?? 0
                                
                                //self.lblTeamB.text = item?.batTeamName?.value ?? ""
                                //self.lblTeamB_Score.text = "\(score)-\(wickets) (\(over))"
                            }
                        }
                        
                        //self.lblMatchStatus.text = self.liveTabListModel?.miniscore?.status?.value ?? ""
                        
                        for item in self.liveTabListModel?.matchHeader?.playersOfTheMatch ?? [] {
                            let data = LiveListModel(
                                cellType: .playersOfTheMatch,
                                playersOfTheMatch: item
                            )
                            self.liveListModel.append(data)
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


struct OverDetail {
    var isPrayerofMatch: Bool
    var overSepMatchOver: OverSep_MatchOver?
}
