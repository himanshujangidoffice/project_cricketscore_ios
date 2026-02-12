//
//  MatchTabRecentScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 19/07/24.
//

import UIKit

class MatchTabRecentScreen_VC: UIViewController {
   
    @IBOutlet weak var collectionView_MatchType: UICollectionView!
    @IBOutlet weak var tbl_MatchesList: UITableView!
    var matchTabRecentModel: MatchTabRecentModel?
    
    var matchTypeList: [String] = ["All","T20","ODI","TEST"]
    var isSelected = 0
    var All_RecentModelList: [DataMatchTabRecent] = []
    var T20_RecentModelList: [DataMatchTabRecent] = []
    var ODI_RecentModelList: [DataMatchTabRecent] = []
    var TEST_RecentModelList: [DataMatchTabRecent] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateScreenLoadAPI(notification:)), name: Notification.Name("MatchTabRecentScreen_VC"), object: nil)
    }
    
    @objc func updateScreenLoadAPI(notification: Notification) {
        
//        matchTabRecentModel = nil
//        All_RecentModelList.removeAll()
//        T20_RecentModelList.removeAll()
//        ODI_RecentModelList.removeAll()
//        TEST_RecentModelList.removeAll()
//        
//        collectionView_MatchType.reloadData()
//        tbl_MatchesList.reloadData()
        DispatchQueue.global().async { [self] in
            gatMatches_UpcomingDataAPI()
        }
    }

    func onloadUpdate() {
        tbl_MatchesList.register(UINib(nibName: "MatchesTab_RecentCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchesTab_RecentCell_TVC")
        tbl_MatchesList.delegate = self
        tbl_MatchesList.dataSource = self
        
        collectionView_MatchType.register(UINib(nibName: "MatchTypeCell_CVC", bundle: nil), forCellWithReuseIdentifier: "MatchTypeCell_CVC")
        collectionView_MatchType.delegate = self
        collectionView_MatchType.dataSource = self
    }

}


extension MatchTabRecentScreen_VC: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return matchTypeList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MatchTypeCell_CVC", for: indexPath) as! MatchTypeCell_CVC
        cell.lbl_Title.text = matchTypeList[indexPath.row]
        cell.lbl_Title.setRobotoFont(style: ._500, size: 13.5)
        cell.uiUpdate()
        if(isSelected == indexPath.row) {
            cell.lbl_Title.textColor = UIColor(named: "white_FFFFFF")
            cell.viewMainCard.backgroundColor = UIColor(named: "4DA984")
        }else{
            cell.lbl_Title.textColor = UIColor(named: "1D1E20")
            cell.viewMainCard.backgroundColor = UIColor(named: "BDCDE7_tabSelection")
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        isSelected = indexPath.row
        collectionView_MatchType.reloadData()
        tbl_MatchesList.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let font = UIFont.systemFont(ofSize: 16)
        let text = matchTypeList[indexPath.row]
        let width = getTextWidth(text, withFont: font) + 25
        let height = CGFloat(30)
        return CGSize(width: width, height: height)
    }
    
}


extension MatchTabRecentScreen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if isSelected == 0 {
            return All_RecentModelList.count
        }else if isSelected == 1 {
            return T20_RecentModelList.count
        }else if isSelected == 2 {
            return ODI_RecentModelList.count
        }else {
            return TEST_RecentModelList.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MatchesTab_RecentCell_TVC", for: indexPath) as! MatchesTab_RecentCell_TVC
        cell.selectionStyle = .none
        
        if isSelected == 0 {
            cell.data = All_RecentModelList[indexPath.row]
        }else if isSelected == 1 {
            cell.data = T20_RecentModelList[indexPath.row]
        }else if isSelected == 2 {
            cell.data = ODI_RecentModelList[indexPath.row]
        }else if isSelected == 3 {
            cell.data = TEST_RecentModelList[indexPath.row]
        }
        
        cell.uiUpdate()
        cell.dataUpdate()
 

        
        
        
        
        
        
        
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let matchDetailStrory = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = matchDetailStrory.instantiateViewController(withIdentifier: "MatchDetailScreen_VC") as! MatchDetailScreen_VC
        vc.matchType = .Recent
       
        if isSelected == 0 {
            vc.teamA_Name = "\(All_RecentModelList[indexPath.row].teamAShort?.value ?? "")"
            vc.teamB_Name = "\(All_RecentModelList[indexPath.row].teamBShort?.value ?? "")"
        }else if isSelected == 1 {
            vc.teamA_Name = "\(T20_RecentModelList[indexPath.row].teamAShort?.value ?? "")"
            vc.teamB_Name = "\(T20_RecentModelList[indexPath.row].teamBShort?.value ?? "")"
        }else if isSelected == 2 {
            vc.teamA_Name = "\(ODI_RecentModelList[indexPath.row].teamAShort?.value ?? "")"
            vc.teamB_Name = "\(ODI_RecentModelList[indexPath.row].teamBShort?.value ?? "")"
        }else if isSelected == 3 {
            vc.teamA_Name = "\(TEST_RecentModelList[indexPath.row].teamAShort?.value ?? "")"
            vc.teamB_Name = "\(TEST_RecentModelList[indexPath.row].teamBShort?.value ?? "")"
        }
        
        
        let team1Short = (All_RecentModelList[indexPath.row].teamAShort?.value ?? "").lowercased()
        let team2Short = (All_RecentModelList[indexPath.row].teamBShort?.value ?? "").lowercased()
        vc.titleValue = "\(team1Short.uppercased()) v \(team2Short.uppercased())"
        
        var matchId = ""
        var cricbuzzMatchId = ""
        var seriesId = ""
        
        let matchDesc = (All_RecentModelList[indexPath.row].matchs?.value ?? "").lowercased()
        let team1 = (All_RecentModelList[indexPath.row].teamA?.value ?? "").lowercased()
        let team2 = (All_RecentModelList[indexPath.row].teamB?.value ?? "").lowercased()
        let status = (All_RecentModelList[indexPath.row].result?.value ?? "").lowercased()
        
        var containCheck = [matchDesc,team1,team2,status]
        
        for item in CricbuzzMatchApiCall.recentTabListModel_Cricbuzz?.typeMatches ?? [] {
            for item2 in item?.seriesMatches ?? [] {
                for item3 in item2?.seriesAdWrapper?.matches ?? [] {
                    
                    let matchDesc_Check = (item3?.matchInfo?.matchDesc?.value ?? "").lowercased()
                    let team1_Check = (item3?.matchInfo?.team1?.teamName?.value ?? "").lowercased()
                    let team2_Check = (item3?.matchInfo?.team2?.teamName?.value ?? "").lowercased()
                    let status_Check = (item3?.matchInfo?.status?.value ?? "").lowercased()
                   
                    print("matchDesc_Check - \(matchDesc_Check) - \(matchDesc)")
                    print("team1_Check - \(team1_Check) - \(team1)")
                    print("team2_Check - \(team2_Check) - \(team2)")
                    print("status_Check - \(status_Check) - \(status)\n\n\n")
                    
                    let checkArray = [matchDesc_Check, team1_Check, team2_Check, status_Check]
                    let commonCount = checkArray.filter { containCheck.contains($0) }.count
                    
                    print("commonCount - \(commonCount)")
                    if(commonCount>2) {
                        vc.seriesName = "\(item3?.matchInfo?.seriesName?.value ?? "")"
                        
                        seriesId = "\(Int64(Double(item3?.matchInfo?.seriesID?.value ?? "0") ?? 0))"
                        cricbuzzMatchId = "\(Int64(Double(item3?.matchInfo?.matchID?.value ?? "0") ?? 0))"
                        print("cricbuzzMatchId - \(cricbuzzMatchId)")
                        
                        if isSelected == 0 {
                            matchId = All_RecentModelList[indexPath.row].matchID?.value ?? "0"
                        }else if isSelected == 1 {
                            matchId = T20_RecentModelList[indexPath.row].matchID?.value ?? "0"
                        }else if isSelected == 2 {
                            matchId = ODI_RecentModelList[indexPath.row].matchID?.value ?? "0"
                        }else if isSelected == 3 {
                            matchId = TEST_RecentModelList[indexPath.row].matchID?.value ?? "0"
                        }
                        vc.seriesId = seriesId
                        vc.cricbuzzMatchId = cricbuzzMatchId
                        vc.matchId = "\(Int(Double(matchId) ?? 0))"
                        self.navigationController?.pushViewController(vc, animated: true)
                        
                        return
                    }
                }
            }
        }
        

    }
    
}



extension MatchTabRecentScreen_VC {
    
    func gatMatches_UpcomingDataAPI() {
        let urlStr = UrlConstant().recentMatchesURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.matchTabRecentModel = try! JSONDecoder().decode(MatchTabRecentModel.self, from: data!)
                    
                    self.All_RecentModelList = self.matchTabRecentModel?.data ?? []
                    self.T20_RecentModelList = self.matchTabRecentModel?.data?.filter({ value in
                        return (value.matchType?.value ?? "") == "T20"
                    }) ?? []
                    self.ODI_RecentModelList = self.matchTabRecentModel?.data?.filter({ value in
                        return (value.matchType?.value ?? "") == "ODI"
                    }) ?? []
                    self.TEST_RecentModelList = self.matchTabRecentModel?.data?.filter({ value in
                        return (value.matchType?.value ?? "") == "Test"
                    }) ?? []
                    
                    DispatchQueue.main.async {
                        self.tbl_MatchesList.reloadData()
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





