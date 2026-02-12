//
//  SeriesPointCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 19/01/25.
//

import UIKit

class SeriesPointCell_TVC: UITableViewCell {

    @IBOutlet weak var viewTitle: UIView!
    @IBOutlet weak var viewDetail: UIView!
    
    
    @IBOutlet weak var lblTeam: UILabel!
    @IBOutlet weak var lblMatchesPlayed: UILabel!
    @IBOutlet weak var lblMatchesWon: UILabel!
    @IBOutlet weak var lblMatchesLost: UILabel!
    @IBOutlet weak var lblNoRes: UILabel!
    @IBOutlet weak var lblPoints: UILabel!
    @IBOutlet weak var lblNRR: UILabel!

    
    @IBOutlet weak var imgTeam: UIImageView!
    @IBOutlet weak var lblTeam_Value: UILabel!
    @IBOutlet weak var lblMatchesPlayed_Value: UILabel!
    @IBOutlet weak var lblMatchesWon_Value: UILabel!
    @IBOutlet weak var lblMatchesLost_Value: UILabel!
    @IBOutlet weak var lblNoRes_Value: UILabel!
    @IBOutlet weak var lblPoints_Value: UILabel!
    @IBOutlet weak var lblNRR_Value: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func updateFont() {
        lblTeam.setRobotoFont(style: ._400, size: 13)
        lblMatchesPlayed.setRobotoFont(style: ._400, size: 13)
        lblMatchesWon.setRobotoFont(style: ._400, size: 13)
        lblMatchesLost.setRobotoFont(style: ._400, size: 13)
        lblNoRes.setRobotoFont(style: ._400, size: 13)
        lblPoints.setRobotoFont(style: ._400, size: 13)
        lblNRR.setRobotoFont(style: ._400, size: 13)
        
        lblTeam_Value.setRobotoFont(style: ._400, size: 13)
        lblMatchesPlayed_Value.setRobotoFont(style: ._400, size: 13)
        lblMatchesWon_Value.setRobotoFont(style: ._400, size: 13)
        lblMatchesLost_Value.setRobotoFont(style: ._400, size: 13)
        lblNoRes_Value.setRobotoFont(style: ._400, size: 13)
        lblPoints_Value.setRobotoFont(style: ._400, size: 13)
        lblNRR_Value.setRobotoFont(style: ._400, size: 13)
    }
    
}
