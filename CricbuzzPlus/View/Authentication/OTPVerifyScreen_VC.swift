//
//  OTPVerifyScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 23/03/25.
//

import UIKit

class OTPVerifyScreen_VC: UIViewController, UITextFieldDelegate {

    var activityIndicator: UIActivityIndicatorView!
    
    @IBOutlet weak var viewOTPCard: UIView!
    @IBOutlet weak var lblEmailDescription: UILabel!
    @IBOutlet weak var viewContinue: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblOTPDetail: UILabel!
    @IBOutlet weak var lblResendOTP: UILabel!
    @IBOutlet weak var btnResendOTP: UIButton!
    
    @IBOutlet weak var viewOTP_1: UIView!
    @IBOutlet weak var txtOTP_1: UITextField!
    
    @IBOutlet weak var viewOTP_2: UIView!
    @IBOutlet weak var txtOTP_2: UITextField!
    
    @IBOutlet weak var viewOTP_3: UIView!
    @IBOutlet weak var txtOTP_3: UITextField!
    
    @IBOutlet weak var viewOTP_4: UIView!
    @IBOutlet weak var txtOTP_4: UITextField!
    
    @IBOutlet weak var viewOTP_5: UIView!
    @IBOutlet weak var txtOTP_5: UITextField!
    
    @IBOutlet weak var viewOTP_6: UIView!
    @IBOutlet weak var txtOTP_6: UITextField!
    
    var isForgotPass = false
    var otpValue = ""
    var userID = ""
    
    var email = ""
    var name = ""
    var mobileNumber = ""
    var password = ""
    var refCode = ""
    
    var responseStatus: ResponseStatusModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        lblOTPDetail.text = "Enter the  OTP send to \(mobileNumber)"
        
        viewContinue.layer.cornerRadius = viewContinue.layer.frame.height/2
        
        lblTitle.setRobotoFont(style: ._500, size: 20)
        lblEmailDescription.setRobotoFont(style: ._700, size: 22)
        lblOTPDetail.setRobotoFont(style: ._400, size: 16)
        lblResendOTP.setRobotoFont(style: ._400, size: 16)
        lblResendOTP.setRobotoFont(style: ._400, size: 16)
        btnResendOTP.titleLabel?.setRobotoFont(style: ._400, size: 16)
        
        viewOTPCard.layer.cornerRadius = 20
        viewOTPCard.layer.shadowColor = UIColor.gray.cgColor
        viewOTPCard.layer.shadowOpacity = 0.5
        viewOTPCard.layer.shadowRadius = 2
        viewOTPCard.layer.shadowOffset = .zero
        setupOTPFields()
        
        let otpString = String(format: "%06d", Int(Double(otpValue) ?? 0))
        let otpArray = Array(otpString)
        print("\(otpValue) -- \(otpArray)")
        // Clear all fields first
        self.txtOTP_1.text = ""
        self.txtOTP_2.text = ""
        self.txtOTP_3.text = ""
        self.txtOTP_4.text = ""
        self.txtOTP_5.text = ""
        self.txtOTP_6.text = ""

        // Fill available OTP digits
        if otpArray.indices.contains(0) { self.txtOTP_1.text = String(otpArray[0]) }
        if otpArray.indices.contains(1) { self.txtOTP_2.text = String(otpArray[1]) }
        if otpArray.indices.contains(2) { self.txtOTP_3.text = String(otpArray[2]) }
        if otpArray.indices.contains(3) { self.txtOTP_4.text = String(otpArray[3]) }
        if otpArray.indices.contains(4) { self.txtOTP_5.text = String(otpArray[4]) }
        if otpArray.indices.contains(5) { self.txtOTP_6.text = String(otpArray[5]) }
    }
    
    func setupOTPFields() {
        let otpFields = [txtOTP_1, txtOTP_2, txtOTP_3, txtOTP_4, txtOTP_5, txtOTP_6]
        for field in otpFields {
            field?.delegate = self
            field?.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        }
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        let text = textField.text
        if text?.count == 1 {
            switch textField {
            case txtOTP_1: txtOTP_2.becomeFirstResponder()
            case txtOTP_2: txtOTP_3.becomeFirstResponder()
            case txtOTP_3: txtOTP_4.becomeFirstResponder()
            case txtOTP_4: txtOTP_5.becomeFirstResponder()
            case txtOTP_5: txtOTP_6.becomeFirstResponder()
            case txtOTP_6: txtOTP_6.resignFirstResponder()
            default: break
            }
        } else if text?.isEmpty == true {
            switch textField {
            case txtOTP_6: txtOTP_5.becomeFirstResponder()
            case txtOTP_5: txtOTP_4.becomeFirstResponder()
            case txtOTP_4: txtOTP_3.becomeFirstResponder()
            case txtOTP_3: txtOTP_2.becomeFirstResponder()
            case txtOTP_2: txtOTP_1.becomeFirstResponder()
            case txtOTP_1: txtOTP_1.resignFirstResponder()
            default: break
            }
        }
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionContinue(_ sender: Any) {
        validateAndVerifyOTP()
    }
    
    @IBAction func actionResendOTP(_ sender: UIButton) {
        if(isForgotPass == false) {
            registerUser()
        }else{
            if isValidEmail(userID) {
                loginWithEmail(email: userID)
            } else if isValidMobile(userID) {
                loginWithMobile(mobile: userID)
            } else {
                showAlert(msg: "Invalid email or mobile number.")
            }
        }
    }
    
    func registerUser() {
        let url = URL(string: "https://backend.cricbuzzplus.com/users/register")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let user = User(name: name, email: email, mobile_no: mobileNumber, password: password, coupon_code: refCode)
        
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
                    self.showAlert(msg: "Error: \(error.localizedDescription)")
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
                                self.otpValue = "\(otp)"
                                
                                let otpString = String(format: "%06d", otp)
                                let otpArray = Array(otpString)
                                self.txtOTP_1.text = String(otpArray[0])
                                self.txtOTP_2.text = String(otpArray[1])
                                self.txtOTP_3.text = String(otpArray[2])
                                self.txtOTP_4.text = String(otpArray[3])
                                self.txtOTP_5.text = String(otpArray[4])
                                self.txtOTP_6.text = String(otpArray[5])
                                self.showAlert(msg: "OTP Resend successfully!!")
                                
                            }
                        } else {
                            self.showAlert(msg: "Registration failed: \(apiResponse.msg)")
                        }
                    } catch {
                        print("Failed to decode response: \(error.localizedDescription)")
                        self.showAlert(msg: "Failed to process response.")
                    }
                }
            }
        }
        
        task.resume()
    }
    
    func getEnteredOTP() -> String {
        let otp = "\(txtOTP_1.text ?? "")\(txtOTP_2.text ?? "")\(txtOTP_3.text ?? "")\(txtOTP_4.text ?? "")\(txtOTP_5.text ?? "")\(txtOTP_6.text ?? "")"
        return otp
    }
    
    func validateAndVerifyOTP() {
        let otp = getEnteredOTP()
        guard otp.count == 6, let otpValue = Int(otp) else {
            showAlert(msg: "Please enter a valid 6-digit OTP.")
            return
        }
        
        if(isForgotPass == false) {
            verifyOTPRegisterEmail(email: email, otp: otpValue)
        }else{
            if isValidEmail(userID) {
                verifyOTPRegisterEmail(email: userID, otp: otpValue)
            } else if isValidMobile(userID) {
                verifyOTPRegisterPhone(mobile: userID, otp: otpValue)
            } else {
                showAlert(msg: "Invalid email or mobile number.")
            }
        }
        
        
    }
    
    func verifyOTPRegisterEmail(email: String, otp: Int) {
        let url = URL(string: "https://backend.cricbuzzplus.com/users/emailverifyOtp")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let requestBody: [String: Any] = ["email": email, "otp": otp]
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: requestBody, options: [])
        } catch {
            print("Failed to encode JSON: \(error.localizedDescription)")
            return
        }
        
        print("URL - \(url)")
        print("Param - \(requestBody)")
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                LoaderManager.hide()
                
                if let error = error {
                    self.showAlert(msg: "Error: \(error.localizedDescription)")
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
                    print("OTP Verified Successfully!")
                    guard let dataValue = data else { return }
                    self.responseStatus = try? JSONDecoder().decode(ResponseStatusModel.self, from: dataValue)
                    let statusCode = self.responseStatus?.status?.value ?? "false"
                    if(statusCode == "true") {
                        DispatchQueue.main.async {
                            if(self.isForgotPass == false) {
                                if let loginVC = self.navigationController?.viewControllers.first(where: { $0 is LoginScreen_VC }) {
                                    self.navigationController?.popToViewController(loginVC, animated: true)
                                }
                            }else{
                                let vc = self.storyboard?.instantiateViewController(withIdentifier: "ChangePasswordScreen_VC") as! ChangePasswordScreen_VC
                                vc.userID = self.userID
                                self.navigationController?.pushViewController(vc, animated: true)
                            }
                        }
                    }else{
                        self.showAlert(msg: "Error: \(self.responseStatus?.msg?.value ?? "")")
                    }
                } else {
                    self.showAlert(msg: "OTP verification failed. Please try again.")
                }
            }
        }
        
        task.resume()
    }
    
    
    func verifyOTPRegisterPhone(mobile: String, otp: Int) {
        let url = URL(string: "https://backend.cricbuzzplus.com/users/verifyOtp")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let requestBody: [String: Any] = ["mobile_no": mobile, "otp": otp]
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: requestBody, options: [])
        } catch {
            print("Failed to encode JSON: \(error.localizedDescription)")
            return
        }
        
        print("URL - \(url)")
        print("Param - \(requestBody)")
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                LoaderManager.hide()
                
                if let error = error {
                    self.showAlert(msg: "Error: \(error.localizedDescription)")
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
                    print("OTP Verified Successfully!")
                    if(self.isForgotPass == false) {
                        if let loginVC = self.navigationController?.viewControllers.first(where: { $0 is LoginScreen_VC }) {
                            self.navigationController?.popToViewController(loginVC, animated: true)
                        }
                    }else{
                        guard let dataValue = data else { return }
                        self.responseStatus = try? JSONDecoder().decode(ResponseStatusModel.self, from: dataValue)
                        var statusCode = self.responseStatus?.status?.value ?? "false"
                        print("statusCode - \(statusCode)")
                        if(statusCode == "true") {
                            DispatchQueue.main.async {
                                if(self.isForgotPass == false) {
                                    if let loginVC = self.navigationController?.viewControllers.first(where: { $0 is LoginScreen_VC }) {
                                        self.navigationController?.popToViewController(loginVC, animated: true)
                                    }
                                }else{
                                    let vc = self.storyboard?.instantiateViewController(withIdentifier: "ChangePasswordScreen_VC") as! ChangePasswordScreen_VC
                                    vc.userID = self.userID
                                    self.navigationController?.pushViewController(vc, animated: true)
                                }
                            }
                        }else{
                            self.showAlert(msg: "Error: \(self.responseStatus?.msg?.value ?? "")")
                        }
                    }
                } else {
                    self.showAlert(msg: "OTP verification failed. Please try again.")
                }
            }
        }
        
        task.resume()
    }
}


extension OTPVerifyScreen_VC {
    
    func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", emailRegex).evaluate(with: email)
    }
    
    func isValidMobile(_ mobile: String) -> Bool {
        let mobileRegex = "^[0-9]{10}$"
        return NSPredicate(format: "SELF MATCHES %@", mobileRegex).evaluate(with: mobile)
    }
    
    func loginWithEmail(email: String) {
        let url = URL(string: "https://backend.cricbuzzplus.com/users/sendOtpForgetPasswordemail")!
        let parameters: [String: Any] = [
            "email": email,
        ]
        makeApiCall(url: url, parameters: parameters)
    }
    
    func loginWithMobile(mobile: String) {
        let url = URL(string: "https://backend.cricbuzzplus.com/users/sendOtpForgetPasswordmobile")!
        let parameters: [String: Any] = [
            "mobile_no": mobile,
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
        
        print("URL - \(url)")
        print("Param - \(parameters)")
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                LoaderManager.hide()
                
                if let error = error {
                    self.showAlert(msg: "Error: \(error.localizedDescription)")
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
                    self.showAlert(msg: "OTP Resend successfully!!")
                } else {
                    self.showAlert(msg: "Login failed. Please check your credentials.")
                }
            }
        }
        
        task.resume()
    }
}

struct ResponseStatusModel: Codable {
    let status: DynamicObject?
    let msg: DynamicObject?
}
