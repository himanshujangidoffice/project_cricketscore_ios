//
//  ForgotPasswordScreen.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 12/01/25.
//

import UIKit

class ForgotPasswordScreen: UIViewController {

    
    @IBOutlet weak var lblEmailDescription: UILabel!
    @IBOutlet weak var lblChangeYourPass: UILabel!
    @IBOutlet weak var lblSendOtp: UILabel!
    @IBOutlet weak var viewContinue: UIView!
    
    @IBOutlet weak var viewCard: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var viewEmail: UIView!
    @IBOutlet weak var txtEmail: UITextField!
    var activityIndicator: UIActivityIndicatorView!
    var forgotPassModel: ForgotPassModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        viewContinue.layer.cornerRadius = 5
        lblTitle.setRobotoFont(style: ._500, size: 20)
        lblChangeYourPass.setRobotoFont(style: ._400, size: 18)
        lblEmailDescription.setRobotoFont(style: ._400, size: 14)
        
        viewCard.layer.cornerRadius = 10
        viewCard.layer.shadowColor = UIColor(named: "696969")?.cgColor
        viewCard.layer.shadowOffset = .zero
        viewCard.layer.shadowRadius = 2
        viewCard.layer.shadowOpacity = 0.5
        
        viewEmail.layer.cornerRadius = 4
        viewEmail.layer.borderWidth = 1
        viewEmail.layer.borderColor = UIColor(named: "9A9B9D")?.cgColor
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionContinue(_ sender: Any) {
        guard let input = txtEmail.text, !input.isEmpty else {
            showAlert(message: "Please enter email/mobile and password.")
            return
        }
        
        if isValidEmail(input) {
            loginWithEmail(email: input)
        } else if isValidMobile(input) {
            loginWithMobile(mobile: input)
        } else {
            showAlert(message: "Invalid email or mobile number.")
        }
    }
    
}


//MARK: API Call Section
extension ForgotPasswordScreen {
    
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
        LoaderManager.show()
        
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
                    let responseString = String(data: data, encoding: .utf8)
                    print("Response Data: \(responseString ?? "No response data")")
                }
                
                if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 {
                    guard let dataValue = data else { return }
                    self.forgotPassModel = try? JSONDecoder().decode(ForgotPassModel.self, from: dataValue)
                    
                    DispatchQueue.main.async {
                        let vc = self.storyboard?.instantiateViewController(withIdentifier: "OTPVerifyScreen_VC") as! OTPVerifyScreen_VC
                        vc.isForgotPass = true
                        vc.userID = "\(self.txtEmail.text ?? "")"
                        vc.otpValue = self.forgotPassModel?.data?.value ?? ""
                        self.navigationController?.pushViewController(vc, animated: true)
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

struct ForgotPassModel: Codable {
    let status: DynamicObject?
    let msg: DynamicObject?
    let data: DynamicObject?
}
