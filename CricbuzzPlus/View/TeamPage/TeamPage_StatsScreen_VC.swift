//
//  TeamPage_StatsScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import UIKit

class TeamPage_StatsScreen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    
    @IBOutlet weak var tbl_StateList: UITableView!
    var matchId = ""
    var seriesStateListModel: SeriesStateListModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbl_StateList.delegate = self
        tbl_StateList.dataSource = self
        tbl_StateList.register(UINib(nibName: "SeriesStateCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesStateCell_TVC")
        
        teamStateListAPI()
    }

}


extension TeamPage_StatsScreen_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.seriesStateListModel?.types?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesStateCell_TVC") as! SeriesStateCell_TVC
        cell.selectionStyle = .none
        cell.lbl_Title.text = self.seriesStateListModel?.types?[indexPath.row]?.header?.value ?? ""
        
        
        
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let  story = UIStoryboard(name: "SeriesPage", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "SeriesStatsDetailScreen_VC") as! SeriesStatsDetailScreen_VC
        vc.matchId = matchId
        vc.stateTypeValue = .TeamType
        vc.titleValue = self.seriesStateListModel?.types?[indexPath.row]?.header?.value ?? ""
        vc.stateType = self.seriesStateListModel?.types?[indexPath.row]?.value?.value ?? ""
        self.navigationController?.pushViewController(vc, animated: true)
    }
    

}

extension TeamPage_StatsScreen_VC {
    
    func teamStateListAPI() {
        let urlStr = UrlConstant().teamURL + "\(matchId)/stats"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.seriesStateListModel = try! JSONDecoder().decode(SeriesStateListModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.tbl_StateList.reloadData()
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
