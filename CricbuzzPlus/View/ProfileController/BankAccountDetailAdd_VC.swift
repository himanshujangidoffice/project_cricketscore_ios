//
//  BankAccountDetailAdd_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 30/06/24.
//

import UIKit



class BankAccountDetailAdd_VC: UIViewController {

    @IBOutlet weak var img_uploaded_first: UIImageView!
    @IBOutlet weak var viewSubmit: UIView!
    
    @IBOutlet weak var viewEnterAccountHolderName: UIView!
    @IBOutlet weak var txt_AccountHolderName: UITextField!
    
    @IBOutlet weak var viewEnterBankName: UIView!
    @IBOutlet weak var txt_BankName: UITextField!
    
    @IBOutlet weak var viewIFSCCode: UIView!
    @IBOutlet weak var txt_IFSCCode: UITextField!
    
    @IBOutlet weak var viewEnterAccountNumber: UIView!
    @IBOutlet weak var txt_AccountNumber: UITextField!
    
    @IBOutlet weak var viewAccountNumber: UIView!
    @IBOutlet weak var txt_ConfirmAccountNumber: UITextField!
        
    @IBOutlet weak var lblTitle: UILabel!
    var docVerificationModel: DocVerificationModel?
    var delegate: UpdateVerify?

    override func viewDidLoad() {
        super.viewDidLoad()
        updateScreen()
        lblTitle.setRobotoFont(style: ._500, size: 20)
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func selectImageTapped(_ sender: UIButton) {
        
        let alert = UIAlertController(title: "Choose PanCard Photo", message: "", preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Photo Library", style: .default, handler: {_ in
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = .photoLibrary
            self.present(imagePicker, animated: true, completion: nil)
        }))
        
        alert.addAction(UIAlertAction(title: "Camera", style: .default, handler: {_ in
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = .camera
            self.present(imagePicker, animated: true, completion: nil)
        }))
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        self.present(alert, animated: true)
    }
    
    @IBAction func actionSubmitForVerification(_ sender: Any) {
        uploadDocumentDetail()
    }
    
    
    func updateScreen() {
        img_uploaded_first.isHidden = true
        img_uploaded_first.layer.cornerRadius = 10
        viewSubmit.layer.cornerRadius = 8
        
        viewEnterAccountHolderName.layer.cornerRadius = 5
        viewEnterAccountHolderName.layer.borderWidth = 1.5
        viewEnterAccountHolderName.layer.borderColor = UIColor.systemGray.cgColor
        
        viewEnterBankName.layer.cornerRadius = 5
        viewEnterBankName.layer.borderWidth = 1.5
        viewEnterBankName.layer.borderColor = UIColor.systemGray.cgColor
        
        viewIFSCCode.layer.cornerRadius = 5
        viewIFSCCode.layer.borderWidth = 1.5
        viewIFSCCode.layer.borderColor = UIColor.systemGray.cgColor
        
        viewEnterAccountNumber.layer.cornerRadius = 5
        viewEnterAccountNumber.layer.borderWidth = 1.5
        viewEnterAccountNumber.layer.borderColor = UIColor.systemGray.cgColor
        
        viewAccountNumber.layer.cornerRadius = 5
        viewAccountNumber.layer.borderWidth = 1.5
        viewAccountNumber.layer.borderColor = UIColor.systemGray.cgColor
    
    }
    
}

extension BankAccountDetailAdd_VC: UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let pickedImage = info[.originalImage] as? UIImage {
            img_uploaded_first.isHidden = false
            img_uploaded_first.image = pickedImage
        }
        picker.dismiss(animated: true, completion: nil)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}


extension BankAccountDetailAdd_VC {
    
    func uploadDocumentDetail() {
        
        guard let imageUpload = img_uploaded_first.image else {
            showAlert(msg: "Please select PAN Card Image")
            return
        }

        let txtAccountHolderName = txt_AccountHolderName.text ?? ""
        let txtBankName = txt_BankName.text ?? ""
        let txtIFSCCode = txt_IFSCCode.text ?? ""
        let txtAccountNumber = txt_AccountNumber.text ?? ""
        let txtConfirmAccountNumber = txt_ConfirmAccountNumber.text ?? ""
        
        if (txtAccountHolderName == "") {
            showAlert(msg: "Enter Account Holder Name")
        }else if(txtBankName == "") {
            showAlert(msg: "Enter Bank Name")
        }else if (txtIFSCCode == "") {
            showAlert(msg: "Enter Confirm IFSC Code")
        }else if (txtAccountNumber == "") {
            showAlert(msg: "Enter Confirm Bank Account Number")
        }else if (txtConfirmAccountNumber == "") {
            showAlert(msg: "Enter Confirm Bank Account Number")
        }else if(txt_AccountNumber.text != txt_ConfirmAccountNumber.text) {
            showAlert(msg: "Bank Account Number and Confirm Bank Account Number must be same")
        }else{
            uploadBankPassbookImage(bankPassbookImage: imageUpload, accountHolderName: txtAccountHolderName, bankName: txtBankName, ifscCode: txtIFSCCode, accountNumber: txtAccountNumber)
        }
        
    }
    
    func uploadBankPassbookImage(bankPassbookImage: UIImage, accountHolderName: String, bankName: String, ifscCode: String, accountNumber: String) {
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        guard let bankPassbookImageData = bankPassbookImage.jpegData(compressionQuality: 1.0) else {
            print("Failed to convert UIImage to Data")
            return
        }
        
        let boundary = "Boundary-\(UUID().uuidString)"
        guard let url = URL(string: UrlConstant().uploadBankDetailsURL) else {
            print("Invalid URL")
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        let authToken = UserDefaultsManager.shared.accessToken ?? ""
        if authToken == "" {
            request.setValue("", forHTTPHeaderField: "Authorization")
        }else{
            request.setValue("\(authToken)", forHTTPHeaderField: "Authorization")
        }
        
        print("Url - \(url)")
        print("Authorization - \(authToken)")
        
        var body = Data()
        
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"bankPassbook\"; filename=\"bankPassbookImage.jpg\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
        body.append(bankPassbookImageData)
        body.append("\r\n".data(using: .utf8)!)
        
        // Append accountHolderName parameter
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"accountHolderName\"\r\n\r\n".data(using: .utf8)!)
        body.append("\(accountHolderName)\r\n".data(using: .utf8)!)
        
        // Append bankName parameter
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"bankName\"\r\n\r\n".data(using: .utf8)!)
        body.append("\(bankName)\r\n".data(using: .utf8)!)
        
        // Append ifscCode parameter
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"ifscCode\"\r\n\r\n".data(using: .utf8)!)
        body.append("\(ifscCode)\r\n".data(using: .utf8)!)
        
        // Append accountNumber parameter
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"accountNumber\"\r\n\r\n".data(using: .utf8)!)
        body.append("\(accountNumber)\r\n".data(using: .utf8)!)
        
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        
        // Set the HTTPBody of the request with the multipart/form-data
        request.httpBody = body
        
        // Create URLSession task
        let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
            DispatchQueue.main.async {
                LoaderManager.hide()
            }
            
            if let error = error {
                print("Error uploading: \(error)")
                return
            }
            
            // Handle response
            if let httpResponse = response as? HTTPURLResponse {
                print("Upload successful, status code: \(httpResponse.statusCode)")
                
                if let dataVal = data {
                    do {
                        let jsonResponse = try JSONSerialization.jsonObject(with: dataVal, options: []) as? [String: Any]
                        print("Response: \(jsonResponse ?? [:])")
                        if let status = jsonResponse?["status"] as? Int, status == 1 {
                            self.uploadDocSuccess(title: "Success", message: "Bank Detail Uploaded Successfully!!", success: true)
                        } else {
                            self.uploadDocSuccess(title: "Fail", message: "Bank Detail Uploaded Failed Plaese try Again!!", success: true)
                        }
                    } catch {
                        print("Error parsing JSON: \(error)")
                    }
                }
            }
        }
        task.resume()
    }
    
    func uploadDocSuccess(title:String,message:String,success:Bool) {
        DispatchQueue.main.async {
            let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .cancel, handler: { val in
                if(success) {
                    self.delegate?.updateVerify()
                    self.navigationController?.popViewController(animated: true)
                }
            }))
            self.present(alert, animated: true)
        }
        
    }

}

