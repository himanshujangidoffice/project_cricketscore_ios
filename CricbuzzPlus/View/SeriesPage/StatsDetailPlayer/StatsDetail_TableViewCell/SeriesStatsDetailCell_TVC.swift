//
//  SeriesStatsDetailCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import UIKit

class SeriesStatsDetailCell_TVC: UITableViewCell {

    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var lbl_Type: UILabel!
    @IBOutlet weak var lbl_Test: UILabel!
    @IBOutlet weak var lbl_Odi: UILabel!
    @IBOutlet weak var lbl_T20: UILabel!
    @IBOutlet weak var lbl_IPL: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
}
