//
//  PhotoGalleriesCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 22/12/24.
//

import UIKit

class PhotoGalleriesCell_TVC: UITableViewCell {
    @IBOutlet weak var imgPhoto: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
