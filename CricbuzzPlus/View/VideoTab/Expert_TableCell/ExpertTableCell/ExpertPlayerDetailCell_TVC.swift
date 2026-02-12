//
//  ExpertPlayerDetailCell_TVC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 28/06/24.
//

import UIKit

class ExpertPlayerDetailCell_TVC: UITableViewCell {

    @IBOutlet weak var viewMainCard: UIView!
    
    @IBOutlet weak var lbl_Venue: UILabel!
    
    @IBOutlet weak var View_OneTeam: UIView!
    @IBOutlet weak var img_OneTeam: UIImageView!
    @IBOutlet weak var lbl_OneTeamName: UILabel!
    @IBOutlet weak var viewBottomColor: UIView!
    
    @IBOutlet weak var View_TwoTeam: UIView!
    @IBOutlet weak var img_TwoTeam: UIImageView!
    @IBOutlet weak var lbl_TwoTeamName: UILabel!
    
    @IBOutlet weak var lbl_MatchTypwDate: UILabel!
    
    @IBOutlet weak var lbl_TeamName: UILabel!
    @IBOutlet weak var lbl_Result: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func updateCell() {
        viewMainCard.layer.cornerRadius = 5
        viewMainCard.layer.shadowColor = UIColor.darkGray.cgColor
        viewMainCard.layer.shadowOffset = .zero
        viewMainCard.layer.shadowOpacity = 0.5
        viewMainCard.layer.shadowRadius = 2
        
        View_OneTeam.layer.cornerRadius = 20
        View_OneTeam.clipsToBounds = true
        
        View_TwoTeam.layer.cornerRadius = 20
        View_TwoTeam.clipsToBounds = true
    }
    
   
    
}
