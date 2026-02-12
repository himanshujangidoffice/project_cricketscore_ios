//
//  Live_OverDetailCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 03/08/24.
//

import UIKit

class Live_OverDetailCell_TVC: UITableViewCell {

    @IBOutlet weak var lbl_OverName: UILabel!
    @IBOutlet weak var lbl_Run: UILabel!
    @IBOutlet weak var lbl_TeamName: UILabel!
    @IBOutlet weak var lbl_BatStrikerNames: UILabel!
    @IBOutlet weak var lbl_BatNonStrikerNames: UILabel!
    @IBOutlet weak var lbl_BowlNames: UILabel!
    
    @IBOutlet weak var lbl_BatStriker_Rate: UILabel!
    @IBOutlet weak var lbl_BatNonStriker_Rate: UILabel!
    @IBOutlet weak var lbl_BowlOver: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
