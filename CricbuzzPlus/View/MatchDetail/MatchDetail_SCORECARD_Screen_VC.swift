//
//  MatchDetail_SCORECARD_Screen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit

class MatchDetail_SCORECARD_Screen_VC: UIViewController {
    var matchType: MatchDetailType = .Live
    
    var matchId = ""
    var cricbuzzMatchId = ""
    
    
    var matchDetailScorCardModel: MatchDetailScorCardModel?
    @IBOutlet weak var tblScoreCard: UITableView!
    @IBOutlet weak var lblStatus: UILabel!
    var isSelected = -1
    
    var parentVC: MatchDetailScreen_VC?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        matchDetailScorCardModel = nil
        tblScoreCard.reloadData()
        
        matchScoreCardAPI()
        lblStatus.setRobotoFont(style: ._400, size: 15)
        updateScreen()
    }

    func updateScreen() {
        tblScoreCard.register(UINib(nibName: "ScoreCardCell_TVC", bundle: nil), forCellReuseIdentifier: "ScoreCardCell_TVC")
        tblScoreCard.delegate = self
        tblScoreCard.dataSource = self
    }
    
}

extension MatchDetail_SCORECARD_Screen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return matchDetailScorCardModel?.scoreCard?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ScoreCardCell_TVC", for: indexPath) as! ScoreCardCell_TVC
        cell.scorecardMatchDetail = matchDetailScorCardModel?.scoreCard?[indexPath.row]
        if(indexPath.row == isSelected) {
            cell.viewTitleCard.backgroundColor = UIColor(named: "primaryColor_4EAB86")
            cell.lbl_TeamTitle.textColor = UIColor.white
            cell.lbl_Score.textColor = UIColor.white
            cell.imgArrow.tintColor = UIColor.white
            cell.imgArrow.image = UIImage(named: "upArrow_Icon")
            cell.viewDetail.isHidden = false
        }else{
            cell.viewTitleCard.backgroundColor = UIColor.white
            cell.lbl_TeamTitle.textColor = UIColor(named: "1D1E20")
            cell.lbl_Score.textColor = UIColor(named: "1D1E20")
            cell.imgArrow.tintColor = UIColor(named: "1D1E20")
            cell.imgArrow.image = UIImage(named: "downArrow_Icon")

            cell.viewDetail.isHidden = true
        }
        cell.btnOpenDetail.tag = indexPath.row
        cell.btnOpenDetail.addTarget(self, action: #selector(openDetail(_:)), for: .touchUpInside)
        cell.updateCell()
        return cell
    }
    
    @objc func openDetail(_ sender: UIButton) {
        print("Open Button Tapped!")
        if(isSelected != sender.tag) {
            isSelected = sender.tag
        }else{
            isSelected = -1
        }
        tblScoreCard.reloadData()
    }
    
}


extension MatchDetail_SCORECARD_Screen_VC {
    
    func matchScoreCardAPI() {
        let id = Int(Double(cricbuzzMatchId) ?? 0)
        if(id == 0) { return }
        
        let urlStr = UrlConstant().matchDetailURL + "\(cricbuzzMatchId)/scorecard"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.matchDetailScorCardModel = try! JSONDecoder().decode(MatchDetailScorCardModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.lblStatus.text = self.matchDetailScorCardModel?.matchHeader?.status?.value ?? ""
                        self.tblScoreCard.reloadData()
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
