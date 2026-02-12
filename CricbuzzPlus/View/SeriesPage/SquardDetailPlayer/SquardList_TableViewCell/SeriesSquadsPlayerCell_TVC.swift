//
//  SeriesSquadsPlayerCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 31/08/24.
//

import UIKit

class SeriesSquadsPlayerCell_TVC: UITableViewCell {

    @IBOutlet weak var viewHeader: UIView!
    @IBOutlet weak var lbl_Header: UILabel!
    
    
    @IBOutlet weak var detailStack: UIView!
    @IBOutlet weak var viewProfile: UIView!
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var lblProfile: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
