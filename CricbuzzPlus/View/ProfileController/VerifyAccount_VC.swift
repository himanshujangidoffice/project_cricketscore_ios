//
//  VerifyAccount_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 30/06/24.
//

import UIKit

protocol UpdateVerify {
    func updateVerify()
}

class VerifyAccount_VC: UIViewController, UpdateVerify {
    func updateVerify() {
        updateScreen()
    }
    

    
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var mainViewAadharCard: UIView!
    @IBOutlet weak var viewAadharIcon: UIView!
    @IBOutlet weak var img_AadharIcon: UIImageView!
    @IBOutlet weak var lbl_AadharNumber: UILabel!
    @IBOutlet weak var viewVerifyAadhar: UIView!
    @IBOutlet weak var lbl_VerifyAadhar: UILabel!
    
    @IBOutlet weak var mainViewPanCard: UIView!
    @IBOutlet weak var viewPanCardIcon: UIView!
    @IBOutlet weak var img_PanCardIcon: UIImageView!
    @IBOutlet weak var lbl_PanCardNumber: UILabel!
    @IBOutlet weak var viewVerifyPanCard: UIView!
    @IBOutlet weak var lbl_VerifyPanCard: UILabel!
    
    @IBOutlet weak var mainViewBankAccount: UIView!
    @IBOutlet weak var viewBankAccountIcon: UIView!
    @IBOutlet weak var img_BankAccountIcon: UIImageView!
    @IBOutlet weak var lbl_BankAccountNumber: UILabel!
    @IBOutlet weak var viewVerifyBankAccount: UIView!
    @IBOutlet weak var lbl_VerifyBankAccount: UILabel!
    
    var docVerificationModel: DocVerificationModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblTitle.setRobotoFont(style: ._500, size: 20)
        updateScreen()
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    @IBAction func actionAddAadharCard(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "AadharCardDetailAddd_VC") as! AadharCardDetailAddd_VC
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionAddPanCard(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "PanCardDetailAdd_VC") as! PanCardDetailAdd_VC
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionAddBankAccount(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "BankAccountDetailAdd_VC") as! BankAccountDetailAdd_VC
        vc.delegate = self
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    
    func updateScreen() {
        mainViewAadharCard.layer.cornerRadius = 10
        mainViewAadharCard.layer.borderWidth = 1.5
        mainViewAadharCard.layer.borderColor = UIColor.darkGray.cgColor
        viewVerifyAadhar.layer.cornerRadius = 8
        viewAadharIcon.layer.cornerRadius = viewAadharIcon.layer.frame.height/2
        
        viewAadharIcon.backgroundColor = UIColor(named: "BgColor")?.withAlphaComponent(0.4)
        img_AadharIcon.image = UIImage(named: "panCard")
        img_AadharIcon.tintColor = UIColor(named: "BgColor")
        viewVerifyAadhar.backgroundColor = UIColor(named: "BgColor")
        lbl_VerifyAadhar.textColor = UIColor.white
        lbl_VerifyAadhar.text = "Verify"
        
        
        
        
        mainViewPanCard.layer.cornerRadius = 10
        mainViewPanCard.layer.borderWidth = 1.5
        mainViewPanCard.layer.borderColor = UIColor.darkGray.cgColor
        viewVerifyPanCard.layer.cornerRadius = 8
        viewPanCardIcon.layer.cornerRadius = viewPanCardIcon.layer.frame.height/2
        
        viewPanCardIcon.backgroundColor = UIColor(named: "BgColor")?.withAlphaComponent(0.4)
        img_PanCardIcon.image = UIImage(named: "panCard")
        img_PanCardIcon.tintColor = UIColor(named: "BgColor")
        viewVerifyPanCard.backgroundColor = UIColor(named: "BgColor")
        lbl_VerifyPanCard.textColor = UIColor.white
        lbl_VerifyPanCard.text = "Verify"
        
        
        
        
        mainViewBankAccount.layer.cornerRadius = 10
        mainViewBankAccount.layer.borderWidth = 1.5
        mainViewBankAccount.layer.borderColor = UIColor.darkGray.cgColor
        viewVerifyBankAccount.layer.cornerRadius = 8
        viewBankAccountIcon.layer.cornerRadius = viewBankAccountIcon.layer.frame.height/2
        
        viewBankAccountIcon.backgroundColor = UIColor(named: "BgColor")?.withAlphaComponent(0.4)
        img_BankAccountIcon.image = UIImage(named: "bacnk")
        img_BankAccountIcon.tintColor = UIColor(named: "BgColor")
        viewVerifyBankAccount.backgroundColor = UIColor(named: "BgColor")
        lbl_VerifyBankAccount.textColor = UIColor.white
        lbl_VerifyBankAccount.text = "Verify"
        
        getDocumentDetail()
    }
    
}


extension VerifyAccount_VC {
    
    func getDocumentDetail() {
        let urlStr = UrlConstant().getDoucmentDetailsURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            DispatchQueue.main.async {
                LoaderManager.hide()
            }
            
            if status == 200 {
                
                self.docVerificationModel = try! JSONDecoder().decode(DocVerificationModel.self, from: data!)
                DispatchQueue.main.async { [self] in
                    let aadharCardNumber = self.docVerificationModel?.data?.aadharNumber?.value ?? ""
                    let aadharCardNumber_Verifying = self.docVerificationModel?.data?.aadharVerify?.value ?? ""
                    
                    let panCardNumber = self.docVerificationModel?.data?.panNumber?.value ?? ""
                    let panCardNumber_Verifying = self.docVerificationModel?.data?.panVerify?.value ?? ""

                    let bankAccountNumber = self.docVerificationModel?.data?.accountNumber?.value ?? ""
                    let bankAccountNumber_Verifying = self.docVerificationModel?.data?.accountVerify?.value ?? ""

                    
                    if(aadharCardNumber != "" && aadharCardNumber_Verifying.lowercased() == "Verified".lowercased()) {
                        viewAadharIcon.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.2)
                        img_AadharIcon.image = UIImage(named: "panCard")
                        img_AadharIcon.tintColor = UIColor.systemGreen
                        viewVerifyAadhar.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.2)
                        lbl_VerifyAadhar.textColor = UIColor.systemGreen
                        lbl_VerifyAadhar.text = "\(self.docVerificationModel?.data?.aadharVerify?.value ?? "")"
                        lbl_AadharNumber.text = aadharCardNumber
                    }else if(aadharCardNumber != "" && aadharCardNumber_Verifying.lowercased() == "Pending".lowercased()) {
                        lbl_VerifyAadhar.text = "\(self.docVerificationModel?.data?.aadharVerify?.value ?? "")"
                        lbl_AadharNumber.text = aadharCardNumber
                    }
                    
                    if(panCardNumber != "" && panCardNumber_Verifying.lowercased() == "Verified".lowercased()) {
                        viewPanCardIcon.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.2)
                        img_PanCardIcon.image = UIImage(named: "panCard")
                        img_PanCardIcon.tintColor = UIColor.systemGreen
                        viewVerifyPanCard.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.2)
                        lbl_VerifyPanCard.textColor = UIColor.systemGreen
                        lbl_VerifyPanCard.text = "\(self.docVerificationModel?.data?.panVerify?.value ?? "")"
                        lbl_PanCardNumber.text = panCardNumber
                    }else if(panCardNumber != "" && panCardNumber_Verifying.lowercased() == "Pending".lowercased()) {
                        lbl_VerifyPanCard.text = "\(self.docVerificationModel?.data?.panVerify?.value ?? "")"
                        lbl_PanCardNumber.text = panCardNumber
                    }
                    
                    if(bankAccountNumber != "" && bankAccountNumber_Verifying.lowercased() == "Verified".lowercased()) {
                        viewBankAccountIcon.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.2)
                        img_BankAccountIcon.image = UIImage(named: "bacnk")
                        img_BankAccountIcon.tintColor = UIColor.systemGreen
                        viewVerifyBankAccount.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.2)
                        lbl_VerifyBankAccount.textColor = UIColor.systemGreen
                        lbl_VerifyBankAccount.text = "\(self.docVerificationModel?.data?.accountVerify?.value ?? "")"
                        lbl_BankAccountNumber.text = bankAccountNumber
                    }else if(bankAccountNumber != "" && bankAccountNumber_Verifying.lowercased() == "Pending".lowercased()) {
                        lbl_VerifyBankAccount.text = "\(self.docVerificationModel?.data?.accountVerify?.value ?? "")"
                        lbl_BankAccountNumber.text = bankAccountNumber
                    }
                }
            }else{
                print("Error")
            }
        })
    }
    
}

