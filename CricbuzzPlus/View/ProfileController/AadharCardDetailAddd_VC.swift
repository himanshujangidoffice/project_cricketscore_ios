//
//  AadharCardDetailAddd_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 30/06/24.
//

import UIKit


class AadharCardDetailAddd_VC: UIViewController {

    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var img_uploaded_first: UIImageView!
    @IBOutlet weak var img_uploaded_Second: UIImageView!
    @IBOutlet weak var viewSubmit: UIView!
    
    @IBOutlet weak var viewEnterPanCard_name: UIView!
    @IBOutlet weak var txt_Name: UITextField!
    var firstImage = true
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
        firstImage = true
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
    
    @IBAction func selectImageTapped_Two(_ sender: UIButton) {
        firstImage = false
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
        img_uploaded_Second.isHidden = true
        
        img_uploaded_first.layer.cornerRadius = 10
        viewSubmit.layer.cornerRadius = 8
        
        viewEnterPanCard_name.layer.cornerRadius = 5
        viewEnterPanCard_name.layer.borderWidth = 1.5
        viewEnterPanCard_name.layer.borderColor = UIColor.systemGray.cgColor
    }
    
}

extension AadharCardDetailAddd_VC: UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let pickedImage = info[.originalImage] as? UIImage {
            if firstImage == true {
                img_uploaded_first.isHidden = false
                img_uploaded_first.image = pickedImage
            }
            
            if firstImage == false {
                img_uploaded_Second.isHidden = false
                img_uploaded_Second.image = pickedImage
            }
            
        }
        picker.dismiss(animated: true, completion: nil)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}


extension AadharCardDetailAddd_VC {
    
    func uploadDocumentDetail() {
        
        guard let imageUploadFront = img_uploaded_first.image else {
            showAlert(msg: "Please select AadharCard front Image")
            return
        }
        
        guard let imageUploadBack = img_uploaded_Second.image else {
            showAlert(msg: "Please select AadharCard back Image")
            return
        }
        
        let txtName = txt_Name.text ?? ""
        
        if (txtName == "") {
            showAlert(msg: "Enter User name same as on Aadhar Card")
        }else{
            uploadAadharImages(aadharFrontImage: imageUploadFront, aadharBackImage: imageUploadBack, aadharNumber: txtName)
        }
        
    }
    
    func uploadAadharImages(aadharFrontImage: UIImage, aadharBackImage: UIImage, aadharNumber: String) {        
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        guard let aadharFrontImageData = aadharFrontImage.jpegData(compressionQuality: 1.0),
              let aadharBackImageData = aadharBackImage.jpegData(compressionQuality: 1.0) else {
            print("Failed to convert UIImage to Data")
            return
        }
        
        let boundary = "Boundary-\(UUID().uuidString)"
        guard let url = URL(string: UrlConstant().uploadAadharDetailsURL) else {
            print("Invalid URL")
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")

        let authToken = ""
        if authToken == "" {
            request.setValue("", forHTTPHeaderField: "Authorization")
        }else{
            request.setValue("\(authToken)", forHTTPHeaderField: "Authorization")
        }
        
        print("URl - \(url)")
        print("Authorization - \(authToken)")
        var body = Data()

        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"aadharFront\"; filename=\"aadharFrontImage.jpg\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
        body.append(aadharFrontImageData)
        body.append("\r\n".data(using: .utf8)!)
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"aadharBack\"; filename=\"aadharBackImage.jpg\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
        body.append(aadharBackImageData)
        body.append("\r\n".data(using: .utf8)!)
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"aadharNumber\"\r\n\r\n".data(using: .utf8)!)
        body.append("\(aadharNumber)\r\n".data(using: .utf8)!)
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)

        request.httpBody = body

        let task = URLSession.shared.dataTask(with: request) { (data, response, error) in
            if let error = error {
                print("Error uploading: \(error)")
                return
            }
            
            DispatchQueue.main.async {
                LoaderManager.hide()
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

