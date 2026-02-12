//
//  TeamScheduleScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import UIKit

class TeamPage_ScheduleScreen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tbl_SquadsList: UITableView!
    var matchId = ""
    var teamScheduleListModel: TeamScheduleListModel?
    var matchTeamMatchList: [MatchTeamMatch] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbl_SquadsList.delegate = self
        tbl_SquadsList.dataSource = self
        tbl_SquadsList.register(UINib(nibName: "SeriesMatchesCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesMatchesCell_TVC")
        matchListAPI()
    }

}


extension TeamPage_ScheduleScreen_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return matchTeamMatchList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesMatchesCell_TVC") as! SeriesMatchesCell_TVC
        cell.updateCellFont()
        cell.selectionStyle = .none
        
        let data = matchTeamMatchList[indexPath.row]
        if(data.isHeaderCell == true) {
            cell.viewDateSection.isHidden = false
        }else{
            cell.viewDateSection.isHidden = true
        }
        
        cell.lbl_Date.text = data.title
        let imageId_A = Int64(Double(data.matchInfo?.team1?.imageID?.value ?? "") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
            cell.imgTeamA.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lbl_TeamA.text = data.matchInfo?.team1?.teamSName?.value ?? ""
        cell.lbl_TeamAScore.text = ""
        
        
        let imageId_B = Int64(Double(data.matchInfo?.team2?.imageID?.value ?? "") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_B)/i.jpg?p=thumb&d=large") {
            cell.imgTeamB.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lbl_TeamB.text = data.matchInfo?.team2?.teamSName?.value ?? ""
        cell.lbl_TeamAScore.text = ""
        
        cell.lbl_MatchStatus.text = data.matchInfo?.status?.value ?? ""
        
        
        
        
        
        return cell
    }
    

}

extension TeamPage_ScheduleScreen_VC {
    
    func matchListAPI() {
        let urlStr = UrlConstant().teamURL + "\(matchId)/schedule"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.teamScheduleListModel = try! JSONDecoder().decode(TeamScheduleListModel.self, from: data!)
                    DispatchQueue.main.async {
                        
                        for item in self.teamScheduleListModel?.teamMatchesData ?? [] {
                            for i in 0..<(item?.matchDetailsMap?.match?.count ?? 0){
                                let dataItem = item?.matchDetailsMap?.match?[i]
                                let matchTeamMatch: MatchTeamMatch = MatchTeamMatch(
                                    title: i == 0 ? "\(item?.matchDetailsMap?.key?.value ?? "")" : "",
                                    isHeaderCell: i == 0 ? true : false,
                                    matchInfo: dataItem?.matchInfo
                                )
                                self.matchTeamMatchList.append(matchTeamMatch)
                            }
                        }
                        
                        self.tbl_SquadsList.reloadData()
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


struct MatchTeamMatch {
    var title: String?
    var isHeaderCell: Bool?
    var matchInfo: MatchInfo_TeamSchedule?
}
