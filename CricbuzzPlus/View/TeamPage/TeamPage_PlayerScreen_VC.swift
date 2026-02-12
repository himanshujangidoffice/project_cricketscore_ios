//
//  TeamPage_PlayerScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 01/09/24.
//

import UIKit

class TeamPage_PlayerScreen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tbl_SquadsPlayerList: UITableView!
    var matchId = ""
    var squadId = ""
    var seriesSquardPlayerListModel: SeriesSquardPlayerListModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tbl_SquadsPlayerList.delegate = self
        tbl_SquadsPlayerList.dataSource = self
        tbl_SquadsPlayerList.register(UINib(nibName: "SeriesStateCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesStateCell_TVC")
        tbl_SquadsPlayerList.register(UINib(nibName: "SeriesSquadsPlayerCell_TVC", bundle: nil), forCellReuseIdentifier: "SeriesSquadsPlayerCell_TVC")
        
        teamPlayerListAPI()
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    

}


extension TeamPage_PlayerScreen_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.seriesSquardPlayerListModel?.player?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let data = self.seriesSquardPlayerListModel?.player?[indexPath.row]
        
        if(data?.id?.value ?? "" == "") {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesSquadsPlayerCell_TVC") as! SeriesSquadsPlayerCell_TVC
            cell.selectionStyle = .none
            cell.viewHeader.isHidden = false
            cell.detailStack.isHidden = true
            cell.lbl_Header.text = data?.name?.value ?? ""
            return cell
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "SeriesSquadsPlayerCell_TVC") as! SeriesSquadsPlayerCell_TVC
            cell.selectionStyle = .none
            cell.viewHeader.isHidden = true
            cell.detailStack.isHidden = false
            cell.viewProfile.clipsToBounds = true
            cell.viewProfile.layer.cornerRadius = 25
            let imageId_A = Int64(Double(data?.imageID?.value ?? "") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
                cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.lblProfile.text = data?.name?.value ?? ""
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let data = self.seriesSquardPlayerListModel?.player?[indexPath.row]
        if(data?.id?.value ?? "" != "") {
            let story = UIStoryboard(name: "PlayerDetail", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "PlayerDetailMainScreen_VC") as! PlayerDetailMainScreen_VC
            vc.playerId = "\(Int(Double(data?.id?.value ?? "0") ?? 0))"
            vc.matchID = matchId
            vc.playerTitle = "\(data?.name?.value ?? "0")"
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
}

extension TeamPage_PlayerScreen_VC {
    
    func teamPlayerListAPI() {
        let urlStr = UrlConstant().teamURL + "\(matchId)/players"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.seriesSquardPlayerListModel = try! JSONDecoder().decode(SeriesSquardPlayerListModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.tbl_SquadsPlayerList.reloadData()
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
