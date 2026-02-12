//
//  ProfileScreen_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 29/06/24.
//

import UIKit

class ProfileScreen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    enum UserDataType {
        case TossPredict
        case MatchPredict
        case LeaderBoard
    }
    
    enum LeaderboardType {
        case TossWinner
        case MatchWinner
    }
    
    var TossWinner_list:[String] = [
        "Silver Zone => 5 Toss Pass = 1000/-)",
        "Gold Zone => 7 Toss Pass = 1500/-)",
        "Platinum Zone => 10 Toss Pass = 2500/-)",
        "Diamond Zone => 15 Toss Pass = 5000/-)",
    ]
    
    var MatchWinner_list:[String] = [
        "Silver Zone => 5 Match Pass = 1000/-)",
        "Gold Zone => 7 Match Pass = 1500/-)",
        "Platinum Zone => 10 Match Pass = 2500/-)",
        "Diamond Zone => 15 Match Pass = 5000/-)",
    ]

    @IBOutlet weak var lblTitle: UILabel!
    
    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var viewLogOut: UIView!
    @IBOutlet weak var viewProfile: UIView!
    @IBOutlet weak var viewInnerProfile: UIView!
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var viewEdit: UIView!
    
    @IBOutlet weak var lbl_UserName: UILabel!
    @IBOutlet weak var lbl_Points: UILabel!
    @IBOutlet weak var lbl_TotalPoints: UILabel!
    @IBOutlet weak var lbl_Zone_1_Match: UILabel!
    @IBOutlet weak var lbl_Zone_1_Toss: UILabel!
    @IBOutlet weak var tbl_DataList: UITableView!
    
    
    @IBOutlet weak var lbl_TossPredictBottom: UILabel!
    @IBOutlet weak var lbl_MatchPredictBottom: UILabel!
    @IBOutlet weak var lbl_LeaderboardPredictBottom: UILabel!
    
    @IBOutlet weak var viewLeaderBoradInner: UIView!
    @IBOutlet weak var viewLeaderBorad: UIView!
    @IBOutlet weak var viewTossWinner_LeaderBoard: UIView!
    @IBOutlet weak var lbl_TossWinner_LeaderBoard: UILabel!
    @IBOutlet weak var viewMatchWinner_LeaderBoard: UIView!
    @IBOutlet weak var lbl_MatchWinner_LeaderBoard: UILabel!
    
    @IBOutlet weak var viewTotalAmount: UIView!
    @IBOutlet weak var viewReferEarn: UIView!
    
    
    var userDataModel: UserDataModel?
    var fatchAllPollsModel: FatchAllPollsModel?
    var tossPredictList: [DataFatchAllPolls] = []
    var matchPredictList: [DataFatchAllPolls] = []
    
    var userDataType: UserDataType = .TossPredict
    var leaderboardType: LeaderboardType = .TossWinner
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblTitle.setRobotoFont(style: ._500, size: 20)
        viewTotalAmount.layer.cornerRadius = 10
        viewReferEarn.layer.cornerRadius = 10
    }
    override func viewWillAppear(_ animated: Bool) {
        updateScreen()
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionTossWinnerLeaderBoard(_ sender: UIButton) {
        leaderboardType = .TossWinner
        updateLeaderBoardType()
        tbl_DataList.reloadData()
    }
    
    @IBAction func actionMatchWinnerLeaderBoard(_ sender: UIButton) {
        leaderboardType = .MatchWinner
        updateLeaderBoardType()
        tbl_DataList.reloadData()
    }
    
    @IBAction func actionTossPredict(_ sender: UIButton) {
        userDataType = .TossPredict
        updateDataType()
        tbl_DataList.reloadData()
    }
    
    @IBAction func actionMatchPredict(_ sender: UIButton) {
        userDataType = .MatchPredict
        updateDataType()
        tbl_DataList.reloadData()
    }
    
    @IBAction func actionLeaderboard(_ sender: UIButton) {
        userDataType = .LeaderBoard
        updateDataType()
        tbl_DataList.reloadData()
    }
    
    @IBAction func actionEditButton(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "UpdateProfile_VC") as! UpdateProfile_VC
        vc.userName = "\(userDataModel?.data?.name?.value ?? "")"
        vc.email_2 = "\(userDataModel?.data?.email2?.value ?? "")"
        vc.phone_2 = "\(userDataModel?.data?.mobile2?.value ?? "")"
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionWallet(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "WalletScreen_VC") as! WalletScreen_VC
        self.navigationController?.pushViewController(vc, animated: true)
    }
  
    
    @IBAction func actionLogout(_ sender: UIButton) {
        
        let alert = UIAlertController(title: "Logout", message: "Are you sure you want to logout your account.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .default,handler: { value in
            
        }))
        
        alert.addAction(UIAlertAction(title: "Logout", style: .cancel,handler: { value in
            //let story = UIStoryboard(name: "Authentication", bundle: nil)
            //let vc = story.instantiateViewController(withIdentifier: "LoginScreen_VC") as! LoginScreen_VC
            //self.navigationController?.pushViewController(vc, animated: true)
            UserDefaultsManager.shared.clearUserDefaults()
            self.navigationController?.popViewController(animated: true)
        }))
        self.present(alert, animated: true)
        
        
    }
    
    
    func updateDataType() {
        switch userDataType {
        case .TossPredict:
            viewLeaderBorad.isHidden = true
            lbl_TossPredictBottom.backgroundColor = UIColor.white.withAlphaComponent(0.6)
            lbl_MatchPredictBottom.backgroundColor = UIColor.clear
            lbl_LeaderboardPredictBottom.backgroundColor = UIColor.clear
        case .MatchPredict:
            viewLeaderBorad.isHidden = true
            lbl_TossPredictBottom.backgroundColor = UIColor.clear
            lbl_MatchPredictBottom.backgroundColor = UIColor.white.withAlphaComponent(0.6)
            lbl_LeaderboardPredictBottom.backgroundColor = UIColor.clear
        case .LeaderBoard:
            viewLeaderBorad.isHidden = false
            lbl_TossPredictBottom.backgroundColor = UIColor.clear
            lbl_MatchPredictBottom.backgroundColor = UIColor.clear
            lbl_LeaderboardPredictBottom.backgroundColor = UIColor.white.withAlphaComponent(0.6)
            updateLeaderBoardType()
        }
    }
    
    func updateLeaderBoardType() {
        switch leaderboardType {
        case .TossWinner:
            lbl_TossWinner_LeaderBoard.textColor = UIColor.white
            lbl_MatchWinner_LeaderBoard.textColor = UIColor.black
            
            viewTossWinner_LeaderBoard.backgroundColor = UIColor(named: "BgColor")
            viewMatchWinner_LeaderBoard.backgroundColor = UIColor.white
        case .MatchWinner:
            lbl_TossWinner_LeaderBoard.textColor = UIColor.black
            lbl_MatchWinner_LeaderBoard.textColor = UIColor.white
            
            viewTossWinner_LeaderBoard.backgroundColor = UIColor.white
            viewMatchWinner_LeaderBoard.backgroundColor = UIColor(named: "BgColor")
        }
    }
    
    
    func updateScreen() {
        viewLogOut.layer.cornerRadius = viewLogOut.frame.height/2
        viewLogOut.layer.shadowColor = UIColor.darkGray.cgColor
        viewLogOut.layer.shadowOffset = .zero
        viewLogOut.layer.shadowOpacity = 0.7
        viewLogOut.layer.shadowRadius = 4
        
        
        viewProfile.layer.cornerRadius = viewProfile.frame.height/2
        viewProfile.layer.borderWidth = 1
        viewProfile.layer.borderColor = UIColor(named: "BgColor")?.cgColor
        viewInnerProfile.layer.cornerRadius = viewInnerProfile.frame.height/2
        imgProfile.layer.cornerRadius = imgProfile.frame.height/2
        viewEdit.layer.cornerRadius = viewEdit.layer.frame.height/2
        viewMainCard.layer.cornerRadius = 8
       
        
        tbl_DataList.delegate = self
        tbl_DataList.dataSource = self
        
        tbl_DataList.register(UINib(nibName: "ProfileLeaderboardCell_TVC", bundle: nil), forCellReuseIdentifier: "ProfileLeaderboardCell_TVC")

        viewLeaderBorad.isHidden = true
        viewLeaderBoradInner.layer.cornerRadius = 4
        viewLeaderBoradInner.layer.borderWidth = 1.5
        viewLeaderBoradInner.layer.borderColor = UIColor(named: "BgColor")?.cgColor
        viewTossWinner_LeaderBoard.layer.cornerRadius = 4
        viewMatchWinner_LeaderBoard.layer.cornerRadius = 4
        
        getUserDetail()
    }

    

    
}

extension ProfileScreen_VC {
    
    func getUserDetail() {
        let urlStr = UrlConstant().getUserURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                DispatchQueue.main.async {
                    LoaderManager.hide()
                }
                
                self.userDataModel = try! JSONDecoder().decode(UserDataModel.self, from: data!)
                DispatchQueue.main.async {
                    self.lbl_UserName.text = "\(self.userDataModel?.data?.name?.value ?? "")"
                    self.lbl_Points.text = "\(self.userDataModel?.data?.points?.value ?? "") Pts"
                    self.lbl_Zone_1_Match.text = "\(self.userDataModel?.data?.referamount?.value ?? "")"
                    
                    print("https://backend.cricbuzzplus.com/uploads\(self.userDataModel?.data?.profilepicture?.value ?? "")")
                    if let url = URL(string: "https://backend.cricbuzzplus.com/uploads\(self.userDataModel?.data?.profilepicture?.value ?? "")") {
                        self.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                    }
                    
                    amountValue = Double(self.userDataModel?.data?.amount?.value ?? "0") ?? 0
                    self.lbl_TotalPoints.text = "(₹\(amountValue))"
                    
                    print("User Name - \(self.userDataModel?.data?.name?.value ?? "")")
                    print("User Email 2 - \(self.userDataModel?.data?.email2?.value ?? "")")
                    print("User Phone 2 - \(self.userDataModel?.data?.mobile2?.value ?? "")")
                    
                    self.FetchAllPoll(userID: "\(Int(Double(self.userDataModel?.data?.id?.value ?? "0") ?? 0))")
                }
            }else{
                print("Error")
            }
        })
    }
    
   
    
    func FetchAllPoll(userID:String) {
        var urlStr = "\(UrlConstant().fetchAllPoll)"
        var params : [String:String] = [
            "userId":userID,
        ]
        
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        print("URL :- \(url)")
        print("Param :- \(params)")
        ApiService.callPostAPI(url: url, params: params) { (status: Int, message: String, data: Data?) in
            DispatchQueue.main.async {
                if status == 200 {
                    self.fatchAllPollsModel = try! JSONDecoder().decode(FatchAllPollsModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.tossPredictList.removeAll()
                        self.matchPredictList.removeAll()
                        
                        for item in self.fatchAllPollsModel?.data ?? [] {
                            if((item?.type?.value ?? "").lowercased() == "toss") {
                                if let data = item {
                                    self.tossPredictList.append(data)
                                }
                                
                            }else{
                                if let data = item {
                                    self.matchPredictList.append(data)
                                }
                            }
                        }
                        self.tbl_DataList.reloadData()
                    }
                }else{
                    DispatchQueue.main.async {
                        self.showAlert(msg: message)
                    }
                }
            }
        }
    }
    
    func calculatePercentage(part: Double, whole: Double) -> Int {
        guard whole != 0 else {
            //fatalError("Error: The 'whole' value cannot be zero.")
            return 0
        }
        
        let percentage = (part / whole) * 100
        return Int(Double(percentage))
    }
}

extension ProfileScreen_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch userDataType {
        case .TossPredict:
            return tossPredictList.count
        case .MatchPredict:
            return matchPredictList.count
        case .LeaderBoard:
            switch leaderboardType {
            case .TossWinner:
                return TossWinner_list.count
            case .MatchWinner:
                return MatchWinner_list.count
            }
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch userDataType {
        case .TossPredict:
            let cell = tableView.dequeueReusableCell(withIdentifier: "ExpertPlayerDetailCell_TVC", for: indexPath) as! ExpertPlayerDetailCell_TVC
            
            let data = tossPredictList[indexPath.row]
            cell.lbl_Venue.text = data.seriesName?.value ?? "-"
            cell.lbl_MatchTypwDate.text = "\(data.matchType?.value ?? "-")\n\(data.matchDate?.value ?? "-")"
            if let url = URL(string: data.teamAImg?.value ?? "") {
                cell.img_OneTeam.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
            }
            cell.lbl_OneTeamName.text = "\(data.teamAShort?.value ?? "-")"
            if let url = URL(string: data.teamBImg?.value ?? "") {
                cell.img_TwoTeam.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
            }
            cell.lbl_TwoTeamName.text = "\(data.teamBShort?.value ?? "-")"
            cell.lbl_TeamName.text = "\(data.tossPredict?.value ?? "-")"
            cell.lbl_Result.text = "\(data.predictPassFail?.value ?? "-")"
            if ((data.predictPassFail?.value ?? "").lowercased() == "fail") {
                cell.viewBottomColor.backgroundColor = UIColor.systemRed
            }else{
                cell.viewBottomColor.backgroundColor = UIColor(named: "BgColor")
            }
            
            cell.updateCell()
            return cell
        case .MatchPredict:
            let cell = tableView.dequeueReusableCell(withIdentifier: "ExpertPlayerDetailCell_TVC", for: indexPath) as! ExpertPlayerDetailCell_TVC
            
            let data = matchPredictList[indexPath.row]
            cell.lbl_Venue.text = data.seriesName?.value ?? "-"
            cell.lbl_MatchTypwDate.text = "\(data.matchType?.value ?? "-")\n\(data.matchDate?.value ?? "-")"
            if let url = URL(string: data.teamAImg?.value ?? "") {
                cell.img_OneTeam.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
            }
            cell.lbl_OneTeamName.text = "\(data.teamAShort?.value ?? "-")"
            if let url = URL(string: data.teamBImg?.value ?? "") {
                cell.img_TwoTeam.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
            }
            cell.lbl_TwoTeamName.text = "\(data.teamBShort?.value ?? "-")"
            cell.lbl_TeamName.text = "\(data.matchPredict?.value ?? "-")"
            cell.lbl_Result.text = "\(data.predictPassFail?.value ?? "-")"
            
            if ((data.predictPassFail?.value ?? "").lowercased() == "fail") {
                cell.viewBottomColor.backgroundColor = UIColor.systemRed
            }else{
                cell.viewBottomColor.backgroundColor = UIColor(named: "BgColor")
            }
            
            cell.updateCell()
            return cell
            
        case .LeaderBoard:
            switch leaderboardType {
            case .TossWinner:
                let cell = tableView.dequeueReusableCell(withIdentifier: "ProfileLeaderboardCell_TVC", for: indexPath) as! ProfileLeaderboardCell_TVC
                cell.updateCell()
                cell.lbl_Detail.text = TossWinner_list[indexPath.row]
                return cell
            case .MatchWinner:
                let cell = tableView.dequeueReusableCell(withIdentifier: "ProfileLeaderboardCell_TVC", for: indexPath) as! ProfileLeaderboardCell_TVC
                cell.updateCell()
                cell.lbl_Detail.text = MatchWinner_list[indexPath.row]
                return cell
            }
        }
        
    }
    
}

