//
//  PinScoreScreenPopUp_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 06/04/25.
//

import UIKit

class PinScoreScreenPopUp_VC: UIViewController {

    @IBOutlet weak var viewCardAllowDispaly: UIView!
    @IBOutlet weak var lblAllowDispalyOverOtherApp: UILabel!
    @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var lblPinScore: UILabel!
    @IBOutlet weak var lblCricbuzzPlusTitle: UILabel!
    @IBOutlet weak var tapGesture: UIView!
    @IBOutlet weak var viewCard: UIView!
    @IBOutlet weak var viewSubmitButton: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let swipGesture = UISwipeGestureRecognizer(target: self, action: #selector(dismissScreen))
        swipGesture.direction = .down
        tapGesture.addGestureRecognizer(swipGesture)
        
        viewSubmitButton.layer.cornerRadius = 8
        viewCard.layer.cornerRadius = 15
        viewCard.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        
        lblPinScore.setRobotoFont(style: ._500, size: 14)
        lblDescription.setRobotoFont(style: ._400, size: 12)
        lblCricbuzzPlusTitle.setRobotoFont(style: ._500, size: 16)
        lblAllowDispalyOverOtherApp.setRobotoFont(style: ._500, size: 14)
        
        viewCardAllowDispaly.layer.cornerRadius = 10
        viewCardAllowDispaly.layer.borderWidth = 1
        viewCardAllowDispaly.layer.borderColor = UIColor(named: "8E8E8E")?.cgColor
    }
    
    @IBAction func actionSubmit(_ sender: UIButton) {
    }
    
    @IBAction func actionClose(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    @objc func dismissScreen() {
        self.dismiss(animated: true)
    }

}

