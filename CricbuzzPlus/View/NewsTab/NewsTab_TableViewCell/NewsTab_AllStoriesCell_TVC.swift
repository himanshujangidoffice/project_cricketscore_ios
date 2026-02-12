//
//  NewsTab_AllStoriesCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 18/07/24.
//

import UIKit

class NewsTab_AllStoriesCell_TVC: UITableViewCell {

    @IBOutlet weak var imgMatch: UIImageView!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_Detail: UILabel!
    @IBOutlet weak var lbl_Date: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func uiUpdate() {
        imgMatch.layer.cornerRadius = 10
        lbl_Title.setRobotoFont(style: ._400, size: 16)
        lbl_Date.setRobotoFont(style: ._400, size: 12)
        lbl_Detail.setRobotoFont(style: ._400, size: 13)
    }
    
}
