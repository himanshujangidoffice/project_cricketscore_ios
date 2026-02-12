//
//  SignupScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 12/01/25.
//

import UIKit

class SignupScreen_VC: UIViewController {
    
    var activityIndicator: UIActivityIndicatorView!
    
    @IBOutlet weak var lblDontHaveAccount: UILabel!
    @IBOutlet weak var btnSignup: UIButton!
    @IBOutlet weak var lblPrivacyPolicy: UILabel!
    @IBOutlet weak var lblContinue: UILabel!
    @IBOutlet weak var viewContinue: UIView!
    
    @IBOutlet weak var lblTitle: UILabel!
    
    @IBOutlet weak var viewEmail: UIView!
    @IBOutlet weak var txtEmail: UITextField!
    
    @IBOutlet weak var viewUserName: UIView!
    @IBOutlet weak var txtUserName: UITextField!
    
    @IBOutlet weak var viewMobile: UIView!
    @IBOutlet weak var txtMobile: UITextField!
    
    @IBOutlet weak var viewPassword: UIView!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var imgPassword: UIImageView!
    
    @IBOutlet weak var viewCuponCode: UIView!
    @IBOutlet weak var txtCuponCode: UITextField!
    var showPassword = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupPrivacyPolicyLabel()
        viewContinue.layer.cornerRadius = 5
       
        lblTitle.setRobotoFont(style: ._500, size: 20)
        lblContinue.setRobotoFont(style: ._700, size: 18)
        lblDontHaveAccount.setRobotoFont(style: ._400, size: 16)
        btnSignup.titleLabel?.setRobotoFont(style: ._400, size: 16)
        
        
        let attributedTitle = NSAttributedString(
            string: "Sign In",
            attributes: [
                .underlineStyle: NSUnderlineStyle.single.rawValue,
                .foregroundColor: UIColor.systemBlue
            ]
        )
        btnSignup.setAttributedTitle(attributedTitle, for: .normal)
        
        viewEmail.layer.cornerRadius = 4
        viewEmail.layer.borderWidth = 1
        viewEmail.layer.borderColor = UIColor(named: "9A9B9D")?.cgColor
        
        viewUserName.layer.cornerRadius = 4
        viewUserName.layer.borderWidth = 1
        viewUserName.layer.borderColor = UIColor(named: "9A9B9D")?.cgColor
        
        viewMobile.layer.cornerRadius = 4
        viewMobile.layer.borderWidth = 1
        viewMobile.layer.borderColor = UIColor(named: "9A9B9D")?.cgColor
        
        viewPassword.layer.cornerRadius = 4
        viewPassword.layer.borderWidth = 1
        viewPassword.layer.borderColor = UIColor(named: "9A9B9D")?.cgColor
        
        viewCuponCode.layer.cornerRadius = 4
        viewCuponCode.layer.borderWidth = 1
        viewCuponCode.layer.borderColor = UIColor(named: "9A9B9D")?.cgColor
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionEye(_ sender: UIButton) {
        showPassword = !showPassword
        imgPassword.image = (showPassword == true) ? UIImage(named: "eyeClose") : UIImage(named: "eyeOpen")
    }
  
    @IBAction func actionContinue(_ sender: Any) {
        registerUser()
        
        //let vc = self.storyboard?.instantiateViewController(withIdentifier: "OTPVerifyScreen_VC") as! OTPVerifyScreen_VC
        //vc.mobileNumber = "\(self.txtMobile.text ?? "")"
        //vc.otpValue = "123456"
        //self.navigationController?.pushViewController(vc, animated: true)
    }
    
    
    
}

//MARK: API Section
extension SignupScreen_VC {
    
    func registerUser() {
        guard let name = txtUserName.text, !name.isEmpty,
              let email = txtEmail.text, isValidEmail(email),
              let mobile = txtMobile.text, isValidMobile(mobile),
              let password = txtPassword.text, password.count >= 6 else {
            showAlert(message: "Please enter valid details.")
            return
        }
        
        let couponCode = txtCuponCode.text ?? ""
        print("CouponeCode - \(couponCode)")
        
        let url = URL(string: "https://backend.cricbuzzplus.com/users/register")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let user = User(name: name, email: email, mobile_no: mobile, password: password, coupon_code: couponCode)
        
        do {
            let jsonData = try JSONEncoder().encode(user)
            request.httpBody = jsonData
        } catch {
            print("Failed to encode user: \(error.localizedDescription)")
            return
        }
        
        print("URL - \(url)")
        print("Param - \(user)")
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                LoaderManager.hide()
                
                if let error = error {
                    self.showAlert(message: "Error: \(error.localizedDescription)")
                    return
                }
                
                if let httpResponse = response as? HTTPURLResponse {
                    print("Response Status Code: \(httpResponse.statusCode)")
                }
                
                if let data = data {
                    do {
                        let apiResponse = try JSONDecoder().decode(ApiResponse.self, from: data)
                        print("Response Data: \(apiResponse)")
                        
                        if apiResponse.status, let otp = apiResponse.data?.otp {
                            DispatchQueue.main.async {
                                let vc = self.storyboard?.instantiateViewController(withIdentifier: "OTPVerifyScreen_VC") as! OTPVerifyScreen_VC
                                
                                vc.email = "\(self.txtEmail.text ?? "")"
                                vc.name = "\(self.txtUserName.text ?? "")"
                                vc.mobileNumber = "\(self.txtMobile.text ?? "")"
                                vc.password = "\(self.txtPassword.text ?? "")"
                                vc.refCode = "\(self.txtCuponCode.text ?? "")"
                                
                                vc.otpValue = "\(otp)"
                                self.navigationController?.pushViewController(vc, animated: true)
                            }
                        } else {
                            self.showAlert(message: "Registration failed: \(apiResponse.msg)")
                        }
                    } catch {
                        print("Failed to decode response: \(error.localizedDescription)")
                        self.showAlert(message: "Failed to process response.")
                    }
                }
            }
        }
        
        task.resume()
    }
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
    }
    
    func isValidMobile(_ mobile: String) -> Bool {
        let mobileRegex = "^[0-9]{10}$"
        return NSPredicate(format: "SELF MATCHES %@", mobileRegex).evaluate(with: mobile)
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
}

//MARK: Privacy Policy and Term and Condition
extension SignupScreen_VC {
    
    func setupPrivacyPolicyLabel() {
        let fullText = "By Continue you agree our Privacy Policy and T&C"
        let privacyText = "Privacy Policy"
        let termsText = "T&C"
        
        let attributedString = NSMutableAttributedString(string: fullText)
        
        if let privacyRange = fullText.range(of: privacyText) {
            let nsRange = NSRange(privacyRange, in: fullText)
            attributedString.addAttributes([
                .foregroundColor: UIColor.systemBlue,
                .underlineStyle: NSUnderlineStyle.single.rawValue
            ], range: nsRange)
        }
        
        if let termsRange = fullText.range(of: termsText) {
            let nsRange = NSRange(termsRange, in: fullText)
            attributedString.addAttributes([
                .foregroundColor: UIColor.systemBlue,
                .underlineStyle: NSUnderlineStyle.single.rawValue
            ], range: nsRange)
        }
        
        lblPrivacyPolicy.attributedText = attributedString
        lblPrivacyPolicy.isUserInteractionEnabled = true
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleLabelTap(_:)))
        lblPrivacyPolicy.addGestureRecognizer(tapGesture)
    }

    @objc func handleLabelTap(_ gesture: UITapGestureRecognizer) {
        guard let text = lblPrivacyPolicy.text else { return }
        let privacyRange = (text as NSString).range(of: "Privacy Policy")
        let termsRange = (text as NSString).range(of: "T&C")
        
        let location = gesture.location(in: lblPrivacyPolicy)
        if let tapIndex = characterIndexAtPoint(location) {
            if NSLocationInRange(tapIndex, privacyRange) {
                print("Privacy Policy tapped")
            } else if NSLocationInRange(tapIndex, termsRange) {
                print("T&C tapped")
            }
        }
    }

    func characterIndexAtPoint(_ point: CGPoint) -> Int? {
        guard let attributedText = lblPrivacyPolicy.attributedText else { return nil }
        
        // Create layout manager and text container for accurate positioning
        let layoutManager = NSLayoutManager()
        let textStorage = NSTextStorage(attributedString: attributedText)
        let textContainer = NSTextContainer(size: lblPrivacyPolicy.bounds.size)
        textContainer.lineFragmentPadding = 0
        textContainer.maximumNumberOfLines = lblPrivacyPolicy.numberOfLines
        textContainer.lineBreakMode = lblPrivacyPolicy.lineBreakMode
        
        layoutManager.addTextContainer(textContainer)
        textStorage.addLayoutManager(layoutManager)
        
        // Convert touch point to character index
        let glyphIndex = layoutManager.glyphIndex(for: point, in: textContainer)
        return layoutManager.characterIndexForGlyph(at: glyphIndex)
    }
}

struct User: Codable {
    let name: String
    let email: String
    let mobile_no: String
    let password: String
    let coupon_code: String
}

struct ApiResponse: Codable {
    let status: Bool
    let msg: String
    let data: ResponseData?
}

struct ResponseData: Codable {
    let otp: Int?
}
