//
//  ArchivesDetail_WomenScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 03/09/24.
//

import UIKit

class ArchivesDetail_WomenScreen_VC: UIViewController {

    @IBOutlet weak var tblSeriesList: UITableView!
    
    var archiveDetailsModel: ArchiveDetailsModel?
    var archiveDetailsModel_List:[ArchiveDetailsList] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tblSeriesList.delegate = self
        tblSeriesList.dataSource = self
        tblSeriesList.register(UINib(nibName: "HeaderCell_TVC", bundle: nil), forCellReuseIdentifier: "HeaderCell_TVC")
        tblSeriesList.register(UINib(nibName: "SeriesDetailCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesDetailCell_TVC")
        
        Archive_WomenAPI()
    }
    
    

}


extension ArchivesDetail_WomenScreen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return archiveDetailsModel_List.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let data = archiveDetailsModel_List[indexPath.row]
        if(data.isHeader == true) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "HeaderCell_TVC", for: indexPath) as! HeaderCell_TVC
            cell.selectionStyle = .none
            cell.lbl_Title.setRobotoFont(style: ._400, size: 14)
            cell.lbl_Title.text = data.title
            return cell
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesDetailCell_TVC", for: indexPath) as! SeriesDetailCell_TVC
            cell.selectionStyle = .none
            cell.lbl_MatchDetail.setRobotoFont(style: ._400, size: 15)
            cell.lbl_Date.setRobotoFont(style: ._400, size: 13.5)
            
            cell.lbl_MatchDetail.text = data.seriesArchiveDetails?.name?.value ?? ""
            let startDate = timeStampConverter(timestampString: data.seriesArchiveDetails?.startDt?.value ?? "")
            let endDate = timeStampConverter(timestampString: data.seriesArchiveDetails?.endDt?.value ?? "")
            cell.lbl_Date.text = "\(startDate) - \(endDate)"
            return cell
        }
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let data = archiveDetailsModel_List[indexPath.row]
        if(data.isHeader != true) {
            let story = UIStoryboard(name: "SeriesPage", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "SeriesPageMainScreen_VC") as! SeriesPageMainScreen_VC
            vc.matchId = "\(Int64(Double("\(data.seriesArchiveDetails?.id?.value ?? "0")") ?? 0))"
            vc.seriesName = "\(data.seriesArchiveDetails?.name?.value ?? "")"
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
}


extension ArchivesDetail_WomenScreen_VC {
    
    func Archive_WomenAPI() {
        let urlStr = UrlConstant().womenArchivesDetailURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.archiveDetailsModel = try! JSONDecoder().decode(ArchiveDetailsModel.self, from: data!)
                    DispatchQueue.main.async {
                        for item in self.archiveDetailsModel?.seriesMapProto ?? [] {
                            
                            let data: ArchiveDetailsList = ArchiveDetailsList(
                                isHeader: true,
                                title: item?.date?.value ?? ""
                            )
                            self.archiveDetailsModel_List.append(data)
                            
                            for item2 in item?.series ?? [] {
                                let data: ArchiveDetailsList = ArchiveDetailsList(
                                    isHeader: false,
                                    title: "",
                                    seriesArchiveDetails: item2
                                )
                                self.archiveDetailsModel_List.append(data)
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


//var teamRankingList : [RankingModel] = [
//    RankingModel(name: "ODI", type: "1"),
//    RankingModel(name: "Test", type: "2"),
//    RankingModel(name: "T20", type: "3")
//]
//
//var playerRankingList : [RankingModel] = [
//    RankingModel(name: "Test Batsman", type: "1"),
//    RankingModel(name: "Test Bowlers", type: "2"),
//    RankingModel(name: "Test Allrounders", type: "3"),
//    RankingModel(name: "ODI Batsman", type: "4"),
//    RankingModel(name: "ODI Bowlers", type: "5"),
//    RankingModel(name: "ODI Allrounders", type: "6"),
//    RankingModel(name: "T20 Batsman", type: "7"),
//    RankingModel(name: "T20 Bowlers", type: "8"),
//    RankingModel(name: "T20 Allrounders", type: "9"),
//    RankingModel(name: "Women's ODI Batsman", type: "10"),
//    RankingModel(name: "Women's Bowlers", type: "11"),
//    RankingModel(name: "Women's Allrounders", type: "12"),
//    RankingModel(name: "Women's Batsman", type: "13"),
//    RankingModel(name: "Women's Bowlers", type: "14"),
//    RankingModel(name: "Women's Allrounders", type: "15")
//]
