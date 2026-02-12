//
//  CustomSplash_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit

class CustomSplash_VC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        self.navigationController?.navigationBar.isHidden = true
        DispatchQueue.main.asyncAfter(deadline: .now()+2, execute: {
//            let vc = self.storyboard?.instantiateViewController(withIdentifier: "MainTabBar_VC") as! MainTabBar_VC
//            self.navigationController?.pushViewController(vc, animated: true)
            
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "MainTabBar_VC") as! MainTabBar_VC
            self.navigationController?.setViewControllers([vc], animated: true)
        })
    }

}
