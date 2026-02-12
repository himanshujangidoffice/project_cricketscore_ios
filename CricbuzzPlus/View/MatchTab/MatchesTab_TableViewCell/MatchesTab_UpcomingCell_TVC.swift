//
//  MatchesTab_UpcomingCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 17/07/24.
//

import UIKit

class MatchesTab_UpcomingCell_TVC: UITableViewCell {
    
    @IBOutlet weak var viewMainCard: UIView!
    
    @IBOutlet weak var lbl_MatchDate: UILabel!
    
    @IBOutlet weak var lbl_MatchStatus: UILabel!
    @IBOutlet weak var lbl_MatchTime: UILabel!
    
    @IBOutlet weak var img_Team_A: UIImageView!
    @IBOutlet weak var lbl_Team_A: UILabel!
    
    @IBOutlet weak var img_Team_B: UIImageView!
    @IBOutlet weak var lbl_Team_B: UILabel!
    
    
    @IBOutlet weak var btnThumbPin: UIButton!
    @IBOutlet weak var btnNotification: UIButton!
    
    @IBOutlet weak var lbl_venue: UILabel!
    var data: DataMatchTabUpcoming?
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func uiUpdate() {
        viewMainCard.updateCornerRadius(cornerRadius: 5)
        
        img_Team_A.layer.cornerRadius = img_Team_A.frame.height/2
        img_Team_B.layer.cornerRadius = img_Team_B.frame.height/2
    }
    
    func dataUpdate() {
        
        lbl_MatchDate.setRobotoFont(style: ._400, size: 13)
        lbl_Team_A.setRobotoFont(style: ._400, size: 15)
        lbl_Team_B.setRobotoFont(style: ._400, size: 15)
        
        lbl_MatchStatus.setRobotoFont(style: ._500, size: 10)
        lbl_MatchTime.setRobotoFont(style: ._500, size: 12)
        lbl_venue.setRobotoFont(style: ._400, size: 13)
        
        
        lbl_MatchDate.text = "\(data?.matchs?.value ?? ""), \(data?.series?.value ?? "")"
        lbl_MatchStatus.text = "\(data?.matchStatus?.value ?? "")"
        lbl_MatchTime.text = "\(data?.matchTime?.value ?? "")"
        //lbl_Team_A.attributedText = attributedString_TeamRun(team: "\(data?.teamAShort?.value ?? "") ", run: "")
        lbl_Team_A.text = "\(data?.teamAShort?.value ?? "") "
        if let url = URL(string: "\(data?.teamAImg?.value ?? "")") {
            img_Team_A.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        //lbl_Team_B.attributedText = attributedString_TeamRun(team: "\(data?.teamBShort?.value ?? "") ", run: "")
        lbl_Team_B.text = "\(data?.teamBShort?.value ?? "") "
        if let url = URL(string: "\(data?.teamBImg?.value ?? "")") {
            img_Team_B.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        
        lbl_venue.text = "\(data?.venue?.value ?? "")"
    }
    
}
