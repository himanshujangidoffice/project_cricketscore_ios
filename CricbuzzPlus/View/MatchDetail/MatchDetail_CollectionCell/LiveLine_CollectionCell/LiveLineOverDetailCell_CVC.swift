//
//  LiveLineOverDetailCell_CVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 04/08/24.
//

import UIKit

class LiveLineOverDetailCell_CVC: UICollectionViewCell {

    @IBOutlet weak var lbl_Over: UILabel!
    @IBOutlet weak var lbl_TotalRun: UILabel!
    
    @IBOutlet weak var viewBall_1: UIView!
    @IBOutlet weak var viewBall_2: UIView!
    @IBOutlet weak var viewBall_3: UIView!
    @IBOutlet weak var viewBall_4: UIView!
    @IBOutlet weak var viewBall_5: UIView!
    @IBOutlet weak var viewBall_6: UIView!
    
    @IBOutlet weak var lbl_Ball_1_Status: UILabel!
    @IBOutlet weak var lbl_Ball_2_Status: UILabel!
    @IBOutlet weak var lbl_Ball_3_Status: UILabel!
    @IBOutlet weak var lbl_Ball_4_Status: UILabel!
    @IBOutlet weak var lbl_Ball_5_Status: UILabel!
    @IBOutlet weak var lbl_Ball_6_Status: UILabel!
    
    var balls: [DynamicObject?] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    func updateCell() {
        viewBall_1.layer.cornerRadius = 12.5
        viewBall_2.layer.cornerRadius = 12.5
        viewBall_3.layer.cornerRadius = 12.5
        viewBall_4.layer.cornerRadius = 12.5
        viewBall_5.layer.cornerRadius = 12.5
        viewBall_6.layer.cornerRadius = 12.5
        
        viewBall_1.isHidden = true
        viewBall_2.isHidden = true
        viewBall_3.isHidden = true
        viewBall_4.isHidden = true
        viewBall_5.isHidden = true
        viewBall_6.isHidden = true
        
        for i in 0..<(balls.count) {
            if(i == 0) {
                viewBall_1.isHidden = false
                lbl_Ball_1_Status.text = "\(balls[i]?.value ?? "")"
            }else if(i == 1){
                viewBall_2.isHidden = false
                lbl_Ball_2_Status.text = "\(balls[i]?.value ?? "")"
            }else if(i == 2){
                viewBall_3.isHidden = false
                lbl_Ball_3_Status.text = "\(balls[i]?.value ?? "")"
            }else if(i == 3){
                viewBall_4.isHidden = false
                lbl_Ball_4_Status.text = "\(balls[i]?.value ?? "")"
            }else if(i == 4){
                viewBall_5.isHidden = false
                lbl_Ball_5_Status.text = "\(balls[i]?.value ?? "")"
            }else if(i == 5){
                viewBall_6.isHidden = false
                lbl_Ball_6_Status.text = "\(balls[i]?.value ?? "")"
            }
        }
    }
    
}
