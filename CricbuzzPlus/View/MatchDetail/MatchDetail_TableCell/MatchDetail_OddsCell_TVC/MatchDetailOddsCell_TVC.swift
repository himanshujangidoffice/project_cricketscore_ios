//
//  MatchDetailOddsCell_TVC.swift
//  iOSFrameworks
//
//  Created by Admin on 06/08/24.
//

import UIKit

class MatchDetailOddsCell_TVC: UITableViewCell {

    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var viewBallSection: UIView!
    @IBOutlet weak var tblBallList: UITableView!
    @IBOutlet weak var tblHeight: NSLayoutConstraint!
    @IBOutlet weak var lbl_Over: UILabel!
    var inningsListArr:[OddScreenData] = []
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func updateCell() {
        viewMainCard.layer.cornerRadius = 5
        viewMainCard.layer.shadowOffset = .zero
        viewMainCard.layer.shadowColor = UIColor.gray.cgColor
        viewMainCard.layer.shadowOpacity = 0.5
        viewMainCard.layer.shadowRadius = 2
        
        tblHeight.constant = CGFloat((72*inningsListArr.count))
        
        tblBallList.delegate = self
        tblBallList.dataSource = self
        tblBallList.register(UINib(nibName: "MatchDetailOddsBallCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchDetailOddsBallCell_TVC")
        tblBallList.reloadData()
    }

}

extension MatchDetailOddsCell_TVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return inningsListArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MatchDetailOddsBallCell_TVC") as! MatchDetailOddsBallCell_TVC
        cell.selectionStyle = .none
        
        cell.lbl_Time.text = "\(inningsListArr[indexPath.row].time?.value ?? "")"
        cell.lbl_FavTeam.text = "\(inningsListArr[indexPath.row].fav_team?.value ?? "")"
        cell.lbl_maxRate.text = "\(inningsListArr[indexPath.row].minRate?.value ?? "")".replacingOccurrences(of: ".0", with: "")
        cell.lbl_MinRate.text = "\(inningsListArr[indexPath.row].maxRate?.value ?? "")".replacingOccurrences(of: ".0", with: "")
        cell.lbl_Session_1.text = "\(inningsListArr[indexPath.row].sMin?.value ?? "")".replacingOccurrences(of: ".0", with: "")
        cell.lbl_Session_2.text = "\(inningsListArr[indexPath.row].sMax?.value ?? "")".replacingOccurrences(of: ".0", with: "")
        cell.lbl_Run.text = "\(inningsListArr[indexPath.row].score?.value ?? "")"
        cell.lbl_Over.text = "\(inningsListArr[indexPath.row].overs?.value ?? "")"
        cell.lbl_BallStatus.text = "\(inningsListArr[indexPath.row].runs?.value ?? "")"
        
        
        if let data = Double(inningsListArr[indexPath.row].runs?.value ?? "") {
            if(data == 4) {
                cell.ballStatus.backgroundColor = UIColor(named: "1A6990")
                cell.lbl_BallStatus.textColor = UIColor(named: "white_FFFFFF")
            }else if(data == 6) {
                cell.ballStatus.backgroundColor = UIColor.systemGreen
                cell.lbl_BallStatus.textColor = UIColor(named: "white_FFFFFF")
            }else{
                cell.ballStatus.backgroundColor = UIColor(named: "97BFE7")
                cell.lbl_BallStatus.textColor = UIColor(named: "1D1E20")
            }
        }else{
            let data = "\(inningsListArr[indexPath.row].runs?.value ?? "")"
            if(data.lowercased() == "w") {
                cell.ballStatus.backgroundColor = UIColor(named: "FF0000")
                cell.lbl_BallStatus.textColor = UIColor(named: "white_FFFFFF")
            }else{
                cell.ballStatus.backgroundColor = UIColor(named: "97BFE7")
                cell.lbl_BallStatus.textColor = UIColor(named: "1D1E20")
            }
        }
        
        cell.updateCell()
        
        
        
        
        return cell
    }
    
    
    
}
