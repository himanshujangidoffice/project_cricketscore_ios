//
//  SeriesVenuesCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 29/08/24.
//

import UIKit

class SeriesVenuesCell_TVC: UITableViewCell {

    @IBOutlet weak var imgVenue: UIImageView!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_City: UILabel!
    @IBOutlet weak var viewImage: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func updateFont() {
        viewImage.clipsToBounds = true
        lbl_Title.setRobotoFont(style: ._400, size: 15)
        lbl_City.setRobotoFont(style: ._400, size: 15)
    }
    
}
