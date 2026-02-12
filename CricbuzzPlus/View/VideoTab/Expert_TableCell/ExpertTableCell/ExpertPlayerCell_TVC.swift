//
//  ExpertPlayerCell_TVC.swift
//  ExpertTab
//
//  Created by Admin on 25/06/24.
//

import UIKit

class ExpertPlayerCell_TVC: UITableViewCell {
    
    
    @IBOutlet weak var viewProfile: UIView!
    @IBOutlet weak var lbl_PalyerName: UILabel!
    @IBOutlet weak var lbl_Points: UILabel!
    @IBOutlet weak var lbl_Accuracy: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func updateCell() {
        viewProfile.layer.cornerRadius = viewProfile.frame.height/2
        
        lbl_PalyerName.setRobotoFont(style: ._400, size: 17)
        lbl_Points.setRobotoFont(style: ._400, size: 17)
        lbl_Accuracy.setRobotoFont(style: ._400, size: 17)
    }
    
}
