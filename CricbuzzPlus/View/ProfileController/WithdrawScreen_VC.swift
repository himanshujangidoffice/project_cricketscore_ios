//
//  WithdrawScreen_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 30/06/24.
//

import UIKit

var amountValue:Double = 0;

class WithdrawScreen_VC: UIViewController, UpdateVerify {
    func updateVerify() {
        getDocumentDetail()
    }
    
    
    enum PaymentType {
        case UPITransfer
        case BankTransfer
        case NotSelected
    }
    
    @IBOutlet weak var viewCashCard: UIView!
    @IBOutlet weak var lbl_Balance: UILabel!
    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var viewWithdrawSection: UIView!
    @IBOutlet weak var txt_WithdrawSection: UITextField!
    @IBOutlet weak var lblTitle: UILabel!
    
    
    @IBOutlet weak var lbl_UPIValue: UILabel!
    @IBOutlet weak var btnAddUPI: UIButton!
    @IBOutlet weak var viewUPICheck: UIView!
    @IBOutlet weak var imgUPICheck: UIImageView!
    
    @IBOutlet weak var lbl_BankNumberValue: UILabel!
    @IBOutlet weak var btnAddBank: UIButton!
    @IBOutlet weak var viewBankCheck: UIView!
    @IBOutlet weak var imgBankCheck: UIImageView!
    
    @IBOutlet weak var viewMainCard_UPI: UIView!
    @IBOutlet weak var viewMainBankCard: UIView!
    
    @IBOutlet weak var viewWithDrawNow: UIView!
    
    var paymentType: PaymentType = .NotSelected
    var docVerificationModel: DocVerificationModel?
    var withdrawModel: WithdrawModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblTitle.setRobotoFont(style: ._500, size: 20)
        lbl_Balance.text = "₹\(amountValue)"
        updateScreen()
        getDocumentDetail()
    }
    
    func updateCheckBox() {
        switch paymentType {
        case .UPITransfer:
            imgUPICheck.image = UIImage(named: "radioCheck")
            imgBankCheck.image = UIImage(named: "radioUncheck")
        case .BankTransfer:
            imgUPICheck.image = UIImage(named: "radioUncheck")
            imgBankCheck.image = UIImage(named: "radioCheck")
        case .NotSelected:
            imgUPICheck.image = UIImage(named: "radioUncheck")
            imgBankCheck.image = UIImage(named: "radioUncheck")
        }
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionAddUPI(_ sender: UIButton) { 
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "AddUPI_VC") as! AddUPI_VC
        vc.modalPresentationStyle = .overFullScreen
        vc.delegate = self
        self.navigationController?.present(vc, animated: true)
    }
    
    @IBAction func actionUPI_Check(_ sender: UIButton) { 
        paymentType = .UPITransfer
        updateCheckBox()
    }
    
    @IBAction func actionAddBank(_ sender: UIButton) { 
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "BankAccountDetailAdd_VC") as! BankAccountDetailAdd_VC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionBank_Check(_ sender: UIButton) { 
        paymentType = .BankTransfer
        updateCheckBox()
    }
    
    @IBAction func actionWithdrawNow(_ sender: Any) {
        let amountEnter = Int(Double(txt_WithdrawSection.text ?? "0") ?? 0)
        let kycID = Int(Double(self.docVerificationModel?.data?.id?.value ?? "0") ?? 0)
        if(amountEnter >= 100 && amountEnter <= 50000) {
            if Int(amountValue) >= amountEnter {
                if(paymentType == .UPITransfer) {
                    withdrawAmountUPI(amount: "\(amountEnter)", paymentType: "upi", kycId: "\(kycID)")
                }else if(paymentType == .BankTransfer) {
                    withdrawAmountUPI(amount: "\(amountEnter)", paymentType: "account", kycId: "\(kycID)")
                }else{
                    showAlert(msg: "Please payment transver method")
                }
            }else{
                showAlert(msg: "You do not have suffecient balance in your wallet.")
            }
        }else{
            showAlert(msg: "Please enter amount Min ₹1000 & max ₹50,000 allowed per day")
        }
    }
    
    
    func updateScreen() {
        lbl_UPIValue.isHidden = true
        lbl_BankNumberValue.isHidden = true
        btnAddUPI.isHidden = false
        viewUPICheck.isHidden = true
        btnAddBank.isHidden = false
        viewBankCheck.isHidden = true
        
        viewBankCheck.isHidden = true
        
        viewCashCard.layer.cornerRadius = viewCashCard.frame.height/2
        viewMainCard.layer.shadowColor = UIColor.gray.cgColor
        viewMainCard.layer.shadowOffset = .zero
        viewMainCard.layer.shadowOpacity = 0.5
        viewMainCard.layer.shadowRadius = 2
        
        viewWithdrawSection.layer.cornerRadius = 5
        viewWithdrawSection.layer.borderWidth = 1
        viewWithdrawSection.layer.borderColor = UIColor.darkGray.cgColor
        
        viewMainCard_UPI.layer.cornerRadius = 8
        viewMainCard_UPI.layer.borderWidth = 1
        viewMainCard_UPI.layer.borderColor = UIColor.darkGray.cgColor
        
        viewMainBankCard.layer.cornerRadius = 8
        viewMainBankCard.layer.borderWidth = 1
        viewMainBankCard.layer.borderColor = UIColor.darkGray.cgColor
        
        viewWithDrawNow.layer.cornerRadius = 5
        
        updateCheckBox()
    }
    
}


extension WithdrawScreen_VC {
    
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
                    let bankAccountNumber = self.docVerificationModel?.data?.accountNumber?.value ?? ""
                    if(bankAccountNumber != "") {
                        lbl_BankNumberValue.isHidden = false
                        lbl_BankNumberValue.text = bankAccountNumber
                        btnAddBank.isHidden = true
                        viewBankCheck.isHidden = false
                        
                    }
                    let upiIDNumber = self.docVerificationModel?.data?.upiNumber?.value ?? ""
                    if(upiIDNumber != "") {
                        lbl_UPIValue.isHidden = false
                        lbl_UPIValue.text = upiIDNumber
                        btnAddUPI.isHidden = true
                        viewUPICheck.isHidden = false
                    }
                }
            }
        })
    }
    
    func withdrawAmountUPI(amount: String,paymentType: String,kycId:String) {
        let urlStr = UrlConstant().withdrawalAmountURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        let param = [
            "kycId":kycId,
            "type":paymentType,
            "amount":amount
        ]
        print(param)
        
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        ApiService.callPostAPI(url: url, params: param, finish: { (status: Int, message: String, data: Data?) in
            DispatchQueue.main.async {
                LoaderManager.hide()
            }
            
            if status == 200 {
                DispatchQueue.main.async {
                    self.withdrawModel = try! JSONDecoder().decode(WithdrawModel.self, from: data!)
                    DispatchQueue.main.async { [self] in
                        amountValue = Double(self.withdrawModel?.data?.userDetails?.amount?.value ?? "0") ?? 0
                        self.lbl_Balance.text = "₹\(amountValue)"
                        
                        let alert = UIAlertController(title: "Success", message: "₹\(self.withdrawModel?.data?.amount?.value ?? "") added sucessfully to your \(self.withdrawModel?.data?.type?.value ?? "")", preferredStyle: .alert)
                        alert.addAction(UIAlertAction(title: "Ok", style: .cancel,handler: { val in
                            self.navigationController?.popViewController(animated: true)
                        }))
                        self.present(alert, animated: true)
                        
                    }
                }
            }
        })
    }
    
    
}
