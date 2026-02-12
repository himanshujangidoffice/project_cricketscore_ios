//
//  VenuesDetal_MatchesScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 29/08/24.
//

import UIKit

class VenuesDetal_MatchesScreen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var lbl_Details: UILabel!
    @IBOutlet weak var tbl_SquadsList: UITableView!
    var venueId = ""
    var venueMatchesModel: VenueMatchesModel?
    var matchList: [MatchInfo_VenueMatches] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbl_SquadsList.delegate = self
        tbl_SquadsList.dataSource = self
        tbl_SquadsList.register(UINib(nibName: "SeriesMatchesCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesMatchesCell_TVC")
        matchListAPI()
    }

}


extension VenuesDetal_MatchesScreen_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return matchList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesMatchesCell_TVC") as! SeriesMatchesCell_TVC
        cell.updateCellFont()
        cell.selectionStyle = .none
        
        let data = matchList[indexPath.row]
        cell.viewDateSection.isHidden = true
        
        cell.lbl_Date.text = data.matchDesc?.value ?? ""
        let imageId_A = Int64(Double(data.team1?.imageID?.value ?? "") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
            cell.imgTeamA.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lbl_TeamA.text = data.team1?.teamSName?.value ?? ""
        cell.lbl_TeamAScore.text = ""
        
        
        let imageId_B = Int64(Double(data.team2?.imageID?.value ?? "") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_B)/i.jpg?p=thumb&d=large") {
            cell.imgTeamB.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lbl_TeamB.text = data.team2?.teamSName?.value ?? ""
        cell.lbl_TeamAScore.text = ""
        
        cell.lbl_MatchStatus.text = data.status?.value ?? ""
        return cell
    }
    

}

extension VenuesDetal_MatchesScreen_VC {
    
    func matchListAPI() {
        let urlStr = UrlConstant().venueURL + "\(venueId)/matches"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.venueMatchesModel = try! JSONDecoder().decode(VenueMatchesModel.self, from: data!)
                    DispatchQueue.main.async {
                        //self.lbl_Details.text = ""
                        for item in self.venueMatchesModel?.matchDetails ?? [] {
                            for i in 0..<(item?.matchDetailsMap?.match?.count ?? 0){
                                guard let dataItem = item?.matchDetailsMap?.match?[i]?.matchInfo else {
                                    return
                                }
                                self.matchList.append(dataItem)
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



