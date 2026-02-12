//
//  ScoreCardCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 28/07/24.
//

import UIKit

class ScoreCardCell_TVC: UITableViewCell, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var viewTitleCard: UIView!
    @IBOutlet weak var lbl_TeamTitle: UILabel!
    @IBOutlet weak var lbl_Score: UILabel!
    @IBOutlet weak var imgArrow: UIImageView!
    
    @IBOutlet weak var tblTeamPlayer: UITableView!
    @IBOutlet weak var heightTable: NSLayoutConstraint!
    
    @IBOutlet weak var lblExtraValue: UILabel!
    @IBOutlet weak var lbl_ExtraDetail: UILabel!
    @IBOutlet weak var lbl_TotalValue: UILabel!
    @IBOutlet weak var lbl_Total: UILabel!
    @IBOutlet weak var lbl_CRR: UILabel!
    
    @IBOutlet weak var lblYetToBet: UILabel!
    @IBOutlet weak var lbl_PlayerNotPlay: UILabel!
    
    @IBOutlet weak var tblBowlerPlayer: UITableView!
    @IBOutlet weak var heightBowlerPlayer: NSLayoutConstraint!
    
    @IBOutlet weak var tblFallofWicket: UITableView!
    @IBOutlet weak var heigthFallofWicket: NSLayoutConstraint!
    
    @IBOutlet weak var tblPowerPlay: UITableView!
    @IBOutlet weak var heightPowerPlay: NSLayoutConstraint!
    @IBOutlet weak var btnOpenDetail: UIButton!
    @IBOutlet weak var viewDetail: UIStackView!
    
    
    var scorecardMatchDetail: ScoreCard_MatchDetailScorCard?
    var batsmenData: [BatsmenDatum_MatchDetailScorCard?] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func updateCell() {
        //MARK: Font Update Here - - -
        
        lbl_TeamTitle.setRobotoFont(style: ._500, size: 14)
        lbl_Score.setRobotoFont(style: ._500, size: 14)
        
        lblExtraValue.setRobotoFont(style: ._500, size: 14)
        lbl_ExtraDetail.setRobotoFont(style: ._400, size: 14)
        lbl_TotalValue.setRobotoFont(style: ._500, size: 14)
        lbl_Total.setRobotoFont(style: ._500, size: 14)
        lbl_CRR.setRobotoFont(style: ._500, size: 14)
        
        lblYetToBet.setRobotoFont(style: ._500, size: 14)
        lbl_PlayerNotPlay.setRobotoFont(style: ._400, size: 13)
        
        
        batsmenData = scorecardMatchDetail?.batTeamDetails?.batsmenData ?? []
        var batsmenNotPlayData = ""
        batsmenData = batsmenData.filter { value in
            let playerNotPlay = value?.batName?.value ?? ""
            let ball = "\(Int(Double(value?.balls?.value ?? "0") ?? 0))"
            let outDesc = "\(value?.outDesc?.value ?? "")"
            let runs = "\(Int(Double(value?.runs?.value ?? "0") ?? 0))"
            let dots = "\(Int(Double(value?.dots?.value ?? "0") ?? 0))"
            let fours = "\(Int(Double(value?.fours?.value ?? "0") ?? 0))"
            let sixes = "\(Int(Double(value?.sixes?.value ?? "0") ?? 0))"
            if(ball == "0" && outDesc == "" && runs == "0" && dots == "0" && fours == "0" && sixes == "0") {
                batsmenNotPlayData.append("\(playerNotPlay), ")
            }
            return !(ball == "0" && outDesc == "" && runs == "0" && dots == "0" && fours == "0" && sixes == "0")
        }
        
        lbl_PlayerNotPlay.text = batsmenNotPlayData
        lbl_TeamTitle.text = scorecardMatchDetail?.batTeamDetails?.batTeamName?.value ?? ""
        let score = Int(Double(scorecardMatchDetail?.scoreDetails?.runs?.value ?? "0") ?? 0)
        let wicket = Int(Double(scorecardMatchDetail?.scoreDetails?.wickets?.value ?? "0") ?? 0)
        let over = scorecardMatchDetail?.scoreDetails?.overs?.value ?? "0"
        lbl_Score.text = "\(score)-\(wicket) (\(over))"
        let extraTotal = Int(Double(scorecardMatchDetail?.extrasData?.total?.value ?? "0") ?? 0)
        let byesTotal = "b \(Int(Double(scorecardMatchDetail?.extrasData?.byes?.value ?? "0") ?? 0))"
        let legByesTotal = "lb \(Int(Double(scorecardMatchDetail?.extrasData?.legByes?.value ?? "0") ?? 0))"
        let widesTotal = "w \(Int(Double(scorecardMatchDetail?.extrasData?.wides?.value ?? "0") ?? 0))"
        let noBallsTotal = "nb \(Int(Double(scorecardMatchDetail?.extrasData?.noBalls?.value ?? "0") ?? 0))"
        let penaltyTotal = "p \(Int(Double(scorecardMatchDetail?.extrasData?.penalty?.value ?? "0") ?? 0))"
        lbl_ExtraDetail.text = "\(extraTotal) \(byesTotal), \(legByesTotal), \(legByesTotal), \(widesTotal), \(noBallsTotal), \(penaltyTotal)"
        lbl_Total.text = "\(score)-\(wicket) (\(over))"
        
        let crr = Double(scorecardMatchDetail?.scoreDetails?.runRate?.value ?? "0") ?? 0
        let formattedCRR = String(format: "%.2f", crr)
        lbl_CRR.text = "CRR \(formattedCRR)"
        
        tblTeamPlayer.delegate = self
        tblTeamPlayer.dataSource = self
        tblTeamPlayer.register(UINib(nibName: "BatterCell_TVC", bundle: nil), forCellReuseIdentifier: "BatterCell_TVC")
        tblTeamPlayer.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        
        tblBowlerPlayer.delegate = self
        tblBowlerPlayer.dataSource = self
        tblBowlerPlayer.register(UINib(nibName: "BatterCell_TVC", bundle: nil), forCellReuseIdentifier: "BatterCell_TVC")
        tblBowlerPlayer.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        
        tblFallofWicket.delegate = self
        tblFallofWicket.dataSource = self
        tblFallofWicket.register(UINib(nibName: "BatterCell_TVC", bundle: nil), forCellReuseIdentifier: "BatterCell_TVC")
        tblFallofWicket.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        
        tblPowerPlay.delegate = self
        tblPowerPlay.dataSource = self
        tblPowerPlay.register(UINib(nibName: "BatterCell_TVC", bundle: nil), forCellReuseIdentifier: "BatterCell_TVC")
        tblPowerPlay.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
    }
    
    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        if(keyPath == "contentSize"){
            if let newvalue = change?[.newKey] as? CGSize {
                if object as? UITableView == tblTeamPlayer {
                    heightTable.constant = newvalue.height
                } else if object as? UITableView == tblBowlerPlayer {
                    heightBowlerPlayer.constant = newvalue.height
                } else if object as? UITableView == tblFallofWicket {
                    heigthFallofWicket.constant = newvalue.height
                } else if object as? UITableView == tblPowerPlay {
                    heightPowerPlay.constant = newvalue.height
                }
            }
        }
    }
    
}


extension ScoreCardCell_TVC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if(tblTeamPlayer == tableView) {
            return (batsmenData.count) + 1
        }else if(tblBowlerPlayer == tableView) {
            return (scorecardMatchDetail?.bowlTeamDetails?.bowlersData?.count ?? 0) + 1
        }else if(tblFallofWicket == tableView) {
            return (scorecardMatchDetail?.wicketsData?.count ?? 0) + 1
        }else{
            return 2
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "BatterCell_TVC", for: indexPath) as! BatterCell_TVC
        cell.updateFont()
        if(tblTeamPlayer == tableView) {
            cell.viewBatterDetail.isHidden = false
            cell.viewBowler.isHidden = true
            cell.viewFallofWickets.isHidden = true
            
            if(indexPath.row == 0) {
                cell.lbl_PlayerName.text = "Batter"
                cell.lbl_Run.text = "R"
                cell.lbl_B.text = "B"
                cell.lbl_4Run.text = "4s"
                cell.lbl_6Run.text = "6s"
                cell.lbl_SR.text = "SR"
                
                cell.lbl_PlayerName.textColor = UIColor(named: "757575")
                cell.lbl_Run.textColor = UIColor(named: "757575")
                cell.lbl_B.textColor = UIColor(named: "757575")
                cell.lbl_4Run.textColor = UIColor(named: "757575")
                cell.lbl_6Run.textColor = UIColor(named: "757575")
                cell.lbl_SR.textColor = UIColor(named: "757575")
                cell.viewBatterDetail.backgroundColor = UIColor(named: "D4F1EC")
                cell.lblBottomLine.isHidden = true
                
                cell.viewDetail.isHidden = true
            }else{
                let data = batsmenData[indexPath.row-1]
                cell.lbl_PlayerName.text = "\(data?.batName?.value ?? "")"
                
                cell.lbl_Run.setRobotoFont(style: ._500, size: 13)
                cell.lbl_Run.text = "\(Int(Double(data?.runs?.value ?? "0") ?? 0))"
                cell.lbl_B.text = "\(Int(Double(data?.balls?.value ?? "0") ?? 0))"
                cell.lbl_4Run.text = "\(Int(Double(data?.fours?.value ?? "0") ?? 0))"
                cell.lbl_6Run.text = "\(Int(Double(data?.sixes?.value ?? "0") ?? 0))"
                cell.lbl_SR.text = "\(data?.strikeRate?.value ?? "")"
                cell.lbl_Detail.text = "\(data?.outDesc?.value ?? "")"
                
                cell.lbl_PlayerName.textColor = UIColor(named: "1A6990")
                cell.lbl_Run.textColor = UIColor(named: "1D1E20")
                cell.lbl_B.textColor = UIColor(named: "1D1E20")
                cell.lbl_4Run.textColor = UIColor(named: "1D1E20")
                cell.lbl_6Run.textColor = UIColor(named: "1D1E20")
                cell.lbl_SR.textColor = UIColor(named: "1D1E20")
                cell.lbl_Detail.textColor = UIColor(named: "757575")
                cell.viewBatterDetail.backgroundColor = UIColor(named: "white_FFFFFF")
                cell.lblBottomLine.isHidden = false
                
                cell.viewDetail.isHidden = false
            }
        }else if(tblBowlerPlayer == tableView) {
            cell.viewBatterDetail.isHidden = true
            cell.viewBowler.isHidden = false
            cell.viewFallofWickets.isHidden = true
            cell.viewDetail.isHidden = true
            
            if(indexPath.row == 0) {
                cell.lbl_BowlerName.text = "Bowler"
                cell.lbl_Bowler_O.text = "O"
                cell.lbl_Bowler_M.text = "M"
                cell.lbl_Bowler_R.text = "R"
                cell.lbl_Bowler_W.text = "W"
                cell.lbl_Bowler_ER.text = "ER"
                cell.lbl_BowlerName.textColor = UIColor(named: "757575")
                cell.lbl_Bowler_O.textColor = UIColor(named: "757575")
                cell.lbl_Bowler_M.textColor = UIColor(named: "757575")
                cell.lbl_Bowler_R.textColor = UIColor(named: "757575")
                cell.lbl_Bowler_W.textColor = UIColor(named: "757575")
                cell.lbl_Bowler_ER.textColor = UIColor(named: "757575")
                cell.viewBowler.backgroundColor = UIColor(named: "D4F1EC")
                cell.lblBottomLine.isHidden = true
            }else{
                let data = scorecardMatchDetail?.bowlTeamDetails?.bowlersData?[indexPath.row-1]
                cell.lbl_BowlerName.text = "\(data?.bowlName?.value ?? "")"
                cell.lbl_Bowler_O.text = "\(data?.overs?.value ?? "")"
                cell.lbl_Bowler_M.text = "\(Int(Double(data?.maidens?.value ?? "0") ?? 0))"
                cell.lbl_Bowler_R.text = "\(Int(Double(data?.runs?.value ?? "0") ?? 0))"
                cell.lbl_Bowler_W.setRobotoFont(style: ._500, size: 14)
                cell.lbl_Bowler_W.text = "\(Int(Double(data?.wickets?.value ?? "0") ?? 0))"
                cell.lbl_Bowler_ER.text = "\(Double(data?.economy?.value ?? "0") ?? 0)"
                
                cell.lbl_BowlerName.textColor = UIColor(named: "1A6990")
                cell.lbl_Bowler_O.textColor = UIColor(named: "1D1E20")
                cell.lbl_Bowler_M.textColor = UIColor(named: "1D1E20")
                cell.lbl_Bowler_R.textColor = UIColor(named: "1D1E20")
                cell.lbl_Bowler_W.textColor = UIColor(named: "1D1E20")
                cell.lbl_Bowler_ER.textColor = UIColor(named: "1D1E20")
                cell.viewBowler.backgroundColor = UIColor(named: "white_FFFFFF")
                cell.lblBottomLine.isHidden = false
            }
            
            
        }else if(tblFallofWicket == tableView) {
            cell.viewBatterDetail.isHidden = true
            cell.viewBowler.isHidden = true
            cell.viewFallofWickets.isHidden = false
            cell.viewDetail.isHidden = true
            
            if(indexPath.row == 0) {
                cell.lbl_FallOfWicket_Player.text = "Fall Of Wickets"
                cell.lbl_FallOfWicket_Score.text = "Score"
                cell.lbl_FallOfWicket_Over.text = "Over"
                
                cell.lbl_FallOfWicket_Player.textColor = UIColor(named: "757575")
                cell.lbl_FallOfWicket_Score.textColor = UIColor(named: "757575")
                cell.lbl_FallOfWicket_Over.textColor = UIColor(named: "757575")
                cell.viewFallofWickets.backgroundColor = UIColor(named: "D4F1EC")
                cell.lblBottomLine.isHidden = true
            }else{
                let data = scorecardMatchDetail?.wicketsData?[indexPath.row-1]
                
                cell.lbl_FallOfWicket_Player.text = "\(data?.batName?.value ?? "")"
                let score = "\(Int(Double(data?.wktRuns?.value ?? "0") ?? 0))"
                let wicket = "\(Int(Double(data?.wktNbr?.value ?? "0") ?? 0))"
                cell.lbl_FallOfWicket_Score.text = "\(score)-\(wicket)"
                cell.lbl_FallOfWicket_Over.text = "\(data?.wktOver?.value ?? "0")"
                
                cell.lbl_FallOfWicket_Player.textColor = UIColor(named: "1A6990")
                cell.lbl_FallOfWicket_Score.setRobotoFont(style: ._500, size: 13)
                cell.lbl_FallOfWicket_Score.textColor = UIColor(named: "1D1E20")
                cell.lbl_FallOfWicket_Over.textColor = UIColor(named: "1D1E20")
                cell.viewFallofWickets.backgroundColor = UIColor(named: "white_FFFFFF")
                cell.lblBottomLine.isHidden = false
            }
        }else{
            cell.viewBatterDetail.isHidden = true
            cell.viewBowler.isHidden = true
            cell.viewFallofWickets.isHidden = false
            cell.viewDetail.isHidden = true
            
            if(indexPath.row == 0) {
                cell.lbl_FallOfWicket_Player.text = "Powerplay"
                cell.lbl_FallOfWicket_Score.text = "Over"
                cell.lbl_FallOfWicket_Over.text = "Run"
                
                cell.lbl_FallOfWicket_Player.textColor = UIColor(named: "757575")
                cell.lbl_FallOfWicket_Score.textColor = UIColor(named: "757575")
                cell.lbl_FallOfWicket_Over.textColor = UIColor(named: "757575")
                cell.viewFallofWickets.backgroundColor = UIColor(named: "D4F1EC")
                cell.lblBottomLine.isHidden = true
            }else{
                let data = scorecardMatchDetail?.ppData?.pp1
                
                cell.lbl_FallOfWicket_Player.text = "\(data?.ppType?.value ?? "")"
                let score = "\(data?.ppOversFrom?.value ?? "0")"
                let wicket = "\(Int(Double(data?.ppOversTo?.value ?? "0") ?? 0))"
                cell.lbl_FallOfWicket_Score.text = "\(score)-\(wicket)"
                cell.lbl_FallOfWicket_Over.setRobotoFont(style: ._500, size: 13)
                cell.lbl_FallOfWicket_Over.text = "\(Int(Double(data?.runsScored?.value ?? "0") ?? 0))"
                
                
                cell.lbl_FallOfWicket_Player.textColor = UIColor(named: "1D1E20")
                cell.lbl_FallOfWicket_Score.textColor = UIColor(named: "1D1E20")
                cell.lbl_FallOfWicket_Over.textColor = UIColor(named: "1D1E20")
                cell.viewFallofWickets.backgroundColor = UIColor(named: "white_FFFFFF")
                cell.lblBottomLine.isHidden = false
            }
        }
                
        
        
        
        return cell
    }
    
}
