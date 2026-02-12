//
//  MatchTabLiveScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 19/07/24.
//

import UIKit

class MatchTabLiveScreen_VC: UIViewController {

    @IBOutlet weak var tbl_MatchesList: UITableView!
    var matchTabLiveModel: MatchTabLiveModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateScreenLoadAPI(notification:)), name: Notification.Name("MatchTabLiveScreen_VC"), object: nil)
    }
    
    @objc func updateScreenLoadAPI(notification: Notification) {
        DispatchQueue.global().async { [self] in
            gatMatches_LiveDataAPI()
        }
    }
    
    func onloadUpdate() {
        tbl_MatchesList.register(UINib(nibName: "MatchesTab_LiveCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchesTab_LiveCell_TVC")
        tbl_MatchesList.delegate = self
        tbl_MatchesList.dataSource = self
    }
 
}


extension MatchTabLiveScreen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return matchTabLiveModel?.data?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MatchesTab_LiveCell_TVC", for: indexPath) as! MatchesTab_LiveCell_TVC
        cell.selectionStyle = .none
        cell.data = matchTabLiveModel?.data?[indexPath.row]
        
        
        cell.btnNotification.tag = indexPath.row
        cell.btnNotification.addTarget(self, action: #selector(actionNotification(_:)), for: .touchUpInside)
        
        cell.btnSchedule.tag = indexPath.row
        cell.btnSchedule.addTarget(self, action: #selector(actionTable(_:)), for: .touchUpInside)
        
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
    
    @objc func actionTable(_ sender: UIButton) {
        print("Schedule Button Clicked")
        let story = UIStoryboard(name: "SeriesPage", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "SeriesPageMainScreen_VC") as! SeriesPageMainScreen_VC
        vc.matchId = "\(getSeriesName(actualIndex: sender.tag).0)"
        vc.seriesName = "\(getSeriesName(actualIndex: sender.tag).1)"
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath)  {
        let matchDetailStrory = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = matchDetailStrory.instantiateViewController(withIdentifier: "MatchDetailScreen_VC") as! MatchDetailScreen_VC
        vc.matchType = .Live
        vc.teamA_Name = "\(matchTabLiveModel?.data?[indexPath.row].teamAShort?.value ?? "")"
        vc.teamB_Name = "\(matchTabLiveModel?.data?[indexPath.row].teamBShort?.value ?? "")"
        vc.matchId = "\(Int(Double(matchTabLiveModel?.data?[indexPath.row].matchID?.value ?? "0") ?? 0))"
        
        vc.seriesId = getSeriesName(actualIndex: indexPath.row).0
        vc.cricbuzzMatchId = getSeriesName(actualIndex: indexPath.row).2
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func getSeriesName(actualIndex: Int) -> (String,String,String)  {
        let matchDesc = (matchTabLiveModel?.data?[actualIndex].matchs?.value ?? "").lowercased()
        let team1 = (matchTabLiveModel?.data?[actualIndex].teamA?.value ?? "").lowercased()
        let team2 = (matchTabLiveModel?.data?[actualIndex].teamB?.value ?? "").lowercased()
        let series = (matchTabLiveModel?.data?[actualIndex].series?.value ?? "").lowercased()
        let containCheck = [matchDesc,team1,team2,series]
        
        for item in CricbuzzMatchApiCall.liveTabListModel_Cricbuzz?.typeMatches ?? [] {
            for item2 in item?.seriesMatches ?? [] {
                for item3 in item2?.seriesAdWrapper?.matches ?? [] {
                    let matchDesc_Check = (item3?.matchInfo?.matchDesc?.value ?? "").lowercased()
                    let team1_Check = (item3?.matchInfo?.team1?.teamName?.value ?? "").lowercased()
                    let team2_Check = (item3?.matchInfo?.team2?.teamName?.value ?? "").lowercased()
                    let seriesName_Check = (item3?.matchInfo?.seriesName?.value ?? "").lowercased()
                   
                    let checkArray = [matchDesc_Check, team1_Check, team2_Check, seriesName_Check]
                    let commonCount = checkArray.filter { containCheck.contains($0) }.count
                   
                    if(commonCount>2) {
                        let cricbuzzMatchId = "\(Int64(Double(item3?.matchInfo?.matchID?.value ?? "0") ?? 0))"
                        let seriesId = "\(Int64(Double(item3?.matchInfo?.seriesID?.value ?? "0") ?? 0))"
                        let seriesName = "\(item3?.matchInfo?.seriesName?.value ?? "")"
                        return ("\(seriesId)","\(seriesName)", "\(cricbuzzMatchId)")
                    }
                }
            }
        }
        
        return ("","","")
    }
}


extension MatchTabLiveScreen_VC {
    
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
