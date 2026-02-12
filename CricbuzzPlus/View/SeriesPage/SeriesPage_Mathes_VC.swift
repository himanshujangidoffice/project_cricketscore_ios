//
//  SeriesPage_Mathes_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 15/08/24.
//

import UIKit

class SeriesPage_Mathes_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tbl_SquadsList: UITableView!
    var matchId = ""
    var seriesMatchListModel: SeriesMatchListModel?
    var matchSeriesMatch: [MatchSeriesMatch] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbl_SquadsList.delegate = self
        tbl_SquadsList.dataSource = self
        tbl_SquadsList.register(UINib(nibName: "SeriesMatchesCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesMatchesCell_TVC")
        matchListAPI()
    }

}


extension SeriesPage_Mathes_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return matchSeriesMatch.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesMatchesCell_TVC") as! SeriesMatchesCell_TVC
        cell.updateCellFont()
        cell.selectionStyle = .none
        
        let data = matchSeriesMatch[indexPath.row]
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
        let run_A = Int64(Double(data.matchScore?.team1Score?.inngs1?.runs?.value ?? "0") ?? 0)
        let wicket_A = Int64(Double(data.matchScore?.team1Score?.inngs1?.wickets?.value ?? "0") ?? 0)
        let over_A = data.matchScore?.team1Score?.inngs1?.overs?.value ?? "0"
        cell.lbl_TeamAScore.text = "\(run_A)-\(wicket_A) (\(over_A))"
        
        
        let imageId_B = Int64(Double(data.matchInfo?.team2?.imageID?.value ?? "") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_B)/i.jpg?p=thumb&d=large") {
            cell.imgTeamB.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lbl_TeamB.text = data.matchInfo?.team2?.teamSName?.value ?? ""
        let run_B = Int64(Double(data.matchScore?.team2Score?.inngs1?.runs?.value ?? "0") ?? 0)
        let wicket_B = Int64(Double(data.matchScore?.team2Score?.inngs1?.wickets?.value ?? "0") ?? 0)
        let over_B = data.matchScore?.team2Score?.inngs1?.overs?.value ?? "0"
        cell.lbl_TeamBScore.text = "\(run_B)-\(wicket_B) (\(over_B))"
        
        cell.lbl_MatchStatus.text = data.matchInfo?.status?.value ?? ""
        
        
        
        return cell
    }
    

}

extension SeriesPage_Mathes_VC {
    
    func matchListAPI() {
        let urlStr = UrlConstant().seriesURL + "\(matchId)"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.seriesMatchListModel = try! JSONDecoder().decode(SeriesMatchListModel.self, from: data!)
                    DispatchQueue.main.async {
                        
                        for item in self.seriesMatchListModel?.matchDetails ?? [] {
                            for i in 0..<(item?.matchDetailsMap?.match?.count ?? 0){
                                let dataItem = item?.matchDetailsMap?.match?[i]
                                let matchSeriesMatchData: MatchSeriesMatch = MatchSeriesMatch(
                                    title: i == 0 ? "\(item?.matchDetailsMap?.key?.value ?? "")" : "",
                                    isHeaderCell: i == 0 ? true : false,
                                    matchInfo: dataItem?.matchInfo,
                                    matchScore: dataItem?.matchScore
                                )
                                self.matchSeriesMatch.append(matchSeriesMatchData)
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


struct MatchSeriesMatch {
    var title: String?
    var isHeaderCell: Bool?
    var matchInfo: MatchInfo_SeriesMatch?
    var matchScore: MatchScore_SeriesMatch?
}
