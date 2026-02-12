//
//  WalletScreen_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 29/06/24.
//

import UIKit

class WalletScreen_VC: UIViewController {

    @IBOutlet weak var viewWithdrawNow: UIView!
    @IBOutlet weak var viewWalletIcon: UIView!
    @IBOutlet weak var view_KycVerify: UIView!
    @IBOutlet weak var viewRecentTransaction: UIView!
    @IBOutlet weak var lbl_TotalAmount: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    
    var userDataModel: UserDataModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblTitle.setRobotoFont(style: ._500, size: 20)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        updateScreen()
        getUserDetail()
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionKycVerifyAccount(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "VerifyAccount_VC") as! VerifyAccount_VC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionRecentTransaction(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "RecentTransaction_VC") as! RecentTransaction_VC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionWithdrawNow(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "WithdrawScreen_VC") as! WithdrawScreen_VC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    
    func updateScreen() {
        viewWalletIcon.layer.cornerRadius = viewWalletIcon.frame.height/2
        viewWithdrawNow.layer.cornerRadius = 10
        
        view_KycVerify.layer.cornerRadius = 10
        view_KycVerify.layer.borderWidth = 1.5
        view_KycVerify.layer.borderColor = UIColor.darkGray.cgColor
        
        viewRecentTransaction.layer.cornerRadius = 10
        viewRecentTransaction.layer.borderWidth = 1.5
        viewRecentTransaction.layer.borderColor = UIColor.darkGray.cgColor
    }
    
    func getUserDetail() {
        let urlStr = UrlConstant().getUserURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                self.userDataModel = try! JSONDecoder().decode(UserDataModel.self, from: data!)
                DispatchQueue.main.async {
                    amountValue = Double(self.userDataModel?.data?.amount?.value ?? "0") ?? 0
                    self.lbl_TotalAmount.text = "(₹\(amountValue))"
                }
            }else{
                print("Error")
            }
        })
    }
    
    
}


extension UpdateProfile_VC {
    
    func withdrawApiURL() {
        
    }
    
}
