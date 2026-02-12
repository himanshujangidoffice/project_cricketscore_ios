//
//  RankingPlayerCell_TVC.swift
//  Demo
//
//  Created by Admin on 03/09/24.
//

import UIKit

class RankingPlayerCell_TVC: UITableViewCell {
    @IBOutlet weak var lblRank: UILabel!
    @IBOutlet weak var lblPlayer: UILabel!
    @IBOutlet weak var lblPoints: UILabel!
    
    @IBOutlet weak var imgDownArrow: UIImageView!
    @IBOutlet weak var imgUpArrow: UIImageView!
    @IBOutlet weak var imgFlatArrow: UIView!
    
    
    @IBOutlet weak var lbl_Rank: UILabel!
    
    @IBOutlet weak var viewHeader: UIView!
    @IBOutlet weak var viewSaprator: UIView!
    @IBOutlet weak var viewProfile: UIView!
    @IBOutlet weak var imgProfile: UIImageView!
    
    @IBOutlet weak var lbl_PlayerName: UILabel!
    @IBOutlet weak var lbl_PlayerDetail: UILabel!
    @IBOutlet weak var lbl_Points: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        updateMethods()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func updateMethods() {
        lblRank.setRobotoFont(style: ._400, size: 15)
        lblPlayer.setRobotoFont(style: ._400, size: 15)
        lblPoints.setRobotoFont(style: ._400, size: 15)
        
        lbl_Rank.setRobotoFont(style: ._400, size: 15)
        
        lbl_PlayerName.setRobotoFont(style: ._400, size: 16)
        lbl_PlayerDetail.setRobotoFont(style: ._400, size: 15)
        lbl_Points.setRobotoFont(style: ._400, size: 16)
    }
    
}
