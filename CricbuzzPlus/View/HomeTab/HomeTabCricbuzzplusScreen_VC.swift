//
//  HomeTabCricbuzzplusScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 19/07/24.
//

import UIKit

class HomeTabCricbuzzplusScreen_VC: UIViewController {

    @IBOutlet weak var tbl_CricbuzzPlusHomeData: UITableView!
    var matchTabLiveModel: MatchTabLiveModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateScreenLoadAPI(notification:)), name: Notification.Name("HomeTabCricbuzzplusScreen_VC"), object: nil)
    }
            
    @objc func updateScreenLoadAPI(notification: Notification) {
//        matchTabLiveModel = nil
//        tbl_CricbuzzPlusHomeData.reloadData()
        DispatchQueue.global().async { [self] in
            gatMatches_LiveDataAPI()
        }
        
    }
    
    func onloadUpdate() {
        tbl_CricbuzzPlusHomeData.register(UINib(nibName: "MatchesTab_LiveCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchesTab_LiveCell_TVC")
        tbl_CricbuzzPlusHomeData.delegate = self
        tbl_CricbuzzPlusHomeData.dataSource = self
    }
 
}


extension HomeTabCricbuzzplusScreen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return matchTabLiveModel?.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MatchesTab_LiveCell_TVC", for: indexPath) as! MatchesTab_LiveCell_TVC
        cell.selectionStyle = .none
        cell.data = matchTabLiveModel?.data?[indexPath.row]
        
        cell.btnNotification.tag = indexPath.row
        cell.btnNotification.addTarget(self, action: #selector(actionNotification(_:)), for: .touchUpInside)
        
        cell.uiUpdate()
        cell.dataUpdate()
        return cell
    }
    
    @objc func actionNotification(_ sender: UIButton) {
        print("Notification Button Clicked")
        let matchId = "\(Int(Double(matchTabLiveModel?.data?[sender.tag].matchID?.value ?? "0") ?? 0))"
        let story = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "NotificationScreen_VC") as! NotificationScreen_VC
        vc.modalPresentationStyle = .overFullScreen
        vc.matchId = "\(matchId)"
        self.navigationController?.present(vc, animated: false)
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let matchDetailStrory = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = matchDetailStrory.instantiateViewController(withIdentifier: "MatchDetailScreen_VC") as! MatchDetailScreen_VC
        vc.matchType = .Live
        vc.teamA_Name = "\(matchTabLiveModel?.data?[indexPath.row].teamAShort?.value ?? "")"
        vc.teamB_Name = "\(matchTabLiveModel?.data?[indexPath.row].teamBShort?.value ?? "")"
        
        var matchId = ""
        var cricbuzzMatchId = ""
        var seriesId = ""
        
        let matchDesc = (matchTabLiveModel?.data?[indexPath.row].matchs?.value ?? "").lowercased()
        let team1 = (matchTabLiveModel?.data?[indexPath.row].teamA?.value ?? "").lowercased()
        let team2 = (matchTabLiveModel?.data?[indexPath.row].teamB?.value ?? "").lowercased()
        let series = (matchTabLiveModel?.data?[indexPath.row].series?.value ?? "").lowercased()
        var containCheck = [matchDesc,team1,team2,series]
        
        for item in CricbuzzMatchApiCall.liveTabListModel_Cricbuzz?.typeMatches ?? [] {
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
                    print("checkArray - \(checkArray)")
                    let commonCount = checkArray.filter { containCheck.contains($0) }.count
                    print("commonCount - \(commonCount)")
                    if(commonCount>2) {
                        seriesId = "\(Int64(Double(item3?.matchInfo?.seriesID?.value ?? "0") ?? 0))"
                        cricbuzzMatchId = "\(Int64(Double(item3?.matchInfo?.matchID?.value ?? "0") ?? 0))"
                        print("cricbuzzMatchId - \(cricbuzzMatchId)")
                        matchId = "\(Int(Double(matchTabLiveModel?.data?[indexPath.row].matchID?.value ?? "0") ?? 0))"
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


extension HomeTabCricbuzzplusScreen_VC {
    
    func gatMatches_LiveDataAPI() {
        let urlStr = UrlConstant().liveMatchList
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.matchTabLiveModel = try! JSONDecoder().decode(MatchTabLiveModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.tbl_CricbuzzPlusHomeData.reloadData()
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
