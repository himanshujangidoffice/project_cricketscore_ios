//
//  PlayerDetail_BattingScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 08/08/24.
//

import UIKit

class PlayerDetail_BattingScreen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tblBattingList: UITableView!
    @IBOutlet weak var lbl_Batting: UILabel!
    @IBOutlet weak var lbl_Test: UILabel!
    @IBOutlet weak var lbl_ODI: UILabel!
    @IBOutlet weak var lbl_T20I: UILabel!
    @IBOutlet weak var lbl_IPL: UILabel!
    var playerId = ""
    
    var browsePlayerBattingModel: BrowsePlayerBattingModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tblBattingList.delegate = self
        tblBattingList.dataSource = self
        tblBattingList.register(UINib(nibName: "PlayerBattingCell_CVC", bundle: nil), forCellReuseIdentifier: "PlayerBattingCell_CVC")
        squadePlayerBattingListAPI()
        
        lbl_Batting.setRobotoFont(style: ._400, size: 14)
        lbl_Test.setRobotoFont(style: ._400, size: 14)
        lbl_ODI.setRobotoFont(style: ._400, size: 14)
        lbl_T20I.setRobotoFont(style: ._400, size: 14)
        lbl_IPL.setRobotoFont(style: ._400, size: 14)
        
        lbl_Test.text = "Test".uppercased()
        lbl_ODI.text = "Odi".uppercased()
        lbl_T20I.text = "T20".uppercased()
        lbl_IPL.text = "Ipl".uppercased()
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return browsePlayerBattingModel?.values.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PlayerBattingCell_CVC") as! PlayerBattingCell_CVC
        cell.viewMainCard.updateCornerRadius(cornerRadius: 0)
        let data = browsePlayerBattingModel?.values[indexPath.row]
        if ((data?.values.count ?? 0) > 4) {
            cell.lbl_Type.text = data?.values[0]?.value ?? ""
            cell.lbl_Test.text = data?.values[1]?.value ?? ""
            cell.lbl_Odi.text = data?.values[2]?.value ?? ""
            cell.lbl_T20.text = data?.values[3]?.value ?? ""
            cell.lbl_IPL.text = data?.values[4]?.value ?? ""
        }
        
        cell.lbl_Type.setRobotoFont(style: ._400, size: 14)
        cell.lbl_Test.setRobotoFont(style: ._400, size: 13.5)
        cell.lbl_Odi.setRobotoFont(style: ._400, size: 13.5)
        cell.lbl_T20.setRobotoFont(style: ._400, size: 13.5)
        cell.lbl_IPL.setRobotoFont(style: ._400, size: 13.5)
        
        return cell
    }

}


extension PlayerDetail_BattingScreen_VC {
    
    func squadePlayerBattingListAPI() {
        let urlStr = UrlConstant().browsePlayerURL + "\(playerId)/batting"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.browsePlayerBattingModel = try! JSONDecoder().decode(BrowsePlayerBattingModel.self, from: data!)
                    DispatchQueue.main.async { [self] in
                        let headers = browsePlayerBattingModel?.headers
                        if((headers?.count ?? 0) > 3) {
                            lbl_Test.text = headers?[1]?.value ?? ""
                            lbl_ODI.text = headers?[2]?.value ?? ""
                            lbl_T20I.text = headers?[3]?.value ?? ""
                            lbl_IPL.text = headers?[4]?.value ?? ""
                        }
                        tblBattingList.reloadData()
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


