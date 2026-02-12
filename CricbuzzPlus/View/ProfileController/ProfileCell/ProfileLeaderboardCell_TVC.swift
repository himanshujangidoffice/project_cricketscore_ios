//
//  ProfileLeaderboardCell_TVC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 29/06/24.
//

import UIKit

class ProfileLeaderboardCell_TVC: UITableViewCell {

    @IBOutlet weak var viewImageIcon: UIView!
    @IBOutlet weak var img_Icon: UIView!
    @IBOutlet weak var lbl_Detail: UILabel!
    @IBOutlet weak var imgBackGround: UIImageView!
    @IBOutlet weak var mainCardView: UIView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func updateCell() {
        viewImageIcon.layer.cornerRadius = 17.5
        
        mainCardView.layer.cornerRadius = 6
        mainCardView.layer.borderWidth = 1.5
        mainCardView.layer.borderColor = UIColor.gray.cgColor
    }
    
}
