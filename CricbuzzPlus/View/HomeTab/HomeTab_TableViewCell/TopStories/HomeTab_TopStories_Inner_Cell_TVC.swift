//
//  HomeTab_TopStories_Inner_Cell_TVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 17/07/24.
//

import UIKit

class HomeTab_TopStories_Inner_Cell_TVC: UITableViewCell {

    
    @IBOutlet weak var viewImage: UIView!
    @IBOutlet weak var img_TopStory: UIImageView!
    @IBOutlet weak var lbl_Detail: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func uiUpdate() {
        viewImage.clipsToBounds = true
        viewImage.updateCornerRadius(cornerRadius: 5)
    }
    
}
