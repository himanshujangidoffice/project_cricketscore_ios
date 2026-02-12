//
//  SessionSummaryCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 27/02/25.
//

import UIKit

class SessionSummaryCell_TVC: UITableViewCell {

    @IBOutlet weak var lblSession: UILabel!
    @IBOutlet weak var lblMin: UILabel!
    @IBOutlet weak var lblMax: UILabel!
    @IBOutlet weak var lblPass: UILabel!
    @IBOutlet weak var lblOdds: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
    func updateFont() {
        lblSession.setRobotoFont(style: ._500, size: 12)
        lblMin.setRobotoFont(style: ._500, size: 12)
        lblMax.setRobotoFont(style: ._500, size: 12)
        lblPass.setRobotoFont(style: ._500, size: 12)
        lblOdds.setRobotoFont(style: ._500, size: 12)
    }
    
}
