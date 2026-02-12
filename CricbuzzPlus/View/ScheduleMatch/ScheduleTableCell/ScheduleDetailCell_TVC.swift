//
//  ScheduleDetailCell_TVC.swift
//  Demo
//
//  Created by Admin on 03/09/24.
//

import UIKit

class ScheduleDetailCell_TVC: UITableViewCell {

    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var imgTeamA: UIImageView!
    @IBOutlet weak var lblTeamA: UILabel!
    
    @IBOutlet weak var imgTeamB: UIImageView!
    @IBOutlet weak var lblTeamB: UILabel!
    
    @IBOutlet weak var lblTime: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
   
}
