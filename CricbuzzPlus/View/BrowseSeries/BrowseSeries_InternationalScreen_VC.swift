//
//  BrowseSeries_InternationalScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 29/08/24.
//

import UIKit

class BrowseSeries_InternationalScreen_VC: UIViewController {

    @IBOutlet weak var tblSeriesList: UITableView!
    
    var browseSeriesInternational_Model: BrowseSeriesInternational_Model?
    var browseSeriesInternational_List:[BSInternationalCustom_Model] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tblSeriesList.delegate = self
        tblSeriesList.dataSource = self
        tblSeriesList.register(UINib(nibName: "HeaderCell_TVC", bundle: nil), forCellReuseIdentifier: "HeaderCell_TVC")
        tblSeriesList.register(UINib(nibName: "SeriesDetailCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesDetailCell_TVC")
        
        browseSeriesInternationalAPI()
    }
    
    

}

extension BrowseSeries_InternationalScreen_VC: UITableViewDelegate, UITableViewDataSource  {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return browseSeriesInternational_List.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if(browseSeriesInternational_List[indexPath.row].isHeader == true) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderCell_TVC", for: indexPath) as! HeaderCell_TVC
            cell.selectionStyle = .none
            cell.lbl_Title.setRobotoFont(style: ._400, size: 14)
            cell.lbl_Title.text = browseSeriesInternational_List[indexPath.row].titleDate
            return cell
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesDetailCell_TVC", for: indexPath) as! SeriesDetailCell_TVC
            cell.selectionStyle = .none
            cell.lbl_MatchDetail.setRobotoFont(style: ._400, size: 15)
            cell.lbl_Date.setRobotoFont(style: ._400, size: 13.5)
            
            cell.lbl_MatchDetail.text = browseSeriesInternational_List[indexPath.row].title
            cell.lbl_Date.text = browseSeriesInternational_List[indexPath.row].dateStartEnd
            return cell
            
        }
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if(browseSeriesInternational_List[indexPath.row].isHeader != true) {
            let story = UIStoryboard(name: "SeriesPage", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "SeriesPageMainScreen_VC") as! SeriesPageMainScreen_VC
            vc.matchId = "\(browseSeriesInternational_List[indexPath.row].id)"
            vc.seriesName = "\(browseSeriesInternational_List[indexPath.row].title)"
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
}


extension BrowseSeries_InternationalScreen_VC {
    
    func browseSeriesInternationalAPI() {
        let urlStr = UrlConstant().internationalBrowseSeriesURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.browseSeriesInternational_Model = try! JSONDecoder().decode(BrowseSeriesInternational_Model.self, from: data!)
                    DispatchQueue.main.async {
                        for item in self.browseSeriesInternational_Model?.seriesMapProto ?? [] {
                            
                            let data: BSInternationalCustom_Model = BSInternationalCustom_Model(
                                id: 0,
                                isHeader: true,
                                titleDate: "\(item?.date?.value ?? "")",
                                title: "",
                                dateStartEnd: ""
                            )
                            self.browseSeriesInternational_List.append(data)
                            
                            for item2 in item?.series ?? [] {
                                let id = Int64(Double(item2?.id?.value ?? "0") ?? 0)
                                let title = item2?.name?.value ?? "0"
                                let startDate = timeStampConverter(timestampString: item2?.startDt?.value ?? "")
                                let endDate = timeStampConverter(timestampString: item2?.endDt?.value ?? "")
                                
                                let data: BSInternationalCustom_Model = BSInternationalCustom_Model(
                                    id: id,
                                    isHeader: false,
                                    titleDate: "",
                                    title: title,
                                    dateStartEnd: "\(startDate) - \(endDate)"
                                )
                                self.browseSeriesInternational_List.append(data)
                            }
                        }
                        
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
