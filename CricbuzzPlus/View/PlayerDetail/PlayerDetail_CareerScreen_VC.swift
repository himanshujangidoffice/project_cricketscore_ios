//
//  PlayerDetail_CareerScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 08/08/24.
//

import UIKit

class PlayerDetail_CareerScreen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {


    @IBOutlet weak var tblCareerList: UITableView!
    var playerId = ""
    var browseCareerPlayerModel: BrowseCareerPlayerModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tblCareerList.delegate = self
        tblCareerList.dataSource = self
        tblCareerList.register(UINib(nibName: "PlayerDetailCareerCell_CVC", bundle: nil), forCellReuseIdentifier: "PlayerDetailCareerCell_CVC")
        careerPlayerListAPI()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return browseCareerPlayerModel?.values.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PlayerDetailCareerCell_CVC") as! PlayerDetailCareerCell_CVC
        cell.updateFont()
        cell.lbl_Title.text = "\(browseCareerPlayerModel?.values[indexPath.row].name?.value ?? "")".uppercased()
        cell.lbl_Debut.text = browseCareerPlayerModel?.values[indexPath.row].debut?.value ?? ""
        cell.lbl_LastPlayed.text = browseCareerPlayerModel?.values[indexPath.row].lastPlayed?.value ?? ""
        return cell
    }
    

}


extension PlayerDetail_CareerScreen_VC {
    
    func careerPlayerListAPI() {
        let urlStr = UrlConstant().browsePlayerURL + "\(playerId)/career"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.browseCareerPlayerModel = try! JSONDecoder().decode(BrowseCareerPlayerModel.self, from: data!)
                    DispatchQueue.main.async { [self] in
                        self.tblCareerList.reloadData()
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




struct BrowseCareerPlayerModel: Codable {
    let values: [BrowsePlayerValue]
}

struct BrowsePlayerValue: Codable {
    let name, debut, lastPlayed: DynamicObject?
}
