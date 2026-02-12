//
//  VenuesDetal_InfoScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 29/08/24.
//

import UIKit

class VenuesDetal_InfoScreen_VC: UIViewController {

    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var viewFacts: UIView!
    
    @IBOutlet weak var lbl_Capacity: UILabel!
    @IBOutlet weak var lbl_KnownAs: UILabel!
    @IBOutlet weak var lbl_Ends: UILabel!
    @IBOutlet weak var lbl_Location: UILabel!
    @IBOutlet weak var lbl_TimeZone: UILabel!
    @IBOutlet weak var lbl_FloodLights: UILabel!
    
    @IBOutlet weak var lbl_Profile: UILabel!
    @IBOutlet weak var viewProfile: UIView!
    
    var venueId = ""
    var venueMatchesInfoModel: VenueMatchesInfoModel?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewFacts.layer.shadowColor = UIColor.gray.cgColor
        viewFacts.layer.shadowOffset = .zero
        viewFacts.layer.shadowRadius = 2
        viewFacts.layer.shadowOpacity = 0.5
        
        viewProfile.layer.shadowColor = UIColor.gray.cgColor
        viewProfile.layer.shadowOffset = .zero
        viewProfile.layer.shadowRadius = 2
        viewProfile.layer.shadowOpacity = 0.5
        
        
        venueDetailAPI()
    }
    
}


extension VenuesDetal_InfoScreen_VC {
    
    func venueDetailAPI() {
        let urlStr = UrlConstant().venueURL + "\(venueId)"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.venueMatchesInfoModel = try! JSONDecoder().decode(VenueMatchesInfoModel.self, from: data!)
                    DispatchQueue.main.async {
                        let imageId_A = Int64(Double("\(self.venueMatchesInfoModel?.imageID?.value ?? "")") ?? 0)
                        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
                            self.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        
                        
                        self.lbl_Capacity.text = "\(self.venueMatchesInfoModel?.capacity?.value ?? "")"
                        self.lbl_KnownAs.text = "\(self.venueMatchesInfoModel?.knownAs?.value ?? "")"
                        self.lbl_Ends.text = "\(self.venueMatchesInfoModel?.ends?.value ?? "")"
                        self.lbl_Location.text = "\(self.venueMatchesInfoModel?.city?.value ?? ""),\(self.venueMatchesInfoModel?.country?.value ?? "")"
                        self.lbl_TimeZone.text = "\(self.venueMatchesInfoModel?.timezone?.value ?? "")"
                        self.lbl_FloodLights.text = "\(self.venueMatchesInfoModel?.floodlights?.value ?? "")"
                        
                        self.lbl_Profile.text = "\(self.venueMatchesInfoModel?.profile?.value ?? "N.A.")"
                    }
                }catch{
                    DispatchQueue.main.async {
                        print("\(error)")
                        self.showToast(message: "\(error)")
                    }
                }
            }else{
                print("Fail")
                DispatchQueue.main.async {
                    self.showToast(message: "\(message)")
                }
            }
        }
    }
}



