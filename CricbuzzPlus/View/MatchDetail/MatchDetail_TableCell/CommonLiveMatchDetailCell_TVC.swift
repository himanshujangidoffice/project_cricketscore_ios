//
//  CommonLiveMatchDetailCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 23/02/25.
//

import UIKit

class CommonLiveMatchDetailCell_TVC: UITableViewCell {

    @IBOutlet weak var lblPartnerShip: UILabel!
    @IBOutlet weak var lblLastWkt: UILabel!
    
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
    
    
    //MARK: Storage Detail -
    var cricbuzzMatchId: String = ""
    var matchLiveLineModel: MatchLiveLineModel?
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    
    func updateFont() {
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
    
    func matchCurrentScore() {
        
        DispatchQueue.main.async {
            let count = self.matchLiveLineModel?.data.batsman.count ?? 0
            if(count > 0) {
                if let batsmanNonStriker = self.matchLiveLineModel?.data.batsman[0] {
                    self.lblBatterOne_Name.text = batsmanNonStriker.name?.value ?? ""
                    self.lblBatterOne_R.text = "\(Int(Double(batsmanNonStriker.run?.value ?? "") ?? 0))"
                    self.lblBatterOne_B.text = "\(Int(Double(batsmanNonStriker.ball?.value ?? "") ?? 0))"
                    self.lblBatterOne_4s.text = "\(Int(Double(batsmanNonStriker.fours?.value ?? "") ?? 0))"
                    self.lblBatterOne_6s.text = "\(Int(Double(batsmanNonStriker.sixes?.value ?? "") ?? 0))"
                    self.lblBatterOne_SR.text = String(format: "%.2f", Double(batsmanNonStriker.strikeRate?.value ?? "") ?? 0)
                }
            }
           
            if(count > 1) {
                if let batsmanStriker = self.matchLiveLineModel?.data.batsman[1] {
                    self.lblBatterTwo_Name.text = batsmanStriker.name?.value ?? ""
                    self.lblBatterTwo_R.text = "\(Int(Double(batsmanStriker.run?.value ?? "") ?? 0))"
                    self.lblBatterTwo_B.text = "\(Int(Double(batsmanStriker.ball?.value ?? "") ?? 0))"
                    self.lblBatterTwo_4s.text = "\(Int(Double(batsmanStriker.fours?.value ?? "") ?? 0))"
                    self.lblBatterTwo_6s.text = "\(Int(Double(batsmanStriker.sixes?.value ?? "") ?? 0))"
                    self.lblBatterTwo_SR.text = String(format: "%.2f", Double(batsmanStriker.strikeRate?.value ?? "") ?? 0)
                }
            }
            
            if let bowlerStriker = self.matchLiveLineModel?.data.bolwer {
                self.lblBowler_Name.text = bowlerStriker.name?.value ?? ""
                self.lblBowler_O.text = String(format: "%.2f", Double(bowlerStriker.over?.value ?? "") ?? 0)
                self.lblBowler_M.text = "\(Int(Double(bowlerStriker.maiden?.value ?? "") ?? 0))"
                self.lblBowler_R.text = "\(Int(Double(bowlerStriker.run?.value ?? "") ?? 0))"
                self.lblBowler_W.text = "\(Int(Double(bowlerStriker.wicket?.value ?? "") ?? 0))"
                self.lblBowler_ER.text = String(format: "%.2f", Double(bowlerStriker.economy?.value ?? "") ?? 0)
            }
            
            if let partnerShip = self.matchLiveLineModel?.data.partnership {
                let run = Int(Double(partnerShip.run?.value ?? "0") ?? 0)
                let ball = Int(Double(partnerShip.ball?.value ?? "0") ?? 0)
                self.lblPartnerShip.attributedText = createAttributedString2_Live(scoreWickets: "P'Ship", overs: "\(run)(\(ball))")
            }
        
            self.lblLastWkt.attributedText = createAttributedString3_Live(scoreWickets: "Last Wkt", overs: "-")
            if let lastWicket = self.matchLiveLineModel?.data.lastwicket {
                let lastWicketValue = lastWicket.player?.value ?? ""
                
                let scoreValue = "\(Int(Double(lastWicket.run?.value ?? "0") ?? 0)) (\(Int(Double(lastWicket.ball?.value ?? "0") ?? 0)))"
                self.lblLastWkt.attributedText = createAttributedString3_Live(scoreWickets: "Last Wkt", overs: "\(lastWicketValue) \(scoreValue)")
            }
        }
    }
    
}
