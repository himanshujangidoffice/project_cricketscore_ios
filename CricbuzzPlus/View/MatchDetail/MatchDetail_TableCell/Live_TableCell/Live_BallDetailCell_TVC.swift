//
//  Live_BallDetailCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 03/08/24.
//

import UIKit

class Live_BallDetailCell_TVC: UITableViewCell {
    
    @IBOutlet weak var lbl_BallCount: UILabel!
    @IBOutlet weak var mainBallViewCard: UIView!
    @IBOutlet weak var viewBallStatus: UIView!
    @IBOutlet weak var lbl_BallDetail: UILabel!
    @IBOutlet weak var lblBallStatus: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
}
