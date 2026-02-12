//
//  BatterCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 28/07/24.
//

import UIKit

class BatterCell_TVC: UITableViewCell {

    @IBOutlet weak var lblBottomLine: UILabel!
    
    @IBOutlet weak var viewBatterDetail: UIView!
    @IBOutlet weak var viewBowler: UIView!
    @IBOutlet weak var viewFallofWickets: UIView!
    @IBOutlet weak var viewDetail: UIView!
    
    @IBOutlet weak var lbl_PlayerName: UILabel!
    @IBOutlet weak var lbl_Run: UILabel!
    @IBOutlet weak var lbl_B: UILabel!
    @IBOutlet weak var lbl_4Run: UILabel!
    @IBOutlet weak var lbl_6Run: UILabel!
    @IBOutlet weak var lbl_SR: UILabel!
    @IBOutlet weak var lbl_Detail: UILabel!
    
    @IBOutlet weak var lbl_BowlerName: UILabel!
    @IBOutlet weak var lbl_Bowler_O: UILabel!
    @IBOutlet weak var lbl_Bowler_M: UILabel!
    @IBOutlet weak var lbl_Bowler_R: UILabel!
    @IBOutlet weak var lbl_Bowler_W: UILabel!
    @IBOutlet weak var lbl_Bowler_ER: UILabel!
    
    @IBOutlet weak var lbl_FallOfWicket_Player: UILabel!
    @IBOutlet weak var lbl_FallOfWicket_Score: UILabel!
    @IBOutlet weak var lbl_FallOfWicket_Over: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    
    func updateFont() {
        lbl_PlayerName.setRobotoFont(style: ._400, size: 13)
        lbl_Run.setRobotoFont(style: ._400, size: 13)
        lbl_B.setRobotoFont(style: ._400, size: 13)
        lbl_4Run.setRobotoFont(style: ._400, size: 13)
        lbl_6Run.setRobotoFont(style: ._400, size: 13)
        lbl_SR.setRobotoFont(style: ._400, size: 13)
        
        lbl_BowlerName.setRobotoFont(style: ._400, size: 13)
        lbl_Bowler_O.setRobotoFont(style: ._400, size: 13)
        lbl_Bowler_M.setRobotoFont(style: ._400, size: 13)
        lbl_Bowler_R.setRobotoFont(style: ._400, size: 13)
        lbl_Bowler_W.setRobotoFont(style: ._400, size: 13)
        lbl_Bowler_ER.setRobotoFont(style: ._400, size: 13)
        
        lbl_FallOfWicket_Player.setRobotoFont(style: ._400, size: 13)
        lbl_FallOfWicket_Score.setRobotoFont(style: ._400, size: 13)
        lbl_FallOfWicket_Over.setRobotoFont(style: ._400, size: 13)
        
        lbl_Detail.setRobotoFont(style: ._400, size: 12)
    }
}
