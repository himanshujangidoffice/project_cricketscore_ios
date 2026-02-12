//
//  PlayerDetailCareerCell_CVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 10/08/24.
//

import UIKit

class PlayerDetailCareerCell_CVC: UITableViewCell {

    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_DebutValue: UILabel!
    @IBOutlet weak var lbl_LastPlayedValue: UILabel!
    @IBOutlet weak var lbl_Debut: UILabel!
    @IBOutlet weak var lbl_LastPlayed: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func updateFont() {
        lbl_Title.setRobotoFont(style: ._400, size: 14)
        lbl_DebutValue.setRobotoFont(style: ._400, size: 14.5)
        lbl_LastPlayedValue.setRobotoFont(style: ._400, size: 14.5)
        lbl_Debut.setRobotoFont(style: ._400, size: 14.5)
        lbl_LastPlayed.setRobotoFont(style: ._400, size: 14.5)
    }
    
}
