//
//  MatchTabUpcomingScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 19/07/24.
//

import UIKit

class MatchTabUpcomingScreen_VC: UIViewController  {

    @IBOutlet weak var collectionView_MatchType: UICollectionView!
    @IBOutlet weak var tbl_MatchesList: UITableView!
    
    
    var matchTypeList: [String] = ["All","T20","ODI","TEST"]
    var isSelected = 0
    var matchTabUpcomingModel: MatchTabUpcomingModel?
    var All_UpcomingModelList: [DataMatchTabUpcoming] = []
    var T20_UpcomingModelList: [DataMatchTabUpcoming] = []
    var ODI_UpcomingModelList: [DataMatchTabUpcoming] = []
    var TEST_UpcomingModelList: [DataMatchTabUpcoming] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateScreenLoadAPI(notification:)), name: Notification.Name("MatchTabUpcomingScreen_VC"), object: nil)
    }
    
    @objc func updateScreenLoadAPI(notification: Notification) {
//        matchTabUpcomingModel = nil
//        All_UpcomingModelList.removeAll()
//        T20_UpcomingModelList.removeAll()
//        ODI_UpcomingModelList.removeAll()
//        TEST_UpcomingModelList.removeAll()
//        
//        collectionView_MatchType.reloadData()
//        tbl_MatchesList.reloadData()
        DispatchQueue.global().async { [self] in
            gatMatches_UpcomingDataAPI()
        }
    }
    
    func onloadUpdate() {
        tbl_MatchesList.register(UINib(nibName: "MatchesTab_UpcomingCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchesTab_UpcomingCell_TVC")
        tbl_MatchesList.delegate = self
        tbl_MatchesList.dataSource = self
        
        collectionView_MatchType.register(UINib(nibName: "MatchTypeCell_CVC", bundle: nil), forCellWithReuseIdentifier: "MatchTypeCell_CVC")
        collectionView_MatchType.delegate = self
        collectionView_MatchType.dataSource = self
    }
 
}

extension MatchTabUpcomingScreen_VC: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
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



extension MatchTabUpcomingScreen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if isSelected == 0 {
            return All_UpcomingModelList.count
        }else if isSelected == 1 {
            return T20_UpcomingModelList.count
        }else if isSelected == 2 {
            return ODI_UpcomingModelList.count
        }else {
            return TEST_UpcomingModelList.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MatchesTab_UpcomingCell_TVC", for: indexPath) as! MatchesTab_UpcomingCell_TVC
        cell.selectionStyle = .none
        
        cell.btnThumbPin.tag = indexPath.row
        cell.btnThumbPin.addTarget(self, action: #selector(actionThumbPin(_:)), for: .touchUpInside)
        
        cell.btnNotification.tag = indexPath.row
        cell.btnNotification.addTarget(self, action: #selector(actionNotification(_:)), for: .touchUpInside)
        
        if isSelected == 0 {
            cell.data = All_UpcomingModelList[indexPath.row]
        }else if isSelected == 1 {
            cell.data = T20_UpcomingModelList[indexPath.row]
        }else if isSelected == 2 {
            cell.data = ODI_UpcomingModelList[indexPath.row]
        }else if isSelected == 3 {
            cell.data = TEST_UpcomingModelList[indexPath.row]
        }
        
        cell.uiUpdate()
        cell.dataUpdate()
        return cell
    }
    
    @objc func actionThumbPin(_ sender: UIButton) {
        let story = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "PinScoreScreenPopUp_VC") as! PinScoreScreenPopUp_VC
        vc.modalPresentationStyle = .overFullScreen
        self.navigationController?.present(vc, animated: false)
    }
    
    
    @objc func actionNotification(_ sender: UIButton) {
        print("Notification Button Clicked")
        var matchId = ""
        if isSelected == 0 {
            matchId = "\(Int(Double(All_UpcomingModelList[sender.tag].matchID?.value ?? "0") ?? 0))"
        }else if isSelected == 1 {
            matchId = "\(Int(Double(T20_UpcomingModelList[sender.tag].matchID?.value ?? "0") ?? 0))"
        }else if isSelected == 2 {
            matchId = "\(Int(Double(ODI_UpcomingModelList[sender.tag].matchID?.value ?? "0") ?? 0))"
        }else if isSelected == 3 {
            matchId = "\(Int(Double(TEST_UpcomingModelList[sender.tag].matchID?.value ?? "0") ?? 0))"
        }
        
        
        let story = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "NotificationScreen_VC") as! NotificationScreen_VC
        vc.modalPresentationStyle = .overFullScreen
        vc.matchId = "\(matchId)"
        self.navigationController?.present(vc, animated: false)
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let matchDetailStrory = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = matchDetailStrory.instantiateViewController(withIdentifier: "MatchDetailScreen_VC") as! MatchDetailScreen_VC
        vc.matchType = .Upcoming
        
        if isSelected == 0 {
            vc.teamA_Name = "\(All_UpcomingModelList[indexPath.row].teamAShort?.value ?? "")"
            vc.teamB_Name = "\(All_UpcomingModelList[indexPath.row].teamBShort?.value ?? "")"
        }else if isSelected == 1 {
            vc.teamA_Name = "\(T20_UpcomingModelList[indexPath.row].teamAShort?.value ?? "")"
            vc.teamB_Name = "\(T20_UpcomingModelList[indexPath.row].teamBShort?.value ?? "")"
        }else if isSelected == 2 {
            vc.teamA_Name = "\(ODI_UpcomingModelList[indexPath.row].teamAShort?.value ?? "")"
            vc.teamB_Name = "\(ODI_UpcomingModelList[indexPath.row].teamBShort?.value ?? "")"
        }else if isSelected == 3 {
            vc.teamA_Name = "\(TEST_UpcomingModelList[indexPath.row].teamAShort?.value ?? "")"
            vc.teamB_Name = "\(TEST_UpcomingModelList[indexPath.row].teamBShort?.value ?? "")"
        }
        
        
        
        var matchId = ""
        var cricbuzzMatchId = ""
        var seriesId = ""
        
        let matchDesc = (All_UpcomingModelList[indexPath.row].matchs?.value ?? "").lowercased()
        let team1 = (All_UpcomingModelList[indexPath.row].teamA?.value ?? "").lowercased()
        let team2 = (All_UpcomingModelList[indexPath.row].teamB?.value ?? "").lowercased()
        let series = (All_UpcomingModelList[indexPath.row].series?.value ?? "").lowercased()
        
        var containCheck = [matchDesc,team1,team2,series]
        
        for item in CricbuzzMatchApiCall.upcomingTabListModel_Cricbuzz?.typeMatches ?? [] {
            for item2 in item?.seriesMatches ?? [] {
                for item3 in item2?.seriesAdWrapper?.matches ?? [] {
                    
                    let matchDesc_Check = (item3?.matchInfo?.matchDesc?.value ?? "").lowercased()
                    let team1_Check = (item3?.matchInfo?.team1?.teamName?.value ?? "").lowercased()
                    let team2_Check = (item3?.matchInfo?.team2?.teamName?.value ?? "").lowercased()
                    let seriesName_Check = (item3?.matchInfo?.seriesName?.value ?? "").lowercased()
                   
                    print("matchDesc_Check - \(matchDesc_Check) - \(matchDesc)")
                    print("team1_Check - \(team1_Check) - \(team1)")
                    print("team2_Check - \(team2_Check) - \(team2)")
                    print("seriesName_Check - \(series) - \(seriesName_Check)\n\n\n")
                    
                    let checkArray = [matchDesc_Check, team1_Check, team2_Check, seriesName_Check]
                    let commonCount = checkArray.filter { containCheck.contains($0) }.count
                    
                    print("commonCount - \(commonCount)")
                    if(commonCount>2) {
                        seriesId = "\(Int64(Double(item3?.matchInfo?.seriesID?.value ?? "0") ?? 0))"
                        cricbuzzMatchId = "\(Int64(Double(item3?.matchInfo?.matchID?.value ?? "0") ?? 0))"
                        print("cricbuzzMatchId - \(cricbuzzMatchId)")
                        
                        if isSelected == 0 {
                            matchId = All_UpcomingModelList[indexPath.row].matchID?.value ?? "0"
                        }else if isSelected == 1 {
                            matchId = T20_UpcomingModelList[indexPath.row].matchID?.value ?? "0"
                        }else if isSelected == 2 {
                            matchId = ODI_UpcomingModelList[indexPath.row].matchID?.value ?? "0"
                        }else if isSelected == 3 {
                            matchId = TEST_UpcomingModelList[indexPath.row].matchID?.value ?? "0"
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



extension MatchTabUpcomingScreen_VC {
    
    func gatMatches_UpcomingDataAPI() {
        let urlStr = UrlConstant().upcomingMatchesURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.matchTabUpcomingModel = try! JSONDecoder().decode(MatchTabUpcomingModel.self, from: data!)
                    
                    self.All_UpcomingModelList = self.matchTabUpcomingModel?.data ?? []
                    self.T20_UpcomingModelList = self.matchTabUpcomingModel?.data?.filter({ value in
                        return (value.matchType?.value ?? "") == "T20"
                    }) ?? []
                    self.ODI_UpcomingModelList = self.matchTabUpcomingModel?.data?.filter({ value in
                        return (value.matchType?.value ?? "") == "ODI"
                    }) ?? []
                    self.TEST_UpcomingModelList = self.matchTabUpcomingModel?.data?.filter({ value in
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
