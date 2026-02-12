//
//  SeriesPage_Table_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 15/08/24.
//

import UIKit

class SeriesPage_Table_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tbl_SquadsList: UITableView!
    var matchId = ""
    var seriesPointListModel: SeriesPointListModel?
    var pointsTableInfoList: [PointsTableInfo] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbl_SquadsList.delegate = self
        tbl_SquadsList.dataSource = self
        tbl_SquadsList.register(UINib(nibName: "SeriesPointCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesPointCell_TVC")
        pointTableAPI()
    }

}


extension SeriesPage_Table_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return pointsTableInfoList.count + 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesPointCell_TVC") as! SeriesPointCell_TVC
        cell.updateFont()
        cell.selectionStyle = .none
        if(indexPath.row == 0) {
            cell.viewTitle.isHidden = false
            cell.viewDetail.isHidden = true
        }else{
            cell.viewTitle.isHidden = true
            cell.viewDetail.isHidden = false
            
            let imageId_A = Int64(Double("\(pointsTableInfoList[indexPath.row-1].teamImageID?.value ?? "")") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
                cell.imgTeam.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            
            cell.lblTeam_Value.text = pointsTableInfoList[indexPath.row-1].teamName?.value ?? ""
            cell.lblMatchesPlayed_Value.text = "\(Int(Double(pointsTableInfoList[indexPath.row-1].matchesPlayed?.value ?? "0") ?? 0))"
            cell.lblMatchesWon_Value.text = "\(Int(Double(pointsTableInfoList[indexPath.row-1].matchesWon?.value ?? "0") ?? 0))"
            cell.lblMatchesLost_Value.text = "\(Int(Double(pointsTableInfoList[indexPath.row-1].matchesLost?.value ?? "0") ?? 0))"
            cell.lblNoRes_Value.text = "\(Int(Double(pointsTableInfoList[indexPath.row-1].noRes?.value ?? "0") ?? 0))"
            cell.lblPoints_Value.text = "\(Int(Double(pointsTableInfoList[indexPath.row-1].points?.value ?? "0") ?? 0))"
            cell.lblNRR_Value.text = pointsTableInfoList[indexPath.row-1].nrr?.value ?? ""
        }

        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    

}

extension SeriesPage_Table_VC {
    
    func pointTableAPI() {
        let urlStr = UrlConstant().seriesURL + "\(matchId)/pointtable"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.seriesPointListModel = try! JSONDecoder().decode(SeriesPointListModel.self, from: data!)
                    DispatchQueue.main.async {
                        print(self.seriesPointListModel!.pointsTable ?? [])
                        for item in self.seriesPointListModel?.pointsTable ?? [] {
                            print(item)
                            self.pointsTableInfoList.append(contentsOf: item?.pointsTableInfo ?? [])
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
