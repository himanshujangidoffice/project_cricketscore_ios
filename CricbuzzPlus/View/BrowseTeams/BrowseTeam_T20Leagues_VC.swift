//
//  BrowseTeam_T20Leagues_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import UIKit

class BrowseTeam_T20Leagues_VC: UIViewController {

    @IBOutlet weak var tblSeriesList: UITableView!
    
    var browseTeamListModel: BrowseTeamListModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tblSeriesList.delegate = self
        tblSeriesList.dataSource = self
        tblSeriesList.register(UINib(nibName: "HeaderCell_TVC", bundle: nil), forCellReuseIdentifier: "HeaderCell_TVC")
        tblSeriesList.register(UINib(nibName: "BrowseTeamCell_TVC", bundle: nil), forCellReuseIdentifier: "BrowseTeamCell_TVC")
        
        browseSeriesWomenAPI()
    }
    
    

}

extension BrowseTeam_T20Leagues_VC: UITableViewDelegate, UITableViewDataSource  {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return browseTeamListModel?.list.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let data = browseTeamListModel?.list[indexPath.row]
        let isHeader = data?.teamID?.value ?? ""
        
        if(isHeader == "") {
            let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderCell_TVC", for: indexPath) as! HeaderCell_TVC
            cell.selectionStyle = .none
            cell.lbl_Title.setRobotoFont(style: ._400, size: 14)
            cell.lbl_Title.text = "\(data?.teamName?.value ?? "")".uppercased()
            return cell
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "BrowseTeamCell_TVC", for: indexPath) as! BrowseTeamCell_TVC
            cell.selectionStyle = .none
            cell.lbl_TeamName.setRobotoFont(style: ._400, size: 14)
            cell.lbl_TeamName.text = data?.teamName?.value ?? ""
            let imageId_A = Int64(Double("\(data?.imageID?.value ?? "0")") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
                cell.imgCountry.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            
            
            
            
            
            
            return cell
            
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let data = browseTeamListModel?.list[indexPath.row]
        let isHeader = data?.teamID?.value ?? ""
        
        if(isHeader != "") {
            let story = UIStoryboard(name: "TeamPage", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "TeamPageMainScreen_VC") as! TeamPageMainScreen_VC
            vc.matchId = "\(Int(Double(data?.teamID?.value ?? "0") ?? 0))"
            vc.teamName = "\(data?.teamName?.value ?? "")"
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
}


extension BrowseTeam_T20Leagues_VC {
    
    func browseSeriesWomenAPI() {
        let urlStr = UrlConstant().leagueBrowseTeamURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.browseTeamListModel = try! JSONDecoder().decode(BrowseTeamListModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.tblSeriesList.reloadData()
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
