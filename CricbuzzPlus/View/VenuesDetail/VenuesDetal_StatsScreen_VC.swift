//
//  VenuesDetal_StatsScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 29/08/24.
//

import UIKit

class VenuesDetal_StatsScreen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tbl_VenueStatsList: UITableView!
    var venueId = ""
    var venueStatsModel: VenueStatsModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbl_VenueStatsList.delegate = self
        tbl_VenueStatsList.dataSource = self
        tbl_VenueStatsList.register(UINib(nibName: "VenueStatsCell_TVC", bundle: nil), forCellReuseIdentifier: "VenueStatsCell_TVC")
        venueStatsAPI()
    }

}


extension VenuesDetal_StatsScreen_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return venueStatsModel?.venueStats?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "VenueStatsCell_TVC") as! VenueStatsCell_TVC
        cell.selectionStyle = .none
        
        let data = venueStatsModel?.venueStats?[indexPath.row]
        cell.lblCategory.text = data?.key?.value ?? ""
        cell.lblDetails.text = data?.value?.value ?? ""
        
        
        
        
        return cell
    }
    

}

extension VenuesDetal_StatsScreen_VC {
    
    func venueStatsAPI() {
        let urlStr = UrlConstant().venueURL + "\(venueId)/stats"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.venueStatsModel = try! JSONDecoder().decode(VenueStatsModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.tbl_VenueStatsList.reloadData()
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

struct VenueStatsModel: Codable {
    let venueStats: [VenueStat?]?
}

struct VenueStat: Codable {
    let key, value: DynamicObject?
}
