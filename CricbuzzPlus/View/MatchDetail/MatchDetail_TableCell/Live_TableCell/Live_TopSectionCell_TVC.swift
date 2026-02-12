//
//  Live_TopSectionCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 25/08/24.
//

import UIKit

class Live_TopSectionCell_TVC: UITableViewCell {

    @IBOutlet weak var lbl_PartnerShip: UILabel!
    
    @IBOutlet weak var lbl_Batter1: UILabel!
    @IBOutlet weak var lbl_Batter1_Run: UILabel!
    @IBOutlet weak var lbl_Batter1_B: UILabel!
    @IBOutlet weak var lbl_Batter1_4s: UILabel!
    @IBOutlet weak var lbl_Batter1_6s: UILabel!
    @IBOutlet weak var lbl_Batter1_SR: UILabel!
    
    @IBOutlet weak var lbl_Batter2: UILabel!
    @IBOutlet weak var lbl_Batter2_Run: UILabel!
    @IBOutlet weak var lbl_Batter2_B: UILabel!
    @IBOutlet weak var lbl_Batter2_4s: UILabel!
    @IBOutlet weak var lbl_Batter2_6s: UILabel!
    @IBOutlet weak var lbl_Batter2_SR: UILabel!
    
    @IBOutlet weak var lbl_Bowler2: UILabel!
    @IBOutlet weak var lbl_Bowler2_O: UILabel!
    @IBOutlet weak var lbl_Bowler2_M: UILabel!
    @IBOutlet weak var lbl_Bowler2_R: UILabel!
    @IBOutlet weak var lbl_Bowler2_W: UILabel!
    @IBOutlet weak var lbl_Bowler2_ER: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
