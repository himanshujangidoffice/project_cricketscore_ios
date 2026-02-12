//
//  SeriesStateCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 31/08/24.
//

import UIKit

class SeriesStateCell_TVC: UITableViewCell {

    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var heightMainCard: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
