//
//  PanCardDetailAdd_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 30/06/24.
//

import UIKit


class PanCardDetailAdd_VC: UIViewController {

    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var img_uploaded_first: UIImageView!
    @IBOutlet weak var viewSubmit: UIView!
    
    @IBOutlet weak var viewEnterPanCard_name: UIView!
    @IBOutlet weak var txt_Name: UITextField!
    
    @IBOutlet weak var viewEnterPanCard_Number: UIView!
    @IBOutlet weak var txt_Number: UITextField!
    
    @IBOutlet weak var viewEnterPanCard_ConfirmNumber: UIView!
    @IBOutlet weak var txt_ConfirmNumber: UITextField!
    
    @IBOutlet weak var viewEnterPanCard_Date: UIView!
    @IBOutlet weak var lbl_Date: UILabel!
    
    @IBOutlet weak var datePickerView: UIView!
    @IBOutlet weak var datePickerCard: UIView!
    @IBOutlet weak var view_dateCancelBtn: UIView!
    @IBOutlet weak var view_dateSubmitBtn: UIView!
    @IBOutlet weak var datePicker: UIDatePicker!
    var selectedDate = ""
    var delegate: UpdateVerify?
    var docVerificationModel: DocVerificationModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblTitle.setRobotoFont(style: ._500, size: 20)
        datePickerView.isHidden = true
        updateScreen()
        selectedDate = getCurrentDate()
        lbl_Date.text = selectedDate
    }
    
   
    func getCurrentDate() -> String {
        let currentDate = Date()
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        let formattedDate = dateFormatter.string(from: currentDate)
        return formattedDate
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func btnOpenDate(_ sender: UIButton) {
        datePickerView.isHidden = false
    }
    
    
    @IBAction func actionDateCancel(_ sender: Any) {
        datePickerView.isHidden = true
    }
    
    @IBAction func actionDateSubmit(_ sender: Any) {
        datePickerView.isHidden = true
        
        let currentDate = datePicker.date
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        let formattedDate = dateFormatter.string(from: currentDate)
        selectedDate = formattedDate
        lbl_Date.text = selectedDate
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
        
        viewEnterPanCard_name.layer.cornerRadius = 5
        viewEnterPanCard_name.layer.borderWidth = 1.5
        viewEnterPanCard_name.layer.borderColor = UIColor.systemGray.cgColor
        
        viewEnterPanCard_Number.layer.cornerRadius = 5
        viewEnterPanCard_Number.layer.borderWidth = 1.5
        viewEnterPanCard_Number.layer.borderColor = UIColor.systemGray.cgColor
        
        viewEnterPanCard_ConfirmNumber.layer.cornerRadius = 5
        viewEnterPanCard_ConfirmNumber.layer.borderWidth = 1.5
        viewEnterPanCard_ConfirmNumber.layer.borderColor = UIColor.systemGray.cgColor
        
        viewEnterPanCard_Date.layer.cornerRadius = 5
        viewEnterPanCard_Date.layer.borderWidth = 1.5
        viewEnterPanCard_Date.layer.borderColor = UIColor.systemGray.cgColor
        
        datePickerCard.layer.cornerRadius = 10
        datePickerCard.layer.shadowOffset = .zero
        datePickerCard.layer.shadowColor = UIColor.darkGray.cgColor
        datePickerCard.layer.shadowOpacity = 0.5
        datePickerCard.layer.shadowRadius = 2
        
        view_dateCancelBtn.layer.cornerRadius = 6
        view_dateCancelBtn.layer.borderWidth = 1
        view_dateCancelBtn.layer.borderColor = UIColor(named: "BgColor")?.cgColor
        view_dateSubmitBtn.layer.cornerRadius = 6
    
    }
    
}

extension PanCardDetailAdd_VC: UIImagePickerControllerDelegate, UINavigationControllerDelegate {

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


extension PanCardDetailAdd_VC {
    
    func uploadDocumentDetail() {
        
        guard let imageUpload = img_uploaded_first.image else {
            showAlert(msg: "Please select PAN Card Image")
            return
        }
        
        let txtName = txt_Name.text ?? ""
        let txtNumber = txt_Number.text ?? ""
        let txtConfirmNumber = txt_ConfirmNumber.text ?? ""
        
        if (txtName == "") {
            showAlert(msg: "Enter User name same as on PAN Card")
        }else if(txtNumber == "") {
            showAlert(msg: "Enter Pan Card Number")
        }else if (txtConfirmNumber == "") {
            showAlert(msg: "Enter Confirm Pan Card Number")
        }else if(txt_Number.text != txt_ConfirmNumber.text) {
            showAlert(msg: "PAN Card Number and Confirm PanCard Number must be same")
        }else{
            uploadPanCardImage(image: imageUpload, panName: txtName, panNumber: txtNumber, dob: selectedDate)
        }
        
    }
    
    func uploadPanCardImage(image: UIImage, panName: String, panNumber: String, dob: String) {
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        guard let imageData = image.jpegData(compressionQuality: 1.0) else {
            print("Failed to convert UIImage to Data")
            return
        }
        let boundary = "Boundary-\(UUID().uuidString)"
        
        guard let url = URL(string: UrlConstant().uploadPanCardDetailsURL) else {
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
        
        print("url - \(url)")
        print("Authorization - \(authToken)")
        
        var body = Data()
        
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"panCardImg\"; filename=\"panCardImage.jpg\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
        body.append(imageData)
        body.append("\r\n".data(using: .utf8)!)
        
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"panName\"\r\n\r\n".data(using: .utf8)!)
        body.append("\(panName)\r\n".data(using: .utf8)!)
        
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"panNumber\"\r\n\r\n".data(using: .utf8)!)
        body.append("\(panNumber)\r\n".data(using: .utf8)!)
        
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"dob\"\r\n\r\n".data(using: .utf8)!)
        body.append("\(dob)\r\n".data(using: .utf8)!)
        
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        request.httpBody = body
        
        let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
            DispatchQueue.main.async {
                LoaderManager.hide()
            }
            if let error = error {
                print("Error uploading: \(error)")
                return
            }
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

