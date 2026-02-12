//
//  SeriesDetailCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 29/08/24.
//

import UIKit

class SeriesDetailCell_TVC: UITableViewCell {

    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var lbl_MatchDetail: UILabel!
    @IBOutlet weak var lbl_Date: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
