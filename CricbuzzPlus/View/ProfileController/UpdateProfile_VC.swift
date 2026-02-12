//
//  UpdateProfile_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 29/06/24.
//

import UIKit

class UpdateProfile_VC: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    @IBOutlet weak var viewLogOut: UIView!
    
    @IBOutlet weak var viewEditName: UIView!
    @IBOutlet weak var nameTitle: UILabel!
    @IBOutlet weak var txtName: UITextField!
    @IBOutlet weak var btnNameChange: UIButton!
    
    @IBOutlet weak var viewEditEmail: UIView!
    @IBOutlet weak var emailTitle: UILabel!
    @IBOutlet weak var txtEmail: UITextField!
    
    @IBOutlet weak var viewEditMobileNumber: UIView!
    @IBOutlet weak var editMobileTitle: UILabel!
    @IBOutlet weak var txtMobileNumber: UITextField!
    
    @IBOutlet weak var lblMobileNumber: UILabel!
    @IBOutlet weak var btnAddMore: UIButton!
    @IBOutlet weak var lblDetail: UILabel!
    
    @IBOutlet weak var btnEmailChange: UIButton!
    
    @IBOutlet weak var viewUpdateButton: UIView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var imgProfile: UIImageView!
    
    var userName = ""
    var email_2 = ""
    var phone_2 = ""
    
    var selectedImage: UIImage?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateScreen()
        imgProfile.layer.cornerRadius = 52
        
        txtName.text = userName
        txtEmail.text = email_2
        txtMobileNumber.text = phone_2
        
        viewEditMobileNumber.isHidden = true
    }
    
    @IBAction func actionEditProfile(_ sender: UIButton) {
        presentImagePickerOptions(on: self)
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionAddMobileNumber(_ sender: UIButton) {
        viewEditMobileNumber.isHidden = !viewEditMobileNumber.isHidden
    }
    
    
    @IBAction func actionDelete(_ sender: UIButton) {
        let alert = UIAlertController(title: "Delete", message: "Are you sure you want to delete your account.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .default,handler: { value in
            
        }))
        
        alert.addAction(UIAlertAction(title: "Delete", style: .cancel,handler: { value in
            self.deleteApiURL()
        }))
        self.present(alert, animated: true)
    }
    
    @IBAction func actionUpdate(_ sender: UIButton) {
        let name = txtName.text ?? ""
        let email = txtEmail.text ?? ""
        let mobile = txtMobileNumber.text ?? ""
        
        updateProfile(name: name, email2: email, mobile2: mobile, image: selectedImage) { result in
            DispatchQueue.main.async {
                switch result {
                case .success:
                    let alert = UIAlertController(title: "Success", message: "Profile updated successfully.", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default,handler: {_ in 
                        DispatchQueue.main.async {
                            self.navigationController?.popViewController(animated: true)
                        }
                    }))
                    self.present(alert, animated: true)
                case .failure(let error):
                    let alert = UIAlertController(title: "Error", message: error.localizedDescription, preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    self.present(alert, animated: true)
                }
            }
        }
    }
    
    
    func updateScreen() {
        viewLogOut.layer.cornerRadius = viewLogOut.layer.frame.height/2
        lblTitle.setRobotoFont(style: ._500, size: 20)
        btnNameChange.titleLabel?.setRobotoFont(style: ._500, size: 12)
        
        nameTitle.setRobotoFont(style: ._400, size: 12)
        viewEditName.layer.cornerRadius = 10
        viewEditName.layer.borderWidth = 1
        viewEditName.layer.borderColor = UIColor(named: "CFCFCF")?.cgColor
        txtName.attributedPlaceholder = NSAttributedString(
            string: "Enter Name",
            attributes: [
                .foregroundColor: UIColor(named: "1D1E20")!,
                .font: UIFont(name: "Roboto-Medium", size: 12)!
            ]
        )
        
        
        
        emailTitle.setRobotoFont(style: ._400, size: 12)
        viewEditEmail.layer.cornerRadius = 10
        viewEditEmail.layer.borderWidth = 1
        viewEditEmail.layer.borderColor = UIColor(named: "CFCFCF")?.cgColor
        txtEmail.attributedPlaceholder = NSAttributedString(
            string: "Enter Email",
            attributes: [
                .foregroundColor: UIColor(named: "1D1E20")!,
                .font: UIFont(name: "Roboto-Medium", size: 12)!
            ]
        )
        
        
        editMobileTitle.setRobotoFont(style: ._400, size: 12)
        viewEditMobileNumber.layer.cornerRadius = 10
        viewEditMobileNumber.layer.borderWidth = 1
        viewEditMobileNumber.layer.borderColor = UIColor(named: "CFCFCF")?.cgColor
        txtMobileNumber.attributedPlaceholder = NSAttributedString(
            string: "Enter Email",
            attributes: [
                .foregroundColor: UIColor(named: "1D1E20")!,
                .font: UIFont(name: "Roboto-Medium", size: 12)!
            ]
        )
        
        lblMobileNumber.setRobotoFont(style: ._400, size: 12)
        btnAddMore.titleLabel?.setRobotoFont(style: ._500, size: 12)
        lblDetail.setRobotoFont(style: ._400, size: 12)
        
        viewUpdateButton.layer.cornerRadius = viewUpdateButton.frame.height/2
        viewUpdateButton.layer.shadowRadius = 2
        viewUpdateButton.layer.shadowOpacity = 0.5
        viewUpdateButton.layer.shadowOffset = .zero
        viewUpdateButton.layer.shadowColor = UIColor.gray.cgColor
    }
    
}


extension UpdateProfile_VC {
    
    func deleteApiURL() {
        let urlStr = UrlConstant().userDeleteURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                DispatchQueue.main.async {
                    
                    let alert = UIAlertController(title: "Alert", message: "We have successfully processed the deletion of your account.", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "Ok", style: .cancel,handler: { value in
                        let story = UIStoryboard(name: "Authentication", bundle: nil)
                        let vc = story.instantiateViewController(withIdentifier: "LoginScreen_VC") as! LoginScreen_VC
                        self.navigationController?.pushViewController(vc, animated: true)
                    }))
                    self.present(alert, animated: true)
                    
                    
                }
            }else{
                print("Error")
            }
        })
    }
    
}


//MARK: Profile pic Open
extension UpdateProfile_VC {
    
    func presentImagePickerOptions(on viewController: UIViewController) {
        let alert = UIAlertController(title: "Select Image", message: nil, preferredStyle: .actionSheet)
        
        alert.addAction(UIAlertAction(title: "Camera", style: .default, handler: { _ in
            self.openImagePicker(sourceType: .camera, on: viewController)
        }))
        
        alert.addAction(UIAlertAction(title: "Gallery", style: .default, handler: { _ in
            self.openImagePicker(sourceType: .photoLibrary, on: viewController)
        }))
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        viewController.present(alert, animated: true, completion: nil)
    }
    
    func openImagePicker(sourceType: UIImagePickerController.SourceType, on viewController: UIViewController) {
        guard UIImagePickerController.isSourceTypeAvailable(sourceType) else { return }
        
        let picker = UIImagePickerController()
        picker.sourceType = sourceType
        picker.delegate = self
        picker.allowsEditing = true
        present(picker, animated: true)
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        picker.dismiss(animated: true)
        
        if let editedImage = info[.editedImage] as? UIImage {
            selectedImage = editedImage
            imgProfile.image = editedImage
        } else if let originalImage = info[.originalImage] as? UIImage {
            selectedImage = originalImage
            imgProfile.image = originalImage
        }
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
    
}

//MARK: Profile Update Code
extension UpdateProfile_VC {
    
    func updateProfile(name: String, email2: String, mobile2: String, image: UIImage?, completion: @escaping (Result<Data, Error>) -> Void) {
        guard let url = URL(string: "\(UrlConstant().updateprofileURL)") else {
            print("❌ Invalid URL: \(UrlConstant().updateprofileURL)")
            return
        }
        
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let boundary = "Boundary-\(UUID().uuidString)"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        let token = "\(UserDefaultsManager.shared.accessToken ?? "")"
        print("Authorization - \(token)")
        request.setValue(token, forHTTPHeaderField: "Authorization")
        
        
        var body = Data()
        
        // Append form fields
        body.append("--\(boundary)\r\n")
        body.append("Content-Disposition: form-data; name=\"name\"\r\n\r\n")
        body.append("\(name)\r\n")
        
        body.append("--\(boundary)\r\n")
        body.append("Content-Disposition: form-data; name=\"email2\"\r\n\r\n")
        body.append("\(email2)\r\n")
        
        body.append("--\(boundary)\r\n")
        body.append("Content-Disposition: form-data; name=\"mobile2\"\r\n\r\n")
        body.append("\(mobile2)\r\n")
        
        // Append image if available
        if let image = image, let imageData = image.jpegData(compressionQuality: 0.8) {
            body.append("--\(boundary)\r\n")
            body.append("Content-Disposition: form-data; name=\"profilepicture\"; filename=\"profile.jpg\"\r\n")
            body.append("Content-Type: image/jpeg\r\n\r\n")
            body.append(imageData)
            body.append("\r\n")
        }

        // End boundary
        body.append("--\(boundary)--\r\n")
        request.httpBody = body
        
        // Debug log
        print("📤 Sending to: \(url)")
        print("📝 name: \(name), email2: \(email2), mobile2: \(mobile2), image included: \(image != nil)")

        URLSession.shared.dataTask(with: request) { data, response, error in
            print("📡 Response received")
            DispatchQueue.main.async {
                LoaderManager.hide() // Replace with your loader logic
            }

            if let error = error {
                print("❌ Error: \(error.localizedDescription)")
                completion(.failure(error))
                return
            }

            if let httpResponse = response as? HTTPURLResponse {
                print("✅ Status Code: \(httpResponse.statusCode)")
            }

            if let data = data {
                let responseStr = String(data: data, encoding: .utf8) ?? "nil"
                print("📦 Response Body: \(responseStr)")
                completion(.success(data))
            } else {
                print("⚠️ No data received")
                completion(.success(Data()))
            }
        }.resume()
    }

    
}


extension Data {
    mutating func append(_ string: String) {
        if let data = string.data(using: .utf8) {
            append(data)
        }
    }
}


class LoaderManager {
    private static var loaderView: UIView?

    static func show() {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else { return }
        
        // Prevent multiple loaders
        if loaderView != nil { return }

        let overlay = UIView(frame: window.bounds)
        overlay.backgroundColor = UIColor.black.withAlphaComponent(0.4)

        let indicatorContainer = UIView()
        indicatorContainer.backgroundColor = UIColor.white
        indicatorContainer.layer.cornerRadius = 10
        indicatorContainer.translatesAutoresizingMaskIntoConstraints = false
        overlay.addSubview(indicatorContainer)

        let activityIndicator = UIActivityIndicatorView(style: .large)
        activityIndicator.color = .black
        activityIndicator.startAnimating()
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        indicatorContainer.addSubview(activityIndicator)

        // Layout constraints
        NSLayoutConstraint.activate([
            indicatorContainer.centerXAnchor.constraint(equalTo: overlay.centerXAnchor),
            indicatorContainer.centerYAnchor.constraint(equalTo: overlay.centerYAnchor),
            indicatorContainer.widthAnchor.constraint(equalToConstant: 100),
            indicatorContainer.heightAnchor.constraint(equalToConstant: 100),

            activityIndicator.centerXAnchor.constraint(equalTo: indicatorContainer.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: indicatorContainer.centerYAnchor)
        ])

        window.addSubview(overlay)
        loaderView = overlay
    }

    static func hide() {
        loaderView?.removeFromSuperview()
        loaderView = nil
    }
}
