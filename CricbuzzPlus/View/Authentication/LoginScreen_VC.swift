//
//  LoginScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 16/07/24.
//



import UIKit

class LoginScreen_VC: UIViewController {
    
    @IBOutlet weak var btnForgotPassword: UIButton!
    @IBOutlet weak var lblDontHaveAccount: UILabel!
    @IBOutlet weak var btnSignup: UIButton!
    @IBOutlet weak var lblPrivacyPolicy: UILabel!
    @IBOutlet weak var lblContinue: UILabel!
    @IBOutlet weak var viewContinue: UIView!
    
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var viewEmail: UIView!
    @IBOutlet weak var txtEmail: UITextField!
    
    @IBOutlet weak var viewPassword: UIView!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var imgPassword: UIImageView!
    var showPassword = false
    
    var activityIndicator: UIActivityIndicatorView!
    
    var loginModel: LoginModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupActivityIndicator()
        setupPrivacyPolicyLabel()
        viewContinue.layer.cornerRadius = 5
        lblTitle.setRobotoFont(style: ._500, size: 20)
        lblContinue.setRobotoFont(style: ._700, size: 18)
        btnForgotPassword.titleLabel?.setRobotoFont(style: ._400, size: 16)
        lblDontHaveAccount.setRobotoFont(style: ._400, size: 16)
        btnSignup.titleLabel?.setRobotoFont(style: ._400, size: 16)
        let attributedTitle = NSAttributedString(
            string: "Sign Up",
            attributes: [
                .underlineStyle: NSUnderlineStyle.single.rawValue,
                .foregroundColor: UIColor.systemBlue
            ]
        )
        btnSignup.setAttributedTitle(attributedTitle, for: .normal)
        
        viewEmail.layer.cornerRadius = 4
        viewEmail.layer.borderWidth = 1
        viewEmail.layer.borderColor = UIColor(named: "9A9B9D")?.cgColor
        
        viewPassword.layer.cornerRadius = 4
        viewPassword.layer.borderWidth = 1
        viewPassword.layer.borderColor = UIColor(named: "9A9B9D")?.cgColor
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionEye(_ sender: UIButton) {
        showPassword = !showPassword
        imgPassword.image = (showPassword == true) ? UIImage(named: "eyeClose") : UIImage(named: "eyeOpen")
    }
    
    @IBAction func actionSignup(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "SignupScreen_VC") as! SignupScreen_VC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionForgotPassword(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "ForgotPasswordScreen") as! ForgotPasswordScreen
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionContinue(_ sender: Any) {
        guard let input = txtEmail.text, !input.isEmpty,
              let password = txtPassword.text, !password.isEmpty else {
            showAlert(message: "Please enter email/mobile and password.")
            return
        }
        
        guard isValidPassword(password) else {
            showAlert(message: "Password must be at least 6 characters long and contain at least 1 uppercase letter, 1 lowercase letter, 1 number, and 1 special character.")
            return
        }
        
        if isValidEmail(input) {
            loginWithEmail(email: input, password: password)
        } else if isValidMobile(input) {
            loginWithMobile(mobile: input, password: password)
        } else {
            showAlert(message: "Invalid email or mobile number.")
        }
    }
    
}

//MARK: API Call Section
extension LoginScreen_VC {
    
    func setupActivityIndicator() {
        activityIndicator = UIActivityIndicatorView(style: .large)
        activityIndicator.center = view.center
        view.addSubview(activityIndicator)
    }
    
    func showLoader(_ show: Bool) {
        DispatchQueue.main.async {
            if show {
                self.activityIndicator.startAnimating()
                self.view.isUserInteractionEnabled = false
            } else {
                self.activityIndicator.stopAnimating()
                self.view.isUserInteractionEnabled = true
            }
        }
    }
    
    func loginWithEmail(email: String, password: String) {
        let url = URL(string: "https://backend.cricbuzzplus.com/users/emailLogin")!
        let parameters: [String: Any] = [
            "email": email,
            "password": password
        ]
        makeApiCall(url: url, parameters: parameters)
    }
    
    func loginWithMobile(mobile: String, password: String) {
        let url = URL(string: "https://backend.cricbuzzplus.com/users/mobileLoginwithPassword")!
        let parameters: [String: Any] = [
            "mobile_no": mobile,
            "password": password
        ]
        makeApiCall(url: url, parameters: parameters)
    }
    
    func makeApiCall(url: URL, parameters: [String: Any]) {
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: parameters, options: [])
        } catch {
            print("Failed to encode parameters: \(error.localizedDescription)")
            return
        }
        
        showLoader(true)
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                self.showLoader(false)
                
                if let error = error {
                    self.showAlert(message: "Error: \(error.localizedDescription)")
                    return
                }
                
                if let httpResponse = response as? HTTPURLResponse {
                    print("Response Status Code: \(httpResponse.statusCode)")
                }
                
                if let data = data {
                    let responseString = String(data: data, encoding: .utf8)
                    print("Response Data: \(responseString ?? "No response data")")
                }
                
                if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 {
                    
                    guard let dataValue = data else {
                        self.showAlert(message: "Something went wrong")
                        return
                    }
                    self.loginModel = try? JSONDecoder().decode(LoginModel.self, from: dataValue)
                    let loginStatus = self.loginModel?.status?.value ?? "false"
                    let errorMsg = self.loginModel?.msg?.value ?? ""
                    if(loginStatus == "true") {
                        UserDefaultsManager.shared.isLoggedIn = true
                        UserDefaultsManager.shared.userId = self.loginModel?.data?.id?.value ?? ""
                        UserDefaultsManager.shared.userName = self.loginModel?.data?.name?.value ?? ""
                        UserDefaultsManager.shared.accessToken = "Bearer \(self.loginModel?.data?.token?.value ?? "")"
                        UserDefaultsManager.shared.userEmail = self.loginModel?.data?.email?.value ?? ""
                        
                        UserDefaultsManager.shared.firstPrize = self.loginModel?.data?.prize?.firstPrize?.value ?? ""
                        UserDefaultsManager.shared.secondPrize = self.loginModel?.data?.prize?.secondPrize?.value ?? ""
                        UserDefaultsManager.shared.thirdPrize = self.loginModel?.data?.prize?.thirdPrize?.value ?? ""
                        UserDefaultsManager.shared.fourthPrize = self.loginModel?.data?.prize?.fourthPrize?.value ?? ""
                        UserDefaultsManager.shared.referAmount = self.loginModel?.data?.prize?.referAmount?.value ?? ""
                        UserDefaultsManager.shared.whatsappNumber = self.loginModel?.data?.prize?.whatsappNumber?.value ?? ""
                        UserDefaultsManager.shared.telegramId = self.loginModel?.data?.prize?.telegram?.value ?? ""
                        
                        self.navigationController?.popViewController(animated: true)
                        
                    }else{
                        self.showAlert(message: errorMsg)
                    }
                } else {
                    self.showAlert(message: "Login failed. Please check your credentials.")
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
    
    func isValidPassword(_ password: String) -> Bool {
        let passwordRegex = "^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]{6,}$"
        return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: password)
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
    
}

//MARK: Privacy Policy and Term and Condition
extension LoginScreen_VC {
    
    func setupPrivacyPolicyLabel() {
        let fullText = "By Continue you agree our Privacy Policy and T&C"
        let privacyText = "Privacy Policy"
        let termsText = "T&C"
        
        let defaultFont = UIFont(name: "Regular", size: 14) ?? UIFont.systemFont(ofSize: 14)
        
        let attributedString = NSMutableAttributedString(string: fullText, attributes: [
            .font: defaultFont
        ])
        
        if let privacyRange = fullText.range(of: privacyText) {
            let nsRange = NSRange(privacyRange, in: fullText)
            attributedString.addAttributes([
                .foregroundColor: UIColor(named: "primaryColor_4EAB86") ?? UIColor.systemGreen,
                .underlineStyle: NSUnderlineStyle.single.rawValue,
                .font: defaultFont
            ], range: nsRange)
        }
        
        if let termsRange = fullText.range(of: termsText) {
            let nsRange = NSRange(termsRange, in: fullText)
            attributedString.addAttributes([
                .foregroundColor: UIColor(named: "primaryColor_4EAB86") ?? UIColor.systemGreen,
                .underlineStyle: NSUnderlineStyle.single.rawValue,
                .font: defaultFont
            ], range: nsRange)
        }
        
        lblPrivacyPolicy.attributedText = attributedString
        lblPrivacyPolicy.isUserInteractionEnabled = true
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleLabelTap(_:)))
        lblPrivacyPolicy.addGestureRecognizer(tapGesture)
    }
    
    @objc func handleLabelTap(_ gesture: UITapGestureRecognizer) {
        guard let label = lblPrivacyPolicy, let attributedText = label.attributedText else { return }
        
        let layoutManager = NSLayoutManager()
        let textStorage = NSTextStorage(attributedString: attributedText)
        let textContainer = NSTextContainer(size: label.bounds.size)
        textContainer.lineFragmentPadding = 0
        textContainer.maximumNumberOfLines = label.numberOfLines
        textContainer.lineBreakMode = label.lineBreakMode
        
        layoutManager.addTextContainer(textContainer)
        textStorage.addLayoutManager(layoutManager)
        
        let location = gesture.location(in: label)
        
        // Convert tap location to character index
        let textBoundingBox = layoutManager.usedRect(for: textContainer)
        let textOffset = CGPoint(x: (label.bounds.width - textBoundingBox.width) * 0.5 - textBoundingBox.origin.x,
                                 y: (label.bounds.height - textBoundingBox.height) * 0.5 - textBoundingBox.origin.y)
        let adjustedPoint = CGPoint(x: location.x - textOffset.x, y: location.y - textOffset.y)
        
        let index = layoutManager.characterIndex(for: adjustedPoint, in: textContainer, fractionOfDistanceBetweenInsertionPoints: nil)
        
        let fullText = attributedText.string
        let privacyRange = (fullText as NSString).range(of: "Privacy Policy")
        let termsRange = (fullText as NSString).range(of: "T&C")
        
        if NSLocationInRange(index, privacyRange) {
            print("Privacy Policy tapped")
        } else if NSLocationInRange(index, termsRange) {
            print("T&C tapped")
        }
    }
    
    func characterIndexAtPoint(_ point: CGPoint) -> Int? {
        guard let attributedText = lblPrivacyPolicy.attributedText else { return nil }
        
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
