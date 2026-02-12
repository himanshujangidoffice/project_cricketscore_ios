//
//  InfoHeadToHeadCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 27/07/24.
//

import UIKit

class InfoHeadToHeadCell_TVC: UITableViewCell {
    
    @IBOutlet weak var viewMainCard: UIView!
    
    @IBOutlet weak var viewTeamA: UIView!
    @IBOutlet weak var viewTeamB: UIView!
    @IBOutlet weak var lbl_matchDate: UILabel!
    @IBOutlet weak var imgTeamA: UIImageView!
    @IBOutlet weak var lblTeamA: UILabel!
    
    @IBOutlet weak var imgTeamB: UIImageView!
    @IBOutlet weak var lblTeamB: UILabel!
    @IBOutlet weak var lblStatus: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func updateFont() {
        lbl_matchDate.setRobotoFont(style: ._400, size: 13)
        lblStatus.setRobotoFont(style: ._500, size: 13)
        DispatchQueue.main.asyncAfter(deadline: .now()+1, execute: { [self] in
            viewTeamA.clipsToBounds = true
            viewTeamA.layer.cornerRadius = viewTeamA.layer.frame.height/2
            viewTeamB.clipsToBounds = true
            viewTeamB.layer.cornerRadius = viewTeamB.layer.frame.height/2
        })
    }
    
}
