//
//  ChangePasswordScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 30/03/25.
//

import UIKit

class ChangePasswordScreen_VC: UIViewController {
    
    var activityIndicator: UIActivityIndicatorView!
    
//    @IBOutlet weak var lblDontHaveAccount: UILabel!
//    @IBOutlet weak var btnSignup: UIButton!
//    @IBOutlet weak var lblPrivacyPolicy: UILabel!
    @IBOutlet weak var lblContinue: UILabel!
    @IBOutlet weak var viewContinue: UIView!
    
    @IBOutlet weak var lblTitle: UILabel!
    
    @IBOutlet weak var viewPassword: UIView!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var imgPassword: UIImageView!
    
    @IBOutlet weak var viewConfirmPassword: UIView!
    @IBOutlet weak var txtConfirmUserName: UITextField!
    @IBOutlet weak var imgConfirmPassword: UIImageView!

    var showPassword = false
    var showConfirmPassword = false
    var userID = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

        viewContinue.layer.cornerRadius = 5
        
        lblTitle.setRobotoFont(style: ._500, size: 20)
        lblContinue.setRobotoFont(style: ._700, size: 18)
        
        viewPassword.layer.cornerRadius = 4
        viewPassword.layer.borderWidth = 1
        viewPassword.layer.borderColor = UIColor(named: "9A9B9D")?.cgColor
        
        viewConfirmPassword.layer.cornerRadius = 4
        viewConfirmPassword.layer.borderWidth = 1
        viewConfirmPassword.layer.borderColor = UIColor(named: "9A9B9D")?.cgColor
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionEye(_ sender: UIButton) {
        showPassword = !showPassword
        imgPassword.image = (showPassword == true) ? UIImage(named: "eyeClose") : UIImage(named: "eyeOpen")
    }
    
    @IBAction func actionConfirmEye(_ sender: UIButton) {
        showConfirmPassword = !showConfirmPassword
        imgConfirmPassword.image = (showConfirmPassword == true) ? UIImage(named: "eyeClose") : UIImage(named: "eyeOpen")
    }
    
    @IBAction func actionContinue(_ sender: Any) {
        let password = txtPassword.text ?? ""
        if isValidEmail(userID) {
            changePasswordWithEmail(email: userID, password: password)
        } else if isValidMobile(userID) {
            changePasswordWithMobile(mobile: userID, password: password)
        } else {
            showAlert(message: "Invalid email or mobile number.")
        }
    }
        
}

//MARK: API Section
extension ChangePasswordScreen_VC {
   
    
    func changePasswordWithEmail(email: String, password: String) {
        let url = URL(string: "https://backend.cricbuzzplus.com/users/ForgetPasswordemail")!
        let parameters: [String: Any] = [
            "email": email,
            "password": password
        ]
        changePassword(url: url, parameters: parameters)
    }
    
    func changePasswordWithMobile(mobile: String, password: String) {
        let url = URL(string: "https://backend.cricbuzzplus.com/users/ForgetPasswordnumber")!
        let parameters: [String: Any] = [
            "mobile": mobile,
            "password": password
        ]
        changePassword(url: url, parameters: parameters)
    }
    
    func changePassword(url: URL, parameters: [String: Any]) {
        let password = txtPassword.text ?? ""
        let confirmPassword = txtConfirmUserName.text ?? ""
        if(password != "" && password.count < 6) {
            showAlert(message: "Please enter valid password.")
            return
        }
        
        if(confirmPassword != "" && confirmPassword.count < 6) {
            showAlert(message: "Please enter valid Confirm password.")
            return
        }
        
        if(password != confirmPassword) {
            showAlert(message: "Please enter password and Confirm password same.")
            return
        }
                
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
                
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: parameters, options: [])
        } catch {
            print("Failed to encode user: \(error.localizedDescription)")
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
                    print("Password change Successfully!")
                    if let loginVC = self.navigationController?.viewControllers.first(where: { $0 is LoginScreen_VC }) {
                        self.navigationController?.popToViewController(loginVC, animated: true)
                    }
                } else {
                    self.showAlert(msg: "OTP verification failed. Please try again.")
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


