//
//  SquadTableCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 28/07/24.
//

import UIKit

class SquadTableCell_TVC: UITableViewCell {

    
    @IBOutlet weak var viewProfile2: UIView!
    @IBOutlet weak var viewProfile: UIView!
    @IBOutlet weak var imgProfile2: UIImageView!
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var lbl_PlayerName: UILabel!
    @IBOutlet weak var lbl_PlayerDetail: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func updateFont() {
        lbl_PlayerName.setRobotoFont(style: ._400, size: 14)
        lbl_PlayerDetail.setRobotoFont(style: ._400, size: 11)
    }
    
}
