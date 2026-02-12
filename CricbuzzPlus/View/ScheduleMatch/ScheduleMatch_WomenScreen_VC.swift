//
//  ScheduleMatch_WomenScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 03/09/24.
//

import UIKit

class ScheduleMatch_WomenScreen_VC: UIViewController {
    
    @IBOutlet weak var tblSeriesList: UITableView!
    
    var scheduleListModel: ScheduleListModel?
    var scheduleListModelArray: [ScheduleListModelArray] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tblSeriesList.delegate = self
        tblSeriesList.dataSource = self
        tblSeriesList.register(UINib(nibName: "ScheduleMainHeadingCell_TVC", bundle: nil), forCellReuseIdentifier: "ScheduleMainHeadingCell_TVC")
        tblSeriesList.register(UINib(nibName: "ScheduleSubHeadingCell_TVC", bundle: nil), forCellReuseIdentifier: "ScheduleSubHeadingCell_TVC")
        tblSeriesList.register(UINib(nibName: "ScheduleDetailCell_TVC", bundle: nil), forCellReuseIdentifier: "ScheduleDetailCell_TVC")

        getScheduleList()
    }
    
    
    
}

extension ScheduleMatch_WomenScreen_VC: UITableViewDelegate, UITableViewDataSource  {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return scheduleListModelArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let data = scheduleListModelArray[indexPath.row]
        switch data.cellType {
        case .MainTitle:
            let cell = tableView.dequeueReusableCell(withIdentifier: "ScheduleMainHeadingCell_TVC") as! ScheduleMainHeadingCell_TVC
            cell.lblTitle.setRobotoFont(style: ._700, size: 16)
            cell.lblTitle.text = data.mainTitle
            return cell
        case .SubTitle:
            let cell = tableView.dequeueReusableCell(withIdentifier: "ScheduleSubHeadingCell_TVC") as! ScheduleSubHeadingCell_TVC
            cell.lblTitle.setRobotoFont(style: ._400, size: 14)
            cell.lblTitle.text = data.subTitel
            return cell
        case .DetailCEll:
            let cell = tableView.dequeueReusableCell(withIdentifier: "ScheduleDetailCell_TVC") as! ScheduleDetailCell_TVC
            cell.lblLocation.setRobotoFont(style: ._400, size: 12)
            cell.lblTeamA.setRobotoFont(style: ._400, size: 14)
            cell.lblTeamB.setRobotoFont(style: ._400, size: 14)
            cell.lblTime.setRobotoFont(style: ._400, size: 14)
            cell.lblLocation.text = "\(data.matchInfo?.matchDesc?.value ?? "") \(data.matchInfo?.venueInfo.city?.value ?? "")"
            let imageId_A = Int64(Double("\(data.matchInfo?.team1.imageID?.value ?? "0")") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
                cell.imgTeamA.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            let imageId_B = Int64(Double("\(data.matchInfo?.team2.imageID?.value ?? "0")") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_B)/i.jpg?p=thumb&d=large") {
                cell.imgTeamB.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.lblTeamA.text = data.matchInfo?.team1.teamName?.value ?? ""
            cell.lblTeamB.text = data.matchInfo?.team2.teamName?.value ?? ""
            
            let endDate = data.matchInfo?.endDate?.value ?? ""
            let startDate = data.matchInfo?.startDate?.value ?? ""
            //cell.lblTime.text = timeStampConverter_OnlyTime(timestampString: endDate)
            cell.lblTime.text = timeStampConverter_OnlyTime(timestampString: startDate)
            return cell
        }
        
    }
    
}


extension ScheduleMatch_WomenScreen_VC {
    
    func getScheduleList() {
        let urlStr = UrlConstant().womenScheduleMatchURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    guard let data = data else {
                        return
                    }
                    self.scheduleListModel = try! JSONDecoder().decode(ScheduleListModel.self, from: data)
                    
                    DispatchQueue.main.async {
                        for item in self.scheduleListModel?.matchScheduleMap ?? [] {
                            
                            let data = ScheduleListModelArray(
                                cellType: .MainTitle,
                                mainTitle: item?.scheduleAdWrapper.date?.value ?? ""
                            )
                            self.scheduleListModelArray.append(data)
                            
                            for item2 in item?.scheduleAdWrapper.matchScheduleList ?? [] {
                                let data = ScheduleListModelArray(
                                    cellType: .SubTitle,
                                    subTitel: item2?.seriesName?.value ?? ""
                                )
                                self.scheduleListModelArray.append(data)
                                
                                for item3 in item2?.matchInfo ?? [] {
                                    let data = ScheduleListModelArray(
                                        cellType: .DetailCEll,
                                        matchInfo: item3
                                    )
                                    self.scheduleListModelArray.append(data)
                                }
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
