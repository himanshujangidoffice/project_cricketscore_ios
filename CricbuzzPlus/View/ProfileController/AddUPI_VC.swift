//
//  AddUPI_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 30/06/24.
//

import UIKit

class AddUPI_VC: UIViewController {
    
    @IBOutlet weak var viewEnterUPI: UIView!
    @IBOutlet weak var txt_UPI: UITextField!
    @IBOutlet weak var viewBtnVerify: UIView!
    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var viewTopSwiper: UIView!
    
    var delegate: UpdateVerify?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewEnterUPI.layer.borderWidth = 1
        viewEnterUPI.layer.borderColor = UIColor.systemGray.cgColor
        viewEnterUPI.layer.cornerRadius = 8
        viewBtnVerify.layer.cornerRadius = 8
        
        
        viewTopSwiper.layer.cornerRadius = 12
        viewTopSwiper.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideScreen))
        viewTopSwiper.addGestureRecognizer(tapGesture)
        
        let swipGesture = UISwipeGestureRecognizer(target: self, action: #selector(hideScreen))
        swipGesture.direction = .down
        viewTopSwiper.addGestureRecognizer(swipGesture)
    }
    
    @objc func hideScreen() {
        self.dismiss(animated: true)
    }
    
    @IBAction func actionAddUPI(_ sender: UIButton) {
        let uipValue = txt_UPI.text ?? ""
        if uipValue != "" {
            addUPIDetail(txtUPI: uipValue)
        }else{
            showAlert(msg: "Enter UPI first")
        }
    }
    
    func addUPIDetail(txtUPI:String) {
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        let urlStr = UrlConstant().uploadUpiDetailsURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        
        ApiService.callPostAPI(url: url, params: ["upiNumber":txtUPI], finish: { (status: Int, message: String, data: Data?) in
            
            DispatchQueue.main.async {
                LoaderManager.hide()
            }
            
            if status == 200 {
                DispatchQueue.main.async {
                    self.dismiss(animated: true) {
                        self.delegate?.updateVerify()
                    }
                }
            }else{
                print("Error")
            }
        })
    }
    
    
}
