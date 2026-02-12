//
//  MatchesTab_LiveCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 17/07/24.
//

import UIKit

class MatchesTab_LiveCell_TVC: UITableViewCell {
    
    @IBOutlet weak var viewMainCard: UIView!
    
    @IBOutlet weak var lbl_MatchDate: UILabel!
    
    @IBOutlet weak var img_Team_A: UIImageView!
    @IBOutlet weak var lbl_Team_A: UILabel!
    @IBOutlet weak var lbl_Team_A_Run: UILabel!
    
    @IBOutlet weak var img_Team_B: UIImageView!
    @IBOutlet weak var lbl_Team_B: UILabel!
    @IBOutlet weak var lbl_Team_B_Run: UILabel!
    
    @IBOutlet weak var lbl_Status: UILabel!
    @IBOutlet weak var lbl_favteam: UILabel!
    @IBOutlet weak var lbl_minRate: UILabel!
    @IBOutlet weak var lbl_MaxRate: UILabel!
    
    @IBOutlet weak var viewFavteam: UIView!
    @IBOutlet weak var viewMinRate: UIView!
    @IBOutlet weak var viewMaxRate: UIView!
    
    @IBOutlet weak var btnNotification: UIButton!
    @IBOutlet weak var btnSchedule: UIButton!
    
    var data: DataMatchTabLive?
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func uiUpdate() {
        viewMainCard.updateCornerRadius(cornerRadius: 5)
        
        viewFavteam.layer.cornerRadius = 4
        viewFavteam.layer.borderColor = UIColor(named: "1D1E20")?.cgColor
        viewFavteam.layer.borderWidth = 1
        viewMinRate.layer.cornerRadius = 4
        viewMaxRate.layer.cornerRadius = 4
        
        //img_Team_A.layer.cornerRadius = img_Team_A.frame.height/2
        //img_Team_B.layer.cornerRadius = img_Team_B.frame.height/2
        
        lbl_MatchDate.setRobotoFont(style: ._400, size: 13)
        lbl_Team_A.setRobotoFont(style: ._400, size: 15)
        lbl_Team_B.setRobotoFont(style: ._400, size: 15)
        lbl_minRate.setRobotoFont(style: ._400, size: 12)
        lbl_MaxRate.setRobotoFont(style: ._400, size: 12)
        lbl_Status.setRobotoFont(style: ._400, size: 14)
        btnSchedule.setRobotoFont(style: ._400, size: 13)
    }
    
    func dataUpdate() {
                
        lbl_MatchDate.text = "\(data?.matchs?.value ?? ""), \(data?.series?.value ?? "")"

        if let url = URL(string: "\(data?.teamAImg?.value ?? "")") {
            img_Team_A.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        lbl_Team_A.text = "\(data?.teamAShort?.value ?? "")"
             
        

        if((data?.teamAScoresOver?.count ?? 0) > 0) {
            var teamAScrore = ""
            var teamAOver = ""
            for item in data?.teamAScoresOver ?? [] {
                teamAScrore.append("\(item.score?.value ?? "") & ")
                teamAOver.append("\(item.over?.value ?? "") & ")
            }
            if teamAScrore.count >= 3 { teamAScrore = String(teamAScrore.dropLast(3)) }
            if teamAOver.count >= 3 { teamAOver = String(teamAOver.dropLast(3)) }
            lbl_Team_A_Run.attributedText = attributedString_TeamRun(team: "\(teamAScrore)", run: " \(teamAOver)")
        }else{
            lbl_Team_A_Run.attributedText = attributedString_TeamRun(team: "Yet to Bat", run: "")
        }
        
        
        
        if let url = URL(string: "\(data?.teamBImg?.value ?? "")") {
            img_Team_B.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        lbl_Team_B.text = "\(data?.teamBShort?.value ?? "")"
        
        
        if((data?.teamBScoresOver?.count ?? 0) > 0) {
            var teamBScrore = ""
            var teamBOver = ""
            for item in data?.teamBScoresOver ?? [] {
                teamBScrore.append("\(item.score?.value ?? "") & ")
                teamBOver.append("\(item.over?.value ?? "") & ")
            }
            if teamBScrore.count >= 3 { teamBScrore = String(teamBScrore.dropLast(3)) }
            if teamBOver.count >= 3 { teamBOver = String(teamBOver.dropLast(3)) }
            lbl_Team_B_Run.attributedText = attributedString_TeamRun(team: "\(teamBScrore)", run: " \(teamBOver)")
        }else{
            lbl_Team_B_Run.attributedText = attributedString_TeamRun(team: "Yet to Bat", run: "")
        }
        
        
        
        //lbl_Status.text = data?.toss?.value ?? ""
        lbl_Status.text = ""
        lbl_favteam.text = data?.favTeam?.value ?? ""
        
        let minRate = "\(data?.minRate?.value ?? "")".components(separatedBy: ".")
        if(minRate.count > 1) {
            lbl_minRate.text = minRate[1]
        }
        
        let maxRate = "\(data?.maxRate?.value ?? "")".components(separatedBy: ".")
        if(maxRate.count > 1) {
            lbl_MaxRate.text = maxRate[1]
        }
        
        
        
        
        
        if((data?.favTeam?.value ?? "") == "") {
            viewFavteam.isHidden = true
        }else{
            viewFavteam.isHidden = false
        }
        
        if((data?.minRate?.value ?? "") == "" || (Double(data?.minRate?.value ?? "") ?? 0) == 0) {
            viewMinRate.isHidden = true
        }else{
            viewMinRate.isHidden = false
        }
        
        if((data?.maxRate?.value ?? "") == "" || (Double(data?.maxRate?.value ?? "") ?? 0) == 0) {
            viewMaxRate.isHidden = true
        }else{
            viewMaxRate.isHidden = false
        }

    }
    
}
