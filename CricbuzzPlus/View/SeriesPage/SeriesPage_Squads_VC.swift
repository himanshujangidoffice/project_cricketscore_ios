//
//  SeriesPage_Squads_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 15/08/24.
//

import UIKit

class SeriesPage_Squads_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tbl_SquadsList: UITableView!
    var matchId = ""
    var seriesSquadsListModel: SeriesSquadsListModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbl_SquadsList.delegate = self
        tbl_SquadsList.dataSource = self
        tbl_SquadsList.register(UINib(nibName: "SeriesStateCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesStateCell_TVC")
        stateListAPI()
    }

}


extension SeriesPage_Squads_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.seriesSquadsListModel?.squads?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesStateCell_TVC") as! SeriesStateCell_TVC
        cell.selectionStyle = .none
        
        let isHeader = self.seriesSquadsListModel?.squads?[indexPath.row]?.isHeader?.value ?? ""
        if(isHeader == "true") {
            cell.heightMainCard.constant = 40
            cell.viewMainCard.backgroundColor = UIColor(named: "F0F0F0")
            cell.lbl_Title.setRobotoFont(style: ._400, size: 14)
            cell.lbl_Title.text = "\(self.seriesSquadsListModel?.squads?[indexPath.row]?.squadType?.value ?? "")".uppercased()
        }else{
            cell.heightMainCard.constant = 55
            cell.viewMainCard.backgroundColor = UIColor(named: "white_FFFFFF")
            cell.lbl_Title.setRobotoFont(style: ._400, size: 15.5)
            cell.lbl_Title.text = self.seriesSquadsListModel?.squads?[indexPath.row]?.squadType?.value ?? ""
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let isHeader = self.seriesSquadsListModel?.squads?[indexPath.row]?.isHeader?.value ?? ""
        let squadId = Int64(Double(self.seriesSquadsListModel?.squads?[indexPath.row]?.squadID?.value ?? "0") ?? 0)
        if(isHeader != "true") {
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "SeriesSquadsPlayerScreen_VC") as! SeriesSquadsPlayerScreen_VC
            vc.matchId = matchId
            vc.squadId = "\(squadId)"
            vc.titleValue = self.seriesSquadsListModel?.squads?[indexPath.row]?.squadType?.value ?? ""
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    

}

extension SeriesPage_Squads_VC {
    
    func stateListAPI() {
        let urlStr = UrlConstant().seriesURL + "\(matchId)/squads"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.seriesSquadsListModel = try! JSONDecoder().decode(SeriesSquadsListModel.self, from: data!)
                    DispatchQueue.main.async {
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
