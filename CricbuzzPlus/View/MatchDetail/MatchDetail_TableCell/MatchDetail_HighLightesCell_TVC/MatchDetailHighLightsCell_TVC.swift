//
//  MatchDetailHighLightsCell_TVC.swift
//  iOSFrameworks
//
//  Created by Admin on 06/08/24.
//

import UIKit

class MatchDetailHighLightsCell_TVC: UITableViewCell {

    @IBOutlet weak var lbl_Over: UILabel!
    @IBOutlet weak var viewBall: UIView!
    @IBOutlet weak var lbl_BallStatus: UILabel!
    @IBOutlet weak var lbl_Description: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
