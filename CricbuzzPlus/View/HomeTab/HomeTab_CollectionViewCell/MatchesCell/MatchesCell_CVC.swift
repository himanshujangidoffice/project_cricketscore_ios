//
//  MatchesCell_CVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 17/07/24.
//

import UIKit

class MatchesCell_CVC: UICollectionViewCell {

    
    @IBOutlet weak var viewMainCard: UIView!
//    @IBOutlet weak var lblSchedule: UILabel!
    @IBOutlet weak var btnSchedule: UIButton!
    
    @IBOutlet weak var lbl_MatchDate: UILabel!

    @IBOutlet weak var img_Team_A: UIImageView!
    @IBOutlet weak var lbl_Team_A: UILabel!
    @IBOutlet weak var lbl_Team_A_Run: UILabel!

    @IBOutlet weak var img_Team_B: UIImageView!
    @IBOutlet weak var lbl_Team_B: UILabel!
    @IBOutlet weak var lbl_Team_B_Run: UILabel!
    
    @IBOutlet weak var lbl_Status: UILabel!
    @IBOutlet weak var lbl_currentMatch: UILabel!
    @IBOutlet weak var lbl_MinRate: UILabel!
    @IBOutlet weak var lbl_MaxRate: UILabel!
    
    @IBOutlet weak var viewCurrentMatch: UIView!
    @IBOutlet weak var viewMinRate: UIView!
    @IBOutlet weak var viewMaxRate: UIView!
    
    @IBOutlet weak var btnNotification: UIButton!
    
    
    var matchElementData: MatchElement?
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    func uiUpdate() {
        viewMainCard.updateCornerRadius(cornerRadius: 5)
        viewCurrentMatch.layer.cornerRadius = 4
        viewCurrentMatch.layer.borderColor = UIColor(named: "1D1E20")?.cgColor
        viewCurrentMatch.layer.borderWidth = 1
        viewMinRate.layer.cornerRadius = 4
        viewMaxRate.layer.cornerRadius = 4
    }

    func dataUpdate() {
        lbl_MatchDate.text = self.matchElementData?.match?.matchInfo?.startDate?.value ?? "-"
        
        lbl_Team_A.attributedText = attributedString_TeamRun(team: "MINY", run: "")
        lbl_Team_B.attributedText = attributedString_TeamRun(team: "WFA", run: "")
        
        lbl_Team_A_Run.attributedText = attributedString_TeamRun(team: "88-10 ", run: "(13.3)")
        lbl_Team_B_Run.attributedText = attributedString_TeamRun(team: "88-10 ", run: "(13.3)")
    }


}
