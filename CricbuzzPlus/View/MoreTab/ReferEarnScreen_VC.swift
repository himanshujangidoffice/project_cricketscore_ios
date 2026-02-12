//
//  ReferEarnScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 14/04/25.
//

import UIKit

class ReferEarnScreen_VC: UIViewController {
    
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblReferEarnDetail: UILabel!
    @IBOutlet weak var lblYourReferCode: UILabel!
    @IBOutlet weak var lblReferCode: UILabel!
    @IBOutlet weak var lblReferAFriends_btn: UILabel!
    @IBOutlet weak var viewCard: UIView!
    @IBOutlet weak var lbl_IntroductionDetail: UILabel!
    
    
    
    var userDataModel: UserDataModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        getUserDetail()
        
        lblTitle.setRobotoFont(style: ._500, size: 20)
        lblReferEarnDetail.setRobotoFont(style: ._700, size: 14)
        
        lblYourReferCode.setRobotoFont(style: ._400, size: 10)
        lblReferCode.setRobotoFont(style: ._700, size: 18)
        
        lblReferAFriends_btn.setRobotoFont(style: ._500, size: 14)
        viewCard.layer.cornerRadius = 5
        
        lbl_IntroductionDetail.setRobotoFont(style: ._400, size: 14)
        lbl_IntroductionDetail.text = "\n🌟 Introducing Our Refer & Earn Program! 🌟 \n\nCricbuzz Plus Live Line Want to spread the word and earn rewards at the same time? Our Refer & Earn program is here to make that happen! Invite your friends, family, and colleagues to join the Hero Live Line family, and both you and your referrals can enjoy exclusive benefits. \n\nHow It Works:\n\n 🔗 Refer, Share, Earn! 🔗 \n\n1. Refer: Share your unique referral link with friends and family. You can find this link in your application more features. \n\n2.Share: Once your friends click on the link shared by you and install the application. \n\n3. Earn: When your referrals/friend make a signup using your link, you earn 20 Point in rewards! The more referrals who install & signup, the more you earn.\n\n"
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionCopyCode(_ sender: UIButton) {
        let referralLink = userDataModel?.data?.referID?.value ?? ""
        print("Code - \(referralLink)")
        copyToClipboard(text: referralLink)
        
        // Optional: Show a toast or alert
        let alert = UIAlertController(title: nil, message: "Referral link copied!", preferredStyle: .alert)
        UIApplication.shared.keyWindow?.rootViewController?.present(alert, animated: true)
        
        // Dismiss after 1 second
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            alert.dismiss(animated: true)
        }
    }
    
    func copyToClipboard(text: String) {
        UIPasteboard.general.string = text
        print("📋 Copied to clipboard: \(text)")
    }
    
    
    
    @IBAction func actionReferCode(_ sender: UIButton) {
        let code = userDataModel?.data?.referID?.value ?? ""
        shareReferCode(code)
    }
    
    func shareReferCode(_ code: String) {
        let appLink = "https://cricbuzzplus.com/download"
        let message = "Use my referral code *\(code)* and join Cricbuzz Plus! \(appLink)"
        
        let activityVC = UIActivityViewController(activityItems: [message], applicationActivities: nil)
        
        // For iPad support
        if let popoverController = activityVC.popoverPresentationController {
            popoverController.sourceView = self.view
            popoverController.sourceRect = CGRect(x: self.view.bounds.midX,
                                                  y: self.view.bounds.midY,
                                                  width: 0,
                                                  height: 0)
            popoverController.permittedArrowDirections = []
        }
        
        self.present(activityVC, animated: true, completion: nil)
    }
    
    func getUserDetail() {
        let urlStr = UrlConstant().getUserURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                self.userDataModel = try! JSONDecoder().decode(UserDataModel.self, from: data!)
                DispatchQueue.main.async {
                    self.lblReferCode.text = "\(self.userDataModel?.data?.referID?.value ?? "-")"
                }
            }else{
                print("Error")
            }
        })
    }
}

