//
//  RecentTransactionCell_TVC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 30/06/24.
//

import UIKit

class RecentTransactionCell_TVC: UITableViewCell {

    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_Amount: UILabel!
    
    @IBOutlet weak var lbl_TransactionID: UILabel!
    @IBOutlet weak var lbl_TransactionStatus: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
