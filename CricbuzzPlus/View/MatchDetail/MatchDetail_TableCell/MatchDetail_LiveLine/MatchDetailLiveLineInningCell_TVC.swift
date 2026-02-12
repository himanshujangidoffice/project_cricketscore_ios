//
//  MatchDetailLiveLineInningCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 22/01/25.
//

import UIKit

class MatchDetailLiveLineInningCell_TVC: UITableViewCell, UITableViewDataSource, UITableViewDelegate {

    
    @IBOutlet weak var viewTeamDetail: UIView!

    @IBOutlet weak var imgTeam: UIImageView!
    @IBOutlet weak var lblTeamName: UILabel!
    @IBOutlet weak var imgIcon: UIImageView!
    
    @IBOutlet weak var viewTableView: UIView!
    @IBOutlet weak var heightSessionSummary: NSLayoutConstraint!
    @IBOutlet weak var tblSessionSummary: UITableView!
    @IBOutlet weak var btnHideShow: UIButton!
    
    var sessionFinalData: SessionFinalData?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        
    }
    
    
    
    func updateCell() {
        if let url = URL(string: sessionFinalData?.teamImage ?? "") {
            imgTeam.kf.setImage(with: url,placeholder: UIImage(named: "logo_pcl_old"))
        }
        lblTeamName.text = "\(sessionFinalData?.teamName ?? "") - \(numberToOrdinal(Int(Double(sessionFinalData?.teamInning ?? "0") ?? 0))) inning"
        
        tblSessionSummary.delegate = self
        tblSessionSummary.dataSource = self
        tblSessionSummary.register(UINib(nibName: "SessionSummaryCell_TVC", bundle: nil), forCellReuseIdentifier: "SessionSummaryCell_TVC")
        tblSessionSummary.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
    }
    
    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        if(keyPath == "contentSize"){
            if let newvalue = change?[.newKey] as? CGSize {
                if object as? UITableView == tblSessionSummary {
                    heightSessionSummary.constant = newvalue.height
                }
            }
        }
    }
        
    deinit {
        tblSessionSummary.removeObserver(self, forKeyPath: "contentSize")
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return (sessionFinalData?.sessionHistory.count ?? 0) + 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SessionSummaryCell_TVC") as! SessionSummaryCell_TVC
        cell.updateFont()
        if(indexPath.row == 0) {
            cell.lblSession.text = "Session"
            cell.lblMin.text = "Min"
            cell.lblMax.text = "Max"
            cell.lblPass.text = "Pass"
            cell.lblOdds.text = "Odds"
        }else{
            cell.lblSession.text = "Over \(sessionFinalData?.sessionHistory[indexPath.row-1].over ?? "")"
            cell.lblMin.text = "\(sessionFinalData?.sessionHistory[indexPath.row-1].sOMin ?? "")-\(sessionFinalData?.sessionHistory[indexPath.row-1].sOMax ?? "")"
            cell.lblMax.text = "\(sessionFinalData?.sessionHistory[indexPath.row-1].sMin ?? "")-\(sessionFinalData?.sessionHistory[indexPath.row-1].sMax ?? "")"
            cell.lblPass.text = "\(sessionFinalData?.sessionHistory[indexPath.row-1].score ?? "")/\(sessionFinalData?.sessionHistory[indexPath.row-1].wicket ?? "")"
            cell.lblOdds.text = "(\(sessionFinalData?.sessionHistory[indexPath.row-1].favTeam ?? "")) \(sessionFinalData?.sessionHistory[indexPath.row-1].minRate ?? "")-\(sessionFinalData?.sessionHistory[indexPath.row-1].maxRate ?? "")"
        }
        return cell
    }
    
    func numberToOrdinal(_ n: Int) -> String {
        let suffix: String
        if (11...13).contains(n % 100) {
            suffix = "th"
        } else {
            switch n % 10 {
            case 1: suffix = "st"
            case 2: suffix = "nd"
            case 3: suffix = "rd"
            default: suffix = "th"
            }
        }
        return "\(n)\(suffix)"
    }

    
}
