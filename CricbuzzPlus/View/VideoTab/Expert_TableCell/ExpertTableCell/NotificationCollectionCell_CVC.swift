//
//  NotificationCollectionCell_CVC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 03/07/24.
//

import UIKit

class NotificationCollectionCell_CVC: UICollectionViewCell {
    
    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var imgIcon: UIImageView!
    @IBOutlet weak var lbl_Title: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    func updateCell(isSelected:Bool) {
        viewMainCard.layer.cornerRadius = 10
        viewMainCard.layer.borderWidth = 1
        if(isSelected) {
            lbl_Title.textColor = UIColor(named: "primaryColor_4EAB86")
            imgIcon.tintColor = UIColor(named: "primaryColor_4EAB86")
            viewMainCard.layer.borderColor = UIColor(named: "primaryColor_4EAB86")?.cgColor
        }else{
            lbl_Title.textColor = UIColor.systemGray
            imgIcon.tintColor = UIColor.systemGray
            viewMainCard.layer.borderColor = UIColor.systemGray.cgColor
        }
        
    }

}
