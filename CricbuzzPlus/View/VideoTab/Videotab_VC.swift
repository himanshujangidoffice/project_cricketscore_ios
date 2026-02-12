//
//  Videotab_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 15/07/24.
//

import UIKit

class Videotab_VC: UIViewController {
    
    enum ExtertType {
        case TopExpert
        case AllExpert
    }
    
    enum TopExpert {
        case TossExpert
        case MatchExpert
    }
    
    @IBOutlet weak var viewLogin: UIView!
    @IBOutlet weak var viewProfile: UIView!
    
    //MARK: Outlet Section
    @IBOutlet weak var lbl_TossExpert: UILabel!
    @IBOutlet weak var lbl_MatchExpert: UILabel!
    
    @IBOutlet weak var viewTossMatch_Expert: UIView!
    @IBOutlet weak var viewTossExpert: UIView!
    @IBOutlet weak var viewMatchExpert: UIView!
    
    @IBOutlet weak var lbl_firstAccuracy: UILabel!
    @IBOutlet weak var view_firstAccuracy: UIView!
    @IBOutlet weak var lbl_fiurstAccuracyPercentage: UILabel!
    @IBOutlet weak var view_firstProfile: UIView!
    @IBOutlet weak var view_firstProfileInner: UIView!
    @IBOutlet weak var img_firstProfile: UIImageView!
    @IBOutlet weak var lbl_playerFirstName: UILabel!
    
    @IBOutlet weak var lblAllExpert: UILabel!
    @IBOutlet weak var lblTopExpert: UILabel!
    
    @IBOutlet weak var lbl_secondAccuracy: UILabel!
    @IBOutlet weak var view_secondAccuracy: UIView!
    @IBOutlet weak var lbl_secondAccuracyPercentage: UILabel!
    @IBOutlet weak var view_secondProfile: UIView!
    @IBOutlet weak var view_secondProfileInner: UIView!
    @IBOutlet weak var img_secondProfile: UIImageView!
    @IBOutlet weak var lbl_playerSecondName: UILabel!
    
    @IBOutlet weak var lbl_thirdAccuracy: UILabel!
    @IBOutlet weak var view_thirdAccuracy: UIView!
    @IBOutlet weak var lbl_thirdAccuracyPercentage: UILabel!
    @IBOutlet weak var view_thirdProfile: UIView!
    @IBOutlet weak var view_thirdProfileInner: UIView!
    @IBOutlet weak var img_thirdProfile: UIImageView!
    @IBOutlet weak var lbl_playerThirdName: UILabel!
    
    @IBOutlet weak var viewTitileSection: UIView!
    @IBOutlet weak var tblPlayerList: UITableView!
    @IBOutlet weak var viewTitleSelectionSaprater: UILabel!
    @IBOutlet weak var tblHeight: NSLayoutConstraint!
    
    @IBOutlet weak var viewTopExpertCard: UIView!
    @IBOutlet weak var bottomTopExpert: UILabel!
    @IBOutlet weak var bottomAllExpert: UILabel!
    
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_Point: UILabel!
    @IBOutlet weak var lbl_Accuracy: UILabel!
    
    var extertType: ExtertType = .TopExpert
    var topExpert: TopExpert = .TossExpert
    
    var pollModel : [PollModel] = []
    var voteGivenList : [VoteGiven] = []
    
    var topExpertsListModel: TopExpertsList_Model?
    var allExpertsListModel: AllExpertsList_Model?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        copyOnload()
    }
    
    func onloadUpdate() {
        //viewProfile.isHidden = true
        viewLogin.layer.cornerRadius = viewLogin.frame.height/2
        viewLogin.layer.borderWidth = 1.5
        viewLogin.layer.borderColor = UIColor.white.cgColor
        
        lblAllExpert.setRobotoFont(style: ._400, size: 13.5)
        lblTopExpert.setRobotoFont(style: ._400, size: 13.5)
        lbl_TossExpert.setRobotoFont(style: ._400, size: 13.5)
        lbl_MatchExpert.setRobotoFont(style: ._400, size: 13.5)
        
        lbl_UserName.setRobotoFont(style: ._500, size: 13.5)
        lbl_Point.setRobotoFont(style: ._500, size: 13.5)
        lbl_Accuracy.setRobotoFont(style: ._500, size: 13.5)
        
        lbl_playerFirstName.setRobotoFont(style: ._400, size: 12)
        lbl_playerSecondName.setRobotoFont(style: ._400, size: 12)
        lbl_playerThirdName.setRobotoFont(style: ._400, size: 12)
        
        lbl_firstAccuracy.setRobotoFont(style: ._400, size: 14)
        lbl_secondAccuracy.setRobotoFont(style: ._400, size: 14)
        lbl_thirdAccuracy.setRobotoFont(style: ._400, size: 14)
        
        lbl_fiurstAccuracyPercentage.setRobotoFont(style: ._400, size: 14)
        lbl_secondAccuracyPercentage.setRobotoFont(style: ._400, size: 14)
        lbl_thirdAccuracyPercentage.setRobotoFont(style: ._400, size: 14)
        
        lbl_fiurstAccuracyPercentage.setRobotoFont(style: ._400, size: 14)
        lbl_secondAccuracyPercentage.setRobotoFont(style: ._400, size: 14)
        lbl_thirdAccuracyPercentage.setRobotoFont(style: ._400, size: 14)
        
        
       
        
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
    
    @IBAction func actionTopExpert(_ sender: UIButton) {
        extertType = .TopExpert
        updateState()
    }
    
    @IBAction func actionAllExpert(_ sender: UIButton) {
        extertType = .AllExpert
        updateState()
    }
    
    @IBAction func actionTossExpert(_ sender: UIButton) {
        topExpert = .TossExpert
        updateState()
    }
    
    @IBAction func actionMatchExpert(_ sender: UIButton) {
        topExpert = .MatchExpert
        updateState()
    }
    
    
}

extension Videotab_VC {
    
    func copyOnload() {
        self.navigationController?.isNavigationBarHidden = true
        updateScreen()
    }
}








extension Videotab_VC {
    
    func updateScreen() {
        viewTossMatch_Expert.layer.cornerRadius = 5
        viewTossMatch_Expert.layer.borderWidth = 2
        viewTossMatch_Expert.layer.borderColor = UIColor(named: "primaryColor_4EAB86")?.cgColor
        
        viewTossExpert.layer.cornerRadius = 5
        viewMatchExpert.layer.cornerRadius = 5
        
        updateView()
    }
    
    func updateState() {
        switch topExpert {
            
        case .TossExpert:
            viewTossExpert.backgroundColor = UIColor(named: "primaryColor_4EAB86")!
            viewMatchExpert.backgroundColor = UIColor.clear
            
            lbl_TossExpert.textColor = UIColor.white
            lbl_MatchExpert.textColor = UIColor.black
            tblPlayerList.reloadData()
            
            let data = topExpertsListModel?.data.tossList ?? []
            
            if(data.count > 1) {
                if let url = URL(string: data[1].profilepicture?.value ?? "") {
                    img_firstProfile.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
                }
                lbl_playerFirstName.text = data[1].name?.value
                lbl_firstAccuracy.text = "\(data[1].points)"
                lbl_fiurstAccuracyPercentage.text = "\(data[1].predicationPrecentMatch)%"
            }
            
            if(data.count > 0) {
                if let url = URL(string: data[0].profilepicture?.value ?? "") {
                    img_secondProfile.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
                }
                lbl_playerSecondName.text = data[0].name?.value
                lbl_secondAccuracy.text = "\(data[0].points)"
                lbl_secondAccuracyPercentage.text = "\(data[0].predicationPrecentMatch)%"
            }
            
            if(data.count > 2) {
                if let url = URL(string: data[2].profilepicture?.value ?? "") {
                    img_thirdProfile.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
                }
                lbl_playerThirdName.text = data[2].name?.value
                lbl_thirdAccuracy.text = "\(data[2].points)"
                lbl_thirdAccuracyPercentage.text = "\(data[2].predicationPrecentMatch)%"
            }
        case .MatchExpert:
            viewTossExpert.backgroundColor = UIColor.clear
            viewMatchExpert.backgroundColor = UIColor(named: "primaryColor_4EAB86")!
            lbl_TossExpert.textColor = UIColor.black
            lbl_MatchExpert.textColor = UIColor.white
            tblPlayerList.reloadData()
            
            let data = topExpertsListModel?.data.matchList ?? []
            
            if(data.count > 1) {
                if let url = URL(string: data[1].profilepicture?.value ?? "") {
                    img_firstProfile.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
                }
                lbl_playerFirstName.text = data[1].name?.value
                lbl_firstAccuracy.text = "\(data[1].points)"
                lbl_fiurstAccuracyPercentage.text = "\(data[1].predicationPrecentMatch)%"
            }
            
            if(data.count > 0) {
                if let url = URL(string: data[0].profilepicture?.value ?? "") {
                    img_secondProfile.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
                }
                lbl_playerSecondName.text = data[0].name?.value
                lbl_secondAccuracy.text = "\(data[0].points)"
                lbl_secondAccuracyPercentage.text = "\(data[0].predicationPrecentMatch)%"
            }
            
            if(data.count > 2) {
                if let url = URL(string: data[2].profilepicture?.value ?? "") {
                    img_thirdProfile.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
                }
                lbl_playerThirdName.text = data[2].name?.value
                lbl_thirdAccuracy.text = "\(data[2].points)"
                lbl_thirdAccuracyPercentage.text = "\(data[2].predicationPrecentMatch)%"
            }
        }
        
        switch extertType {
        case .TopExpert:
            lbl_UserName.textColor = UIColor.white
            lbl_Point.textColor = UIColor.white
            lbl_Accuracy.textColor = UIColor.white
            
            
            viewTitleSelectionSaprater.isHidden = true
            viewTopExpertCard.isHidden = false
            viewTitileSection.backgroundColor = UIColor(named: "primaryColor_4EAB86")!
            
            bottomTopExpert.backgroundColor = UIColor(named: "white_FFFFFF")
            lblTopExpert.textColor = UIColor(named: "white_FFFFFF")
            
            bottomAllExpert.backgroundColor = UIColor.clear
            lblAllExpert.textColor = UIColor(named: "96F2E3")
            
            TopExpertsList()
        case .AllExpert:
            lbl_UserName.textColor = UIColor.black
            lbl_Point.textColor = UIColor.black
            lbl_Accuracy.textColor = UIColor.black
            
            viewTitleSelectionSaprater.isHidden = false
            viewTopExpertCard.isHidden = true
            viewTitileSection.backgroundColor = UIColor.clear
            
            bottomTopExpert.backgroundColor = UIColor.clear
            lblTopExpert.textColor = UIColor(named: "96F2E3")
            
            bottomAllExpert.backgroundColor = UIColor(named: "white_FFFFFF")
            lblAllExpert.textColor = UIColor(named: "white_FFFFFF")
            
            AllExpertsList()
        }
    }
    
    func updateView() {
        updateState()
        
        view_firstAccuracy.layer.cornerRadius = view_firstAccuracy.frame.height/2
        view_firstProfile.layer.cornerRadius = view_firstProfile.frame.height/2
        view_firstProfileInner.layer.cornerRadius = view_firstProfileInner.frame.height/2
        view_firstProfileInner.clipsToBounds = true
        view_firstProfileInner.layer.borderWidth = 2
        view_firstProfileInner.layer.borderColor = UIColor(named: "primaryColor_4EAB86")?.cgColor
        
        view_secondAccuracy.layer.cornerRadius = view_secondAccuracy.frame.height/2
        view_secondProfile.layer.cornerRadius = view_secondProfile.frame.height/2
        view_secondProfileInner.layer.cornerRadius = view_secondProfileInner.frame.height/2
        view_secondProfileInner.clipsToBounds = true
        view_secondProfileInner.layer.borderWidth = 2
        view_secondProfileInner.layer.borderColor = UIColor(named: "primaryColor_4EAB86")?.cgColor
        
        view_thirdAccuracy.layer.cornerRadius = view_thirdAccuracy.frame.height/2
        view_thirdProfile.layer.cornerRadius = view_thirdProfile.frame.height/2
        view_thirdProfileInner.layer.cornerRadius = view_thirdProfileInner.frame.height/2
        view_thirdProfileInner.clipsToBounds = true
        view_thirdProfileInner.layer.borderWidth = 2
        view_thirdProfileInner.layer.borderColor = UIColor(named: "primaryColor_4EAB86")?.cgColor
        
        viewTitileSection.layer.maskedCorners = [.layerMaxXMinYCorner,.layerMinXMinYCorner]
        viewTitileSection.clipsToBounds = true
        viewTitileSection.layer.cornerRadius = 15
        
        tblPlayerList.delegate = self
        tblPlayerList.dataSource = self
        
        tblPlayerList.register(UINib(nibName: "ExpertPlayerCell_TVC", bundle: nil), forCellReuseIdentifier: "ExpertPlayerCell_TVC")
    }
    
    func getCurrentDate() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd/MM/yyyy HH:mm:ss"
        return dateFormatter.string(from: Date())
    }
    
}


extension Videotab_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch extertType {
        case .TopExpert:
            switch topExpert {
            case .TossExpert:
                DispatchQueue.main.async {
                    self.tblHeight.constant = CGFloat(((self.topExpertsListModel?.data.tossList.count ?? 0) - 3) * 60)
                }
                
                
                return (self.topExpertsListModel?.data.tossList.count ?? 0) - 3
            case .MatchExpert:
                DispatchQueue.main.async {
                    self.tblHeight.constant = CGFloat(((self.topExpertsListModel?.data.matchList.count ?? 0) - 3) * 60)
                }
                
                
                return (self.topExpertsListModel?.data.matchList.count ?? 0) - 3
            }
        case .AllExpert:
            DispatchQueue.main.async {
                self.tblHeight.constant = CGFloat((self.allExpertsListModel?.data.count ?? 0) * 60)
            }
            
            return (self.allExpertsListModel?.data.count ?? 0)
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExpertPlayerCell_TVC") as! ExpertPlayerCell_TVC
        cell.updateCell()
        switch extertType {
        case .TopExpert:
            switch topExpert {
            case .TossExpert:
                cell.lbl_PalyerName.text = self.topExpertsListModel?.data.tossList[indexPath.row + 3].name?.value ?? ""
                cell.lbl_Accuracy.text = "\(self.topExpertsListModel?.data.tossList[indexPath.row + 3].predicationPrecenttoss ?? 0)%"
                cell.lbl_Points.text = "\(self.topExpertsListModel?.data.tossList[indexPath.row + 3].points ?? 0)"
            case .MatchExpert:
                cell.lbl_PalyerName.text = self.topExpertsListModel?.data.matchList[indexPath.row + 3].name?.value ?? ""
                cell.lbl_Accuracy.text = "\(self.topExpertsListModel?.data.matchList[indexPath.row + 3].predicationPrecentMatch ?? 0)%"
                cell.lbl_Points.text = "\(self.topExpertsListModel?.data.matchList[indexPath.row + 3].points ?? 0)"
            }
        case .AllExpert:
            cell.lbl_PalyerName.text = self.allExpertsListModel?.data[indexPath.row].name?.value ?? ""
            cell.lbl_Accuracy.text = "\(self.allExpertsListModel?.data[indexPath.row].predicationPrecent ?? 0)%"
            cell.lbl_Points.text = "\(self.allExpertsListModel?.data[indexPath.row].points ?? 0)"
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        switch extertType {
        case .TopExpert:
            switch topExpert {
            case .TossExpert:
                let id = self.topExpertsListModel?.data.tossList[indexPath.row + 3].id ?? 0
                //                let vc = self.storyboard?.instantiateViewController(withIdentifier: "ExpertPlayerDetailScreen_VC") as! ExpertPlayerDetailScreen_VC
                //                vc.userID = "\(id)"
                //                self.navigationController?.pushViewController(vc, animated: true)
            case .MatchExpert:
                let id = self.topExpertsListModel?.data.matchList[indexPath.row + 3].id ?? 0
                //                let vc = self.storyboard?.instantiateViewController(withIdentifier: "ExpertPlayerDetailScreen_VC") as! ExpertPlayerDetailScreen_VC
                //                vc.userID = "\(id)"
                //                self.navigationController?.pushViewController(vc, animated: true)
            }
        case .AllExpert:
            let id = self.allExpertsListModel?.data[indexPath.row].id ?? 0
            //let vc = self.storyboard?.instantiateViewController(withIdentifier: "ExpertPlayerDetailScreen_VC") as! ExpertPlayerDetailScreen_VC
            //vc.userID = "\(id)"
            //self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
}


extension Videotab_VC {
    
    func TopExpertsList() {
        let urlStr = UrlConstant().topExpertsURl
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                self.topExpertsListModel = try! JSONDecoder().decode(TopExpertsList_Model.self, from: data!)
                DispatchQueue.main.async {
                    self.tblPlayerList.reloadData()
                    //self.updateState()
                }
            }else{
                print("Error")
            }
        })
    }
    
    func AllExpertsList() {
        let urlStr = UrlConstant().allExpertsURl + "1"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                self.allExpertsListModel = try! JSONDecoder().decode(AllExpertsList_Model.self, from: data!)
                DispatchQueue.main.async {
                    self.tblPlayerList.reloadData()
                    //self.updateState()
                }
            }else{
                print("Error")
            }
        })
    }
    
    
}
