//
//  SeriesStatsDetailScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import UIKit
import DropDown

enum StateType {
    case SeriesType
    case TeamType
}

class SeriesStatsDetailScreen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var lblAppliedFilter: UILabel!
    @IBOutlet weak var lblFormate: UILabel!
    
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var tblBattingList: UITableView!
    @IBOutlet weak var lbl_PlayerStatus: UILabel!
    @IBOutlet weak var lbl_Test: UILabel!
    @IBOutlet weak var lbl_ODI: UILabel!
    @IBOutlet weak var lbl_T20I: UILabel!
    @IBOutlet weak var lbl_IPL: UILabel!
    
    @IBOutlet weak var viewAppliedFilet: UIView!
    @IBOutlet weak var lbl_filter: UILabel!
    
    var matchId = ""
    var stateType = ""
    var titleValue = ""
    var stateTypeValue:StateType = .SeriesType
    
    var dropdownListTeam = DropDown()
    var matchTypeId:[String] = []
    var matchTypeDesc:[String] = []
    
    var seriesStatsDetailModel: SeriesStatsDetailModel?
    var teamStatDetailListModel: TeamStatDetailListModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblTitle.setRobotoFont(style: ._500, size: 18)
        lblTitle.text = titleValue
        
        lblAppliedFilter.setRobotoFont(style: ._500, size: 14)
        lblFormate.setRobotoFont(style: ._400, size: 14)
        lbl_filter.setRobotoFont(style: ._500, size: 12)
        
        
        lbl_PlayerStatus.setRobotoFont(style: ._500, size: 14)
        lbl_Test.setRobotoFont(style: ._400, size: 14)
        lbl_ODI.setRobotoFont(style: ._400, size: 14)
        lbl_T20I.setRobotoFont(style: ._400, size: 14)
        lbl_IPL.setRobotoFont(style: ._400, size: 14)
        
        viewAppliedFilet.layer.cornerRadius = 8
        
        tblBattingList.delegate = self
        tblBattingList.dataSource = self
        tblBattingList.register(UINib(nibName: "SeriesStatsDetailCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesStatsDetailCell_TVC")
        squadePlayerBowlingListAPI()
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    @IBAction func actionDropDown(_ sender: UIButton) {
        dropdownListTeam.show()
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if(stateTypeValue == .SeriesType) {
            return seriesStatsDetailModel?.odiStatsList?.values?.count ?? 0
        }else{
            return teamStatDetailListModel?.values?.count ?? 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesStatsDetailCell_TVC") as! SeriesStatsDetailCell_TVC
        cell.viewMainCard.updateCornerRadius(cornerRadius: 0)
        
        if(stateTypeValue == .SeriesType) {
            let data = seriesStatsDetailModel?.odiStatsList?.values?[indexPath.row]
            
            let text = data?.values[1]?.value ?? ""
            let attributedString = NSAttributedString(
                string: text,
                attributes: [
                    .font: UIFont.systemFont(ofSize: 14, weight: .bold),
                    .foregroundColor: UIColor(named: "1A6990")!
                ]
            )
            
            cell.lbl_Type.attributedText = attributedString
            cell.lbl_Test.text = data?.values[2]?.value ?? ""
            cell.lbl_Odi.text = data?.values[3]?.value ?? ""
            cell.lbl_T20.text = data?.values[4]?.value ?? ""
            cell.lbl_IPL.text = data?.values[5]?.value ?? ""
            
            
            
            cell.lbl_Type.setRobotoFont(style: ._500, size: 14)
            cell.lbl_Test.setRobotoFont(style: ._400, size: 14)
            cell.lbl_Odi.setRobotoFont(style: ._400, size: 14)
            cell.lbl_T20.setRobotoFont(style: ._400, size: 14)
            cell.lbl_IPL.setRobotoFont(style: ._400, size: 14)
  
        }else{
            let data = teamStatDetailListModel?.values?[indexPath.row]
            
            let text = data?.values?[1]?.value ?? ""
            let attributedString = NSAttributedString(
                string: text,
                attributes: [
                    .font: UIFont.systemFont(ofSize: 14, weight: .bold),
                    .foregroundColor: UIColor(named: "1A6990")!
                ]
            )
            
            cell.lbl_Type.attributedText = attributedString
            cell.lbl_Test.text = data?.values?[2]?.value ?? ""
            cell.lbl_Odi.text = data?.values?[3]?.value ?? ""
            cell.lbl_T20.text = data?.values?[4]?.value ?? ""
            cell.lbl_IPL.text = data?.values?[5]?.value ?? ""
            
            cell.lbl_Type.setRobotoFont(style: ._500, size: 14)
            cell.lbl_Test.setRobotoFont(style: ._400, size: 14)
            cell.lbl_Odi.setRobotoFont(style: ._400, size: 14)
            cell.lbl_T20.setRobotoFont(style: ._400, size: 14)
            cell.lbl_IPL.setRobotoFont(style: ._400, size: 14)
        }
        
        
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if(stateTypeValue == .SeriesType) {
            let data = seriesStatsDetailModel?.odiStatsList?.values?[indexPath.row]
            let story = UIStoryboard(name: "PlayerDetail", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "PlayerDetailMainScreen_VC") as! PlayerDetailMainScreen_VC
            vc.playerId = "\(Int64(Double(data?.values[0]?.value ?? "") ?? 0))"
            vc.matchID = matchId
            
            vc.playerTitle = "Null"
            self.navigationController?.pushViewController(vc, animated: true)
        }else{
            let data = teamStatDetailListModel?.values?[indexPath.row]
            let story = UIStoryboard(name: "PlayerDetail", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "PlayerDetailMainScreen_VC") as! PlayerDetailMainScreen_VC
            vc.playerId = "\(Int64(Double(data?.values?[0]?.value ?? "") ?? 0))"
            vc.matchID = matchId
            vc.playerTitle = "Null"
            self.navigationController?.pushViewController(vc, animated: true)
        }
        
    }

}

extension SeriesStatsDetailScreen_VC {
    
    func squadePlayerBowlingListAPI() {
        
        let urlStr = (stateTypeValue == .SeriesType) ? (UrlConstant().seriesURL + "\(matchId)/stats?statType=\(stateType)") : (UrlConstant().teamURL + "\(matchId)/stats?stateType=\(stateType)")
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    if(self.stateTypeValue == .SeriesType) {
                        self.seriesStatsDetailModel = try! JSONDecoder().decode(SeriesStatsDetailModel.self, from: data!)
                        DispatchQueue.main.async { [self] in
                            lbl_PlayerStatus.text = seriesStatsDetailModel?.odiStatsList?.headers[0]?.value ?? ""
                            lbl_Test.text = seriesStatsDetailModel?.odiStatsList?.headers[1]?.value ?? ""
                            lbl_ODI.text = seriesStatsDetailModel?.odiStatsList?.headers[2]?.value ?? ""
                            lbl_T20I.text = seriesStatsDetailModel?.odiStatsList?.headers[3]?.value ?? ""
                            lbl_IPL.text = seriesStatsDetailModel?.odiStatsList?.headers[4]?.value ?? ""
                            
                            tblBattingList.reloadData()
                            
                            for item in self.seriesStatsDetailModel?.filter?.matchtype ?? [] {
                                lbl_filter.text = self.seriesStatsDetailModel?.filter?.matchtype?[0]?.matchTypeDesc?.value ?? ""
                                
                                matchTypeId.append(item?.matchTypeID?.value ?? "")
                                matchTypeDesc.append(item?.matchTypeDesc?.value ?? "")
                            }
                            
                            self.dropdownListTeam.anchorView = self.viewAppliedFilet
                            self.dropdownListTeam.dataSource = self.matchTypeDesc
                            self.dropdownListTeam.bottomOffset = CGPoint(x: 0, y: (self.dropdownListTeam.anchorView?.plainView.bounds.height)!)
                            self.dropdownListTeam.topOffset = CGPoint(x: 0, y: -(self.dropdownListTeam.anchorView?.plainView.bounds.height)!)
                            self.dropdownListTeam.selectionAction = {(index:Int,item:String) in
                                print("index: \(index) - item: \(item)")
                                self.lbl_filter.text = item
                            }
                        }
                    }else {
                        self.teamStatDetailListModel = try! JSONDecoder().decode(TeamStatDetailListModel.self, from: data!)
                        DispatchQueue.main.async { [self] in
                            lbl_PlayerStatus.text = teamStatDetailListModel?.headers?[0]?.value ?? ""
                            lbl_Test.text = teamStatDetailListModel?.headers?[1]?.value ?? ""
                            lbl_ODI.text = teamStatDetailListModel?.headers?[2]?.value ?? ""
                            lbl_T20I.text = teamStatDetailListModel?.headers?[3]?.value ?? ""
                            lbl_IPL.text = teamStatDetailListModel?.headers?[4]?.value ?? ""
                            
                            tblBattingList.reloadData()
                            
                            for item in self.teamStatDetailListModel?.filter?.matchtype ?? [] {
                                lbl_filter.text = self.teamStatDetailListModel?.filter?.matchtype?[0]?.matchTypeDesc?.value ?? ""
                                
                                matchTypeId.append(item?.matchTypeID?.value ?? "")
                                matchTypeDesc.append(item?.matchTypeDesc?.value ?? "")
                            }
                            
                            self.dropdownListTeam.anchorView = self.viewAppliedFilet
                            self.dropdownListTeam.dataSource = self.matchTypeDesc
                            self.dropdownListTeam.bottomOffset = CGPoint(x: 0, y: (self.dropdownListTeam.anchorView?.plainView.bounds.height)!)
                            self.dropdownListTeam.topOffset = CGPoint(x: 0, y: -(self.dropdownListTeam.anchorView?.plainView.bounds.height)!)
                            self.dropdownListTeam.selectionAction = {(index:Int,item:String) in
                                print("index: \(index) - item: \(item)")
                                self.lbl_filter.text = item
                            }
                        }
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


