//
//  MatchDetailOddsBallCell_TVC.swift
//  iOSFrameworks
//
//  Created by Admin on 06/08/24.
//

import UIKit

class MatchDetailOddsBallCell_TVC: UITableViewCell {

    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var viewMaxRate: UIView!
    @IBOutlet weak var viewMinRate: UIView!
    @IBOutlet weak var ballStatus: UIView!
    
    @IBOutlet weak var lbl_TimeDet: UILabel!
    @IBOutlet weak var lbl_Time: UILabel!
    
    @IBOutlet weak var lbl_FavDet: UILabel!
    @IBOutlet weak var lbl_FavTeam: UILabel!
    
    @IBOutlet weak var lbl_maxRate: UILabel!
    @IBOutlet weak var lbl_MinRate: UILabel!
    
    @IBOutlet weak var lbl_SessionDic: UILabel!
    @IBOutlet weak var lbl_Session_1: UILabel!
    @IBOutlet weak var lbl_Session_2: UILabel!
    
    @IBOutlet weak var lbl_RunDic: UILabel!
    @IBOutlet weak var lbl_Run: UILabel!
    
    @IBOutlet weak var lbl_Over: UILabel!
    @IBOutlet weak var lbl_BallStatus: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func updateCell() {
        viewMainCard.layer.cornerRadius = 8
        viewMainCard.layer.shadowOffset = .zero
        viewMainCard.layer.shadowOpacity = 0.5
        viewMainCard.layer.shadowRadius = 2
        viewMainCard.layer.shadowColor = UIColor.gray.cgColor
        
        viewMaxRate.layer.cornerRadius = 4
        viewMinRate.layer.cornerRadius = 4
        
        ballStatus.layer.cornerRadius = 11
        
        
        
        
        lbl_TimeDet.setRobotoFont(style: ._400, size: 7)
        lbl_Time.setRobotoFont(style: ._400, size: 10)
        
        lbl_FavDet.setRobotoFont(style: ._500, size: 12)
        lbl_FavTeam.setRobotoFont(style: ._500, size: 13)
        
        lbl_maxRate.setRobotoFont(style: ._500, size: 13)
        lbl_MinRate.setRobotoFont(style: ._500, size: 13)
        
        lbl_SessionDic.setRobotoFont(style: ._500, size: 12)
        lbl_Session_1.setRobotoFont(style: ._400, size: 12)
        lbl_Session_2.setRobotoFont(style: ._400, size: 12)
        
        lbl_RunDic.setRobotoFont(style: ._400, size: 12)
        lbl_Run.setRobotoFont(style: ._500, size: 14)
        lbl_Over.setRobotoFont(style: ._400, size: 12)
    }
    
}


