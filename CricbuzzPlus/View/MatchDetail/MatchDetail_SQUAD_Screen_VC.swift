//
//  MatchDetail_SQUAD_Screen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit

class MatchDetail_SQUAD_Screen_VC: UIViewController {
    var matchType: MatchDetailType = .Live
    
    var matchId = ""
    var cricbuzzMatchId = ""
    
    var matchDetailSquadsModel: MatchDetailSquadsModel?
    @IBOutlet weak var viewImgTeamA: UIView!
    @IBOutlet weak var imgTeamA: UIImageView!
    @IBOutlet weak var lblTeamA: UILabel!
    
    @IBOutlet weak var viewImgTeamB: UIView!
    @IBOutlet weak var imgTeamB: UIImageView!
    @IBOutlet weak var lblTeamB: UILabel!
    
    @IBOutlet weak var stackPlayerX: UIStackView!
    @IBOutlet weak var tblTeamA: UITableView!
    @IBOutlet weak var tblTeamB: UITableView!
    @IBOutlet weak var heightPlayer: NSLayoutConstraint!
    
    @IBOutlet weak var stackBench: UIStackView!
    @IBOutlet weak var tblBenchTeamA: UITableView!
    @IBOutlet weak var tblBenchTeamB: UITableView!
    @IBOutlet weak var heightBenchPlayer: NSLayoutConstraint!
    
    @IBOutlet weak var stackSquad: UIStackView!
    @IBOutlet weak var tblSquadTeamA: UITableView!
    @IBOutlet weak var tblSquadTeamB: UITableView!
    @IBOutlet weak var heightSquadPlayer: NSLayoutConstraint!
    
    @IBOutlet weak var stackSupportStaff: UIStackView!
    @IBOutlet weak var tblSupportStaffTeamA: UITableView!
    @IBOutlet weak var tblSupportStaffTeamB: UITableView!
    @IBOutlet weak var heightSupportStaffPlayer: NSLayoutConstraint!
    
    @IBOutlet weak var lblTitle_1: UILabel!
    @IBOutlet weak var lblTitle_2: UILabel!
    @IBOutlet weak var lblTitle_3: UILabel!
    
    
    func updateFont() {
        lblTeamA.setRobotoFont(style: ._400, size: 14)
        lblTeamB.setRobotoFont(style: ._400, size: 14)
        lblTitle_1.setRobotoFont(style: ._400, size: 12)
        lblTitle_2.setRobotoFont(style: ._400, size: 12)
        lblTitle_2.setRobotoFont(style: ._400, size: 12)
    }
    
    var isTeamA = false
    var isTeamB = false
    var isBenchTeamA = false
    var isBenchTeamB = false
    var isSquadTeamA = false
    var isSquadTeamB = false
    
    var isSupportStaffTeamA = false
    var isSupportStaffTeamB = false
    
    var isTeamA_Height:CGFloat = 0
    var isTeamB_Height:CGFloat = 0
    var isBenchTeamA_Height:CGFloat = 0
    var isBenchTeamB_Height:CGFloat = 0
    var isSquadTeamA_Height:CGFloat = 0
    var isSquadTeamB_Height:CGFloat = 0
    
    var isSupportStaffTeamA_Height:CGFloat = 0
    var isSupportStaffTeamB_Height:CGFloat = 0
    
    var parentVC: MatchDetailScreen_VC?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        matchDetailSquadsModel = nil
        tblTeamA.reloadData()
        tblTeamB.reloadData()
        tblBenchTeamA.reloadData()
        tblBenchTeamB.reloadData()
        
        updateScreen()
        MatchSquadsList()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(true)
        if isTeamA {
            tblTeamA.removeObserver(self, forKeyPath: "contentSize")
            isTeamA = false
        }
        
        if isTeamB {
            tblTeamB.removeObserver(self, forKeyPath: "contentSize")
            isTeamB = false
        }
        
        if isBenchTeamA {
            tblBenchTeamA.removeObserver(self, forKeyPath: "contentSize")
            isBenchTeamA = false
        }
        
        if isBenchTeamB {
            tblBenchTeamB.removeObserver(self, forKeyPath: "contentSize")
            isBenchTeamB = false
        }
        
        if isSquadTeamA {
            tblSquadTeamA.removeObserver(self, forKeyPath: "contentSize")
            isSquadTeamA = false
        }
        
        if isSquadTeamB {
            tblSquadTeamB.removeObserver(self, forKeyPath: "contentSize")
            isSquadTeamB = false
        }
        
        if isSupportStaffTeamA {
            tblSupportStaffTeamA.removeObserver(self, forKeyPath: "contentSize")
            isSupportStaffTeamA = false
        }
        
        if isSupportStaffTeamB {
            tblSupportStaffTeamB.removeObserver(self, forKeyPath: "contentSize")
            isSupportStaffTeamB = false
        }
    }
    
    func updateScreen() {
        
        tblTeamA.delegate = self
        tblTeamA.dataSource = self
        tblTeamA.register(UINib(nibName: "SquadTableCell_TVC", bundle: nil), forCellReuseIdentifier: "SquadTableCell_TVC")
        tblTeamA.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        isTeamA = true
        
        tblTeamB.delegate = self
        tblTeamB.dataSource = self
        tblTeamB.register(UINib(nibName: "SquadTableCell_TVC", bundle: nil), forCellReuseIdentifier: "SquadTableCell_TVC")
        tblTeamB.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        isTeamB = true
        
        tblBenchTeamA.delegate = self
        tblBenchTeamA.dataSource = self
        tblBenchTeamA.register(UINib(nibName: "SquadTableCell_TVC", bundle: nil), forCellReuseIdentifier: "SquadTableCell_TVC")
        tblBenchTeamA.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        isBenchTeamA = true
        
        tblBenchTeamB.delegate = self
        tblBenchTeamB.dataSource = self
        tblBenchTeamB.register(UINib(nibName: "SquadTableCell_TVC", bundle: nil), forCellReuseIdentifier: "SquadTableCell_TVC")
        tblBenchTeamB.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        isBenchTeamB = true
        
        
        tblSquadTeamA.delegate = self
        tblSquadTeamA.dataSource = self
        tblSquadTeamA.register(UINib(nibName: "SquadTableCell_TVC", bundle: nil), forCellReuseIdentifier: "SquadTableCell_TVC")
        tblSquadTeamA.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        isSquadTeamA = true
        
        tblSquadTeamB.delegate = self
        tblSquadTeamB.dataSource = self
        tblSquadTeamB.register(UINib(nibName: "SquadTableCell_TVC", bundle: nil), forCellReuseIdentifier: "SquadTableCell_TVC")
        tblSquadTeamB.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        isSquadTeamB = true
        
        
        tblSupportStaffTeamA.delegate = self
        tblSupportStaffTeamA.dataSource = self
        tblSupportStaffTeamA.register(UINib(nibName: "SquadTableCell_TVC", bundle: nil), forCellReuseIdentifier: "SquadTableCell_TVC")
        tblSupportStaffTeamA.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        isSupportStaffTeamA = true
        
        tblSupportStaffTeamB.delegate = self
        tblSupportStaffTeamB.dataSource = self
        tblSupportStaffTeamB.register(UINib(nibName: "SquadTableCell_TVC", bundle: nil), forCellReuseIdentifier: "SquadTableCell_TVC")
        tblSupportStaffTeamB.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
        isSupportStaffTeamB = true
        
    }
    
    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        if(keyPath == "contentSize"){
            if let newvalue = change?[.newKey] as? CGSize {
                if object as? UITableView == tblTeamA {
                    isTeamA_Height = newvalue.height
                } else if object as? UITableView == tblTeamB {
                    isTeamB_Height = newvalue.height
                } else if object as? UITableView == tblBenchTeamA {
                    isBenchTeamA_Height = newvalue.height
                } else if object as? UITableView == tblBenchTeamB {
                    isBenchTeamB_Height = newvalue.height
                } else if object as? UITableView == tblSquadTeamA {
                    isSquadTeamA_Height = newvalue.height
                } else if object as? UITableView == tblSquadTeamB {
                    isSquadTeamB_Height = newvalue.height
                } else if object as? UITableView == tblSupportStaffTeamA {
                    isSupportStaffTeamA_Height = newvalue.height
                } else if object as? UITableView == tblSupportStaffTeamB {
                    isSupportStaffTeamB_Height = newvalue.height
                }
                
                
                if(isTeamA_Height > isTeamB_Height) {
                    heightPlayer.constant = isTeamA_Height
                }else{
                    heightPlayer.constant = isTeamB_Height
                }
                
                if(isBenchTeamA_Height > isBenchTeamB_Height) {
                    heightBenchPlayer.constant = isBenchTeamA_Height
                }else{
                    heightBenchPlayer.constant = isBenchTeamB_Height
                }
                
                if(isSquadTeamA_Height > isSquadTeamB_Height) {
                    heightSquadPlayer.constant = isSquadTeamA_Height
                }else{
                    heightSquadPlayer.constant = isSquadTeamB_Height
                }
                
                
                if(isSupportStaffTeamA_Height > isSupportStaffTeamB_Height) {
                    heightSupportStaffPlayer.constant = isSupportStaffTeamA_Height
                }else{
                    heightSupportStaffPlayer.constant = isSupportStaffTeamB_Height
                }
                
            }
        }
    }
    
}

extension MatchDetail_SQUAD_Screen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        let tblTeamACount = self.matchDetailSquadsModel?.team1?.players?.playingXI?.count ?? 0
        let tblTeamBCount = self.matchDetailSquadsModel?.team2?.players?.playingXI?.count ?? 0
        if(tblTeamACount == 0 && tblTeamBCount == 0) {
            stackPlayerX.isHidden = true
        }else{
            stackPlayerX.isHidden = false
        }
        
        let tblBenchTeamACount = self.matchDetailSquadsModel?.team1?.players?.bench?.count ?? 0
        let tblBenchTeamBCount = self.matchDetailSquadsModel?.team2?.players?.bench?.count ?? 0
        if(tblBenchTeamACount == 0 && tblBenchTeamBCount == 0) {
            stackBench.isHidden = true
        }else{
            stackBench.isHidden = false
        }
        
        let tblSquadTeamACount = self.matchDetailSquadsModel?.team2?.players?.squad?.count ?? 0
        let tblSquadTeamBCount = self.matchDetailSquadsModel?.team2?.players?.squad?.count ?? 0
        if(tblSquadTeamACount == 0 && tblSquadTeamBCount == 0) {
            stackSquad.isHidden = true
        }else{
            stackSquad.isHidden = false
        }
        
        let tblSupportStaffTeamACount = self.matchDetailSquadsModel?.team1?.players?.supportstaff?.count ?? 0
        let tblSupportStaffTeamBCount = self.matchDetailSquadsModel?.team2?.players?.supportstaff?.count ?? 0
        if(tblSupportStaffTeamACount == 0 && tblSupportStaffTeamBCount == 0) {
            stackSupportStaff.isHidden = true
        }else{
            stackSupportStaff.isHidden = false
        }
        
        if(tblTeamA == tableView) {
            return tblTeamACount
        }else if(tblTeamB == tableView) {
            return tblTeamBCount
        }else if(tblBenchTeamA == tableView) {
            return tblBenchTeamACount
        }else if(tblBenchTeamB == tableView) {
            return tblBenchTeamBCount
        }
        else if(tblSupportStaffTeamA == tableView) {
            return tblSupportStaffTeamACount
        }else if(tblSupportStaffTeamB == tableView) {
            return tblSupportStaffTeamBCount
        }
        
        else if(tblSquadTeamA == tableView) {
            return tblSquadTeamACount
        }else{
            return tblSquadTeamBCount
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if(tblTeamA == tableView) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SquadTableCell_TVC", for: indexPath) as! SquadTableCell_TVC
            cell.updateFont()
            cell.viewProfile.isHidden = false
            cell.viewProfile2.isHidden = true
            cell.lbl_PlayerName.textAlignment = .left
            cell.lbl_PlayerDetail.textAlignment = .left
            
            
            let data = self.matchDetailSquadsModel?.team1?.players?.playingXI?[indexPath.row]
            cell.viewProfile.clipsToBounds = true
            cell.viewProfile.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile.layer.borderWidth = 0.3
            let imgId_1 = Int64(Double(data?.faceImageID?.value ?? "") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.viewProfile2.clipsToBounds = true
            cell.viewProfile2.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile2.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile2.layer.borderWidth = 0.3
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile2.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.lbl_PlayerName.text = data?.name?.value ?? ""
            cell.lbl_PlayerDetail.text = data?.role?.value ?? ""
            return cell
        }else if(tblTeamB == tableView) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SquadTableCell_TVC", for: indexPath) as! SquadTableCell_TVC
            cell.updateFont()
            cell.viewProfile.isHidden = true
            cell.viewProfile2.isHidden = false
            cell.lbl_PlayerName.textAlignment = .right
            cell.lbl_PlayerDetail.textAlignment = .right
            
            let data = self.matchDetailSquadsModel?.team2?.players?.playingXI?[indexPath.row]
            cell.viewProfile.clipsToBounds = true
            cell.viewProfile.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile.layer.borderWidth = 0.3
            let imgId_1 = Int64(Double(data?.faceImageID?.value ?? "") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.viewProfile2.clipsToBounds = true
            cell.viewProfile2.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile2.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile2.layer.borderWidth = 0.3
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile2.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.lbl_PlayerName.text = data?.name?.value ?? ""
            cell.lbl_PlayerDetail.text = data?.role?.value ?? ""
            return cell
        }else if(tblBenchTeamA == tableView) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SquadTableCell_TVC", for: indexPath) as! SquadTableCell_TVC
            cell.updateFont()
            cell.viewProfile.isHidden = false
            cell.viewProfile2.isHidden = true
            cell.lbl_PlayerName.textAlignment = .left
            cell.lbl_PlayerDetail.textAlignment = .left
            
            let data = self.matchDetailSquadsModel?.team1?.players?.bench?[indexPath.row]
            cell.viewProfile.clipsToBounds = true
            cell.viewProfile.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile.layer.borderWidth = 0.3
            let imgId_1 = Int64(Double(data?.faceImageID?.value ?? "") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.viewProfile2.clipsToBounds = true
            cell.viewProfile2.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile2.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile2.layer.borderWidth = 0.3
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile2.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.lbl_PlayerName.text = data?.name?.value ?? ""
            cell.lbl_PlayerDetail.text = data?.role?.value ?? ""
            return cell
        }else if(tblBenchTeamB == tableView) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SquadTableCell_TVC", for: indexPath) as! SquadTableCell_TVC
            cell.updateFont()
            cell.viewProfile.isHidden = true
            cell.viewProfile2.isHidden = false
            cell.lbl_PlayerName.textAlignment = .right
            cell.lbl_PlayerDetail.textAlignment = .right
            
            let data = self.matchDetailSquadsModel?.team2?.players?.bench?[indexPath.row]
            cell.viewProfile.clipsToBounds = true
            cell.viewProfile.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile.layer.borderWidth = 0.3
            let imgId_1 = Int64(Double(data?.faceImageID?.value ?? "") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.viewProfile2.clipsToBounds = true
            cell.viewProfile2.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile2.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile2.layer.borderWidth = 0.3
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile2.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            
            cell.lbl_PlayerName.text = data?.name?.value ?? ""
            cell.lbl_PlayerDetail.text = data?.role?.value ?? ""
            
            return cell
        }else if(tblSupportStaffTeamA == tableView) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SquadTableCell_TVC", for: indexPath) as! SquadTableCell_TVC
            cell.updateFont()
            cell.viewProfile.isHidden = false
            cell.viewProfile2.isHidden = true
            cell.lbl_PlayerName.textAlignment = .left
            cell.lbl_PlayerDetail.textAlignment = .left
            print(self.matchDetailSquadsModel?.team1?.players?.supportstaff?.count ?? 0)
            print("indexPath.row --- \(indexPath.row)")
            let data = self.matchDetailSquadsModel?.team1?.players?.supportstaff?[indexPath.row]
            cell.viewProfile.clipsToBounds = true
            cell.viewProfile.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile.layer.borderWidth = 0.3
            let imgId_1 = Int64(Double(data?.faceImageId?.value ?? "") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.viewProfile2.clipsToBounds = true
            cell.viewProfile2.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile2.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile2.layer.borderWidth = 0.3
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile2.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.lbl_PlayerName.text = data?.name?.value ?? ""
            cell.lbl_PlayerDetail.text = data?.role?.value ?? ""
            return cell
        }else if(tblSupportStaffTeamB == tableView) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SquadTableCell_TVC", for: indexPath) as! SquadTableCell_TVC
            cell.updateFont()
            cell.viewProfile.isHidden = true
            cell.viewProfile2.isHidden = false
            cell.lbl_PlayerName.textAlignment = .right
            cell.lbl_PlayerDetail.textAlignment = .right
            
            let data = self.matchDetailSquadsModel?.team2?.players?.supportstaff?[indexPath.row]
            cell.viewProfile.clipsToBounds = true
            cell.viewProfile.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile.layer.borderWidth = 0.3
            let imgId_1 = Int64(Double(data?.faceImageId?.value ?? "") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.viewProfile2.clipsToBounds = true
            cell.viewProfile2.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile2.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile2.layer.borderWidth = 0.3
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile2.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.lbl_PlayerName.text = data?.name?.value ?? ""
            cell.lbl_PlayerDetail.text = data?.role?.value ?? ""
            return cell
        }else if(tblSquadTeamB == tableView) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SquadTableCell_TVC", for: indexPath) as! SquadTableCell_TVC
            cell.updateFont()
            cell.viewProfile.isHidden = false
            cell.viewProfile2.isHidden = true
            cell.lbl_PlayerName.textAlignment = .left
            cell.lbl_PlayerDetail.textAlignment = .left
            
            let data = self.matchDetailSquadsModel?.team2?.players?.squad?[indexPath.row]
            cell.viewProfile.clipsToBounds = true
            cell.viewProfile.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile.layer.borderWidth = 0.3
            let imgId_1 = Int64(Double(data?.faceImageID?.value ?? "") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            
            cell.viewProfile2.clipsToBounds = true
            cell.viewProfile2.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile2.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile2.layer.borderWidth = 0.3
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile2.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            
            cell.lbl_PlayerName.text = data?.name?.value ?? ""
            cell.lbl_PlayerDetail.text = data?.role?.value ?? ""
            
            
            
            
            
            
            return cell
        }else {
            let cell = tableView.dequeueReusableCell(withIdentifier: "SquadTableCell_TVC", for: indexPath) as! SquadTableCell_TVC
            cell.updateFont()
            cell.viewProfile.isHidden = true
            cell.viewProfile2.isHidden = false
            cell.lbl_PlayerName.textAlignment = .right
            cell.lbl_PlayerDetail.textAlignment = .right
            
            let data = self.matchDetailSquadsModel?.team2?.players?.squad?[indexPath.row]
            cell.viewProfile.clipsToBounds = true
            cell.viewProfile.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile.layer.borderWidth = 0.3
            let imgId_1 = Int64(Double(data?.faceImageID?.value ?? "") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            
            
            cell.viewProfile2.clipsToBounds = true
            cell.viewProfile2.layer.cornerRadius = cell.viewProfile.frame.height/2
            cell.viewProfile2.layer.borderColor = UIColor(named: "data")?.cgColor
            cell.viewProfile2.layer.borderWidth = 0.3
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                cell.imgProfile2.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            
            cell.lbl_PlayerName.text = data?.name?.value ?? ""
            cell.lbl_PlayerDetail.text = data?.role?.value ?? ""
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if(tblTeamA == tableView) {
            let story = UIStoryboard(name: "PlayerDetail", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "PlayerDetailMainScreen_VC") as! PlayerDetailMainScreen_VC
            let data = self.matchDetailSquadsModel?.team1?.players?.playingXI?[indexPath.row]
            vc.playerId = "\(Int64(Double(data?.id?.value ?? "0") ?? 0))"
            vc.matchID = matchId
            vc.playerTitle = "\(data?.name?.value ?? "0")"
            self.navigationController?.pushViewController(vc, animated: true)
        }else if(tblTeamB == tableView) {
            let story = UIStoryboard(name: "PlayerDetail", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "PlayerDetailMainScreen_VC") as! PlayerDetailMainScreen_VC
            let data = self.matchDetailSquadsModel?.team2?.players?.playingXI?[indexPath.row]
            vc.playerId = "\(Int64(Double(data?.id?.value ?? "0") ?? 0))"
            vc.matchID = matchId
            vc.playerTitle = "\(data?.name?.value ?? "0")"
            
            self.navigationController?.pushViewController(vc, animated: true)
        }else if(tblBenchTeamA == tableView) {
            let story = UIStoryboard(name: "PlayerDetail", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "PlayerDetailMainScreen_VC") as! PlayerDetailMainScreen_VC
            let data = self.matchDetailSquadsModel?.team1?.players?.bench?[indexPath.row]
            vc.playerId = "\(Int64(Double(data?.id?.value ?? "0") ?? 0))"
            vc.matchID = matchId
            vc.playerTitle = "\(data?.name?.value ?? "0")"
            
            self.navigationController?.pushViewController(vc, animated: true)
        }else{
            let story = UIStoryboard(name: "PlayerDetail", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "PlayerDetailMainScreen_VC") as! PlayerDetailMainScreen_VC
            let data = self.matchDetailSquadsModel?.team2?.players?.bench?[indexPath.row]
            vc.playerId = "\(Int64(Double(data?.id?.value ?? "0") ?? 0))"
            vc.matchID = matchId
            vc.playerTitle = "\(data?.name?.value ?? "0")"
            
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
}

extension MatchDetail_SQUAD_Screen_VC {
    
    func MatchSquadsList() {
        let id = Int(Double(cricbuzzMatchId) ?? 0)
        if(id == 0) { return }
        
        let urlStr = UrlConstant().matchDetailURL + "\(cricbuzzMatchId)/squads"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                self.matchDetailSquadsModel = try! JSONDecoder().decode(MatchDetailSquadsModel.self, from: data!)
                print(self.matchDetailSquadsModel?.team1?.players?.supportstaff ?? [])
                
                DispatchQueue.main.async {
                    let imgId_1 = Int64(Double(self.matchDetailSquadsModel?.team1?.team?.imageID?.value ?? "") ?? 0)
                    if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_1)/i.jpg?p=thumb&d=large") {
                        self.imgTeamA.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                    }
                    self.viewImgTeamA.layer.cornerRadius = self.viewImgTeamA.frame.height/2
                    self.viewImgTeamA.clipsToBounds = true
                    self.lblTeamA.text = self.matchDetailSquadsModel?.team1?.team?.teamSName?.value ?? ""
                    
                    
                    let imgId_2 = Int64(Double(self.matchDetailSquadsModel?.team2?.team?.imageID?.value ?? "") ?? 0)
                    if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imgId_2)/i.jpg?p=thumb&d=large") {
                        self.imgTeamB.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                    }
                    self.viewImgTeamB.layer.cornerRadius = self.viewImgTeamB.frame.height/2
                    self.viewImgTeamB.clipsToBounds = true
                    self.lblTeamB.text = self.matchDetailSquadsModel?.team2?.team?.teamSName?.value ?? ""
                    
                    self.tblTeamA.reloadData()
                    self.tblTeamB.reloadData()
                    self.tblBenchTeamA.reloadData()
                    self.tblBenchTeamB.reloadData()
                    self.tblSquadTeamA.reloadData()
                    self.tblSquadTeamB.reloadData()
                    
                    self.tblSupportStaffTeamA.reloadData()
                    self.tblSupportStaffTeamB.reloadData()
                }
            }else{
                print("Error")
            }
        })
    }
}
