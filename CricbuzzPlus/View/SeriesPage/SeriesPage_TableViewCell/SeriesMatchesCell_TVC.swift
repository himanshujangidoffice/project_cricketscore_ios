//
//  SeriesMatchesCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 31/08/24.
//

import UIKit

class SeriesMatchesCell_TVC: UITableViewCell {

    @IBOutlet weak var viewDateSection: UIView!
    @IBOutlet weak var lbl_Date: UILabel!
    
    @IBOutlet weak var lbl_MatchLocation: UILabel!
    
    @IBOutlet weak var imgTeamA: UIImageView!
    @IBOutlet weak var lbl_TeamA: UILabel!
    @IBOutlet weak var lbl_TeamAScore: UILabel!
    
    @IBOutlet weak var imgTeamB: UIImageView!
    @IBOutlet weak var lbl_TeamB: UILabel!
    @IBOutlet weak var lbl_TeamBScore: UILabel!
    @IBOutlet weak var lbl_MatchStatus: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func updateCellFont() {
        lbl_Date.setRobotoFont(style: ._400, size: 14)
        lbl_MatchLocation.setRobotoFont(style: ._400, size: 12)
        
        lbl_TeamA.setRobotoFont(style: ._400, size: 14)
        lbl_TeamAScore.setRobotoFont(style: ._700, size: 13)
        
        lbl_TeamB.setRobotoFont(style: ._400, size: 14)
        lbl_TeamBScore.setRobotoFont(style: ._700, size: 13)
        
        lbl_MatchStatus.setRobotoFont(style: ._400, size: 14)
    }
    
}
