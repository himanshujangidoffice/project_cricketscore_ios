//
//  SeriesPage_Venues_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 15/08/24.
//

import UIKit

class SeriesPage_Venues_VC: UIViewController {

    @IBOutlet weak var tbl_VenuesList: UITableView!
    var matchId = ""
    var seriesVenuesListModel: SeriesVenuesListModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbl_VenuesList.delegate = self
        tbl_VenuesList.dataSource = self
        tbl_VenuesList.register(UINib(nibName: "SeriesVenuesCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesVenuesCell_TVC")
        venueListAPI()
    }
    
}

extension SeriesPage_Venues_VC: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return seriesVenuesListModel?.seriesVenue.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesVenuesCell_TVC") as! SeriesVenuesCell_TVC
        cell.selectionStyle = .none
        cell.updateFont()
        let data = seriesVenuesListModel?.seriesVenue[indexPath.row]
        let imageId = Int64(Double(data?.imageID?.value ?? "0") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId)/i.jpg?p=thumb&d=large") {
            print("url - \(url)")
            cell.imgVenue.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lbl_Title.text = data?.ground?.value ?? ""
        cell.lbl_City.text = data?.city?.value ?? ""
        
        
        
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let stroy = UIStoryboard(name: "VenuesDetail", bundle: nil)
        let vc = stroy.instantiateViewController(withIdentifier: "VenuesDetal_MainScreen_VC") as! VenuesDetal_MainScreen_VC
        vc.venueId = "\(Int(Double(seriesVenuesListModel?.seriesVenue[indexPath.row]?.id?.value ?? "0") ?? 0))"
        vc.vanueTitle = "\(seriesVenuesListModel?.seriesVenue[indexPath.row]?.ground?.value ?? "0")"
        self.navigationController?.pushViewController(vc, animated: true)
    }
    

}

extension SeriesPage_Venues_VC {
    
    func venueListAPI() {
        let urlStr = UrlConstant().seriesURL + "\(matchId)/venues"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.seriesVenuesListModel = try! JSONDecoder().decode(SeriesVenuesListModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.tbl_VenuesList.reloadData()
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
