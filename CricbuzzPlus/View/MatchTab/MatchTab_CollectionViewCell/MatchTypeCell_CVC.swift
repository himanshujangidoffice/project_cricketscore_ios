//
//  MatchTypeCell_CVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 19/07/24.
//

import UIKit

class MatchTypeCell_CVC: UICollectionViewCell {

    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var lbl_Title: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    
    func uiUpdate() {
        viewMainCard.layer.cornerRadius = 15
    }

}
