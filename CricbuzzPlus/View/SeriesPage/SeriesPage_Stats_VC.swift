//
//  SeriesPage_Stats_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 15/08/24.
//

import UIKit

class SeriesPage_Stats_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tbl_StateList: UITableView!
    var matchId = ""
    var seriesStateListModel: SeriesStateListModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbl_StateList.delegate = self
        tbl_StateList.dataSource = self
        tbl_StateList.register(UINib(nibName: "SeriesStateCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesStateCell_TVC")
        stateListAPI()
    }

}


extension SeriesPage_Stats_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.seriesStateListModel?.types?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesStateCell_TVC") as! SeriesStateCell_TVC
        cell.selectionStyle = .none
        
        let value = self.seriesStateListModel?.types?[indexPath.row]?.value?.value ?? ""
        if(value == "") {
            cell.heightMainCard.constant = 40
            cell.viewMainCard.backgroundColor = UIColor(named: "F0F0F0")
            cell.lbl_Title.setRobotoFont(style: ._400, size: 14)
            cell.lbl_Title.text = "\(self.seriesStateListModel?.types?[indexPath.row]?.header?.value ?? "")".uppercased()
        }else{
            cell.heightMainCard.constant = 55
            cell.viewMainCard.backgroundColor = UIColor(named: "white_FFFFFF")
            cell.lbl_Title.setRobotoFont(style: ._400, size: 15.5)
            cell.lbl_Title.text = self.seriesStateListModel?.types?[indexPath.row]?.header?.value ?? ""
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "SeriesStatsDetailScreen_VC") as! SeriesStatsDetailScreen_VC
        vc.matchId = matchId
        vc.titleValue = self.seriesStateListModel?.types?[indexPath.row]?.header?.value ?? ""
        vc.stateType = self.seriesStateListModel?.types?[indexPath.row]?.value?.value ?? ""
        self.navigationController?.pushViewController(vc, animated: true)
    }
    

}

extension SeriesPage_Stats_VC {
    
    func stateListAPI() {
        let urlStr = UrlConstant().seriesURL + "\(matchId)/stats"
        print("urlStr - \(urlStr)")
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
