//
//  Moretab_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 15/07/24.
//

import UIKit

class Moretab_VC: UIViewController {

    @IBOutlet weak var viewLogin: UIView!
    @IBOutlet weak var viewProfile: UIView!
        
    @IBOutlet var viewList: [UIView]!
    @IBOutlet var lbaelList: [UILabel]!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
    }
    
    func onloadUpdate() {
        //viewProfile.isHidden = true
        
        
        for item in lbaelList {
            item.setRobotoFont(style: ._400, size: 18)
        }
        
        for item in viewList {
            item.layer.shadowColor = UIColor(named: "757575")?.cgColor
            item.layer.shadowOpacity = 0.2
            item.layer.shadowOffset = .zero
            item.layer.shadowRadius = 0.5
        }
        
        viewLogin.layer.cornerRadius = viewLogin.frame.height/2
        viewLogin.layer.borderWidth = 1.5
        viewLogin.layer.borderColor = UIColor.white.cgColor
    }
    

    @IBAction func actionProfile(_ sender: UIButton) {
        let isLoggedIn = UserDefaultsManager.shared.isLoggedIn
        print(isLoggedIn)
        if(isLoggedIn == true) {
            let story = UIStoryboard(name: "ProfileStory", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "ProfileScreen_VC") as! ProfileScreen_VC
            self.navigationController?.pushViewController(vc, animated: true)
        }else{
            let story = UIStoryboard(name: "Authentication", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "LoginScreen_VC") as! LoginScreen_VC
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    @IBAction func actionLogin(_ sender: UIButton) {
    }
    
    @IBAction func actionProfile_Tab(_ sender: UIButton) {
        let isLoggedIn = UserDefaultsManager.shared.isLoggedIn
        print(isLoggedIn)
        if(isLoggedIn == true) {
            let story = UIStoryboard(name: "ProfileStory", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "ProfileScreen_VC") as! ProfileScreen_VC
            self.navigationController?.pushViewController(vc, animated: true)
        }else{
            let story = UIStoryboard(name: "Authentication", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "LoginScreen_VC") as! LoginScreen_VC
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    @IBAction func actionBrowseSeries_Tab(_ sender: UIButton) {
        let story = UIStoryboard(name: "BrowseSeries", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "BrowseSeries_MainScreen_VC") as! BrowseSeries_MainScreen_VC
        vc.browseSeriesName = "Browse Series"
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionBrowseTeams_Tab(_ sender: UIButton) {
        let story = UIStoryboard(name: "BrowseTeams", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "BrowseTeam_MainScreen_VC") as! BrowseTeam_MainScreen_VC
        vc.teamName = "Browse Teams"
        self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    @IBAction func actionBrowsePlayer_Tab(_ sender: UIButton) {
        let story = UIStoryboard(name: "BrowsePlayer", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "BrowsePlayerScreen_VC") as! BrowsePlayerScreen_VC
        vc.browsePlayer = "Browse Player"
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionSchedule_Tab(_ sender: UIButton) {
        let story = UIStoryboard(name: "ScheduleScreen", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "ScheduleMatch_MainScreen_VC") as! ScheduleMatch_MainScreen_VC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionArchives_Tab(_ sender: UIButton) {
        let story = UIStoryboard(name: "ArchivesDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "ArchivesDetail_MainScreen_VC") as! ArchivesDetail_MainScreen_VC
        self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
    @IBAction func actionPhotos_Tab(_ sender: UIButton) {
        let story = UIStoryboard(name: "ArchivesDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "PhotoGalleriesScreen_VCViewController") as! PhotoGalleriesScreen_VCViewController
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionQuotes_Tab(_ sender: UIButton) {
        let story = UIStoryboard(name: "ArchivesDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "QuotesScreen_VC") as! QuotesScreen_VC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionICCMensRanking_Tab(_ sender: UIButton) {
        let story = UIStoryboard(name: "RankingStory", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "RankingScreen_VC") as! RankingScreen_VC
        vc.titleValue = "ICC Men's Ranking"
        vc.isManStatus = true
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionICCWomensRanking_Tab(_ sender: UIButton) {
        let story = UIStoryboard(name: "RankingStory", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "RankingScreen_VC") as! RankingScreen_VC
        vc.titleValue = "ICC Women's Ranking"
        vc.isManStatus = false
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionRecordes_Tab(_ sender: UIButton) {
       
    }
    
    @IBAction func actionReferandEarn_Tab(_ sender: UIButton) {
        let isLoggedIn = UserDefaultsManager.shared.isLoggedIn
        print(isLoggedIn)
        if(isLoggedIn == true) {
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "ReferEarnScreen_VC") as! ReferEarnScreen_VC
            self.navigationController?.pushViewController(vc, animated: true)
        }else{
            showAlert(msg: "Please login first to get Refer Code.")
        }
    }
    
    @IBAction func actionShareApp_Tab(_ sender: UIButton) {
       
    }
   
    @IBAction func actionRateUs_Tab(_ sender: UIButton) {
       
    }
    
    @IBAction func actionSettings_Tab(_ sender: UIButton) {
       
    }
    
    @IBAction func actionAboutUs_Tab(_ sender: UIButton) {
       
    }
    
    @IBAction func actionTermCondition_Tab(_ sender: UIButton) {
       
    }
    
    @IBAction func actionPrivacyPolicy_Tab(_ sender: UIButton) {
       
    }
    
    @IBAction func actionContactUs_Tab(_ sender: UIButton) {
       
    }
    
}
