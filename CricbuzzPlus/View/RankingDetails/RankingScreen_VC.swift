//
//  RankingScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 04/09/24.
//

import UIKit

enum MatchType {
    case TEST
    case ODI
    case T20
}

class RankingScreen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    var rankingListModel: RankingListModel?
    
    @IBOutlet weak var viewStackTeam: UIStackView!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var tblPlayerList: UITableView!
    @IBOutlet weak var collectionTabList: UICollectionView!
    let tabTitleList: [String] = ["BATTERS","BOWLERS","All ROUNDERS","TEAMS"]
    var selectedTab = 0
    var titleValue = ""

    @IBOutlet weak var lblTest: UILabel!
    @IBOutlet weak var lblODI: UILabel!
    @IBOutlet weak var lblT20: UILabel!
    
    @IBOutlet weak var viewTest: UIView!
    @IBOutlet weak var viewODI: UIView!
    @IBOutlet weak var viewT20: UIView!
    var matchType: MatchType = .TEST
    var isManStatus = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lbl_Title.setRobotoFont(style: ._500, size: 20)
        lbl_Title.text = titleValue
        
        lblTest.setRobotoFont(style: ._400, size: 16)
        lblODI.setRobotoFont(style: ._400, size: 16)
        lblT20.setRobotoFont(style: ._400, size: 16)
        
        viewStackTeam.layer.borderWidth = 1
        viewStackTeam.layer.borderColor = UIColor(named: "primaryColor_4EAB86")?.cgColor
        
        tblPlayerList.delegate = self
        tblPlayerList.dataSource = self
        tblPlayerList.register(UINib(nibName: "RankingPlayerCell_TVC", bundle: nil), forCellReuseIdentifier: "RankingPlayerCell_TVC")
        
        collectionTabList.delegate = self
        collectionTabList.dataSource = self
        collectionTabList.register(UINib(nibName: "MatchDetailTabCell_CVC", bundle: nil), forCellWithReuseIdentifier: "MatchDetailTabCell_CVC")
        
        if(isManStatus == false) {
            viewTest.isHidden = true
            matchType = .ODI
            updateMatch()
        }else{
            viewTest.isHidden = false
            matchType = .TEST
            updateMatch()
        }
        
    }
    
    
    
    @IBAction func actionTest(_ sender: UIButton) {
        matchType = .TEST
        updateMatch()
    }
    
    @IBAction func actionODI(_ sender: UIButton) {
        matchType = .ODI
        updateMatch()
    }
    
    @IBAction func actionT20(_ sender: UIButton) {
        matchType = .T20
        updateMatch()
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func updateMatch() {
        switch matchType {
        case .TEST:
            viewTest.backgroundColor = UIColor(named: "primaryColor_4EAB86")
            viewODI.backgroundColor = UIColor.clear
            viewT20.backgroundColor = UIColor.clear
            
            lblTest.textColor = UIColor.white
            lblODI.textColor = UIColor(named: "primaryColor_4EAB86")
            lblT20.textColor = UIColor(named: "primaryColor_4EAB86")
            
            if(selectedTab == 0) {
                getRankingAPI(apiType: "batsman", matchType: "test")
            }else if(selectedTab == 1){
                getRankingAPI(apiType: "bowlers", matchType: "test")
            }else if(selectedTab == 2){
                getRankingAPI(apiType: "allrounders", matchType: "test")
            }else if(selectedTab == 3){
                getRankingAPI(apiType: "team", matchType: "test")
            }
        case .ODI:
            viewTest.backgroundColor = UIColor.clear
            viewODI.backgroundColor = UIColor(named: "primaryColor_4EAB86")
            viewT20.backgroundColor = UIColor.clear
            
            lblTest.textColor = UIColor(named: "primaryColor_4EAB86")
            lblODI.textColor = UIColor.white
            lblT20.textColor = UIColor(named: "primaryColor_4EAB86")
            
            if(selectedTab == 0) {
                getRankingAPI(apiType: "batsman", matchType: "odi")
            }else if(selectedTab == 1){
                getRankingAPI(apiType: "bowlers", matchType: "odi")
            }else if(selectedTab == 2){
                getRankingAPI(apiType: "allrounders", matchType: "odi")
            }else if(selectedTab == 3){
                getRankingAPI(apiType: "team", matchType: "odi")
            }
        case .T20:
            viewTest.backgroundColor = UIColor.clear
            viewODI.backgroundColor = UIColor.clear
            viewT20.backgroundColor = UIColor(named: "primaryColor_4EAB86")
            
            lblTest.textColor = UIColor(named: "primaryColor_4EAB86")
            lblODI.textColor = UIColor(named: "primaryColor_4EAB86")
            lblT20.textColor = UIColor.white
            
            if(selectedTab == 0) {
                getRankingAPI(apiType: "batsman", matchType: "t20")
            }else if(selectedTab == 1){
                getRankingAPI(apiType: "bowlers", matchType: "t20")
            }else if(selectedTab == 2){
                getRankingAPI(apiType: "allrounders", matchType: "t20")
            }else if(selectedTab == 3){
                getRankingAPI(apiType: "team", matchType: "t20")
            }
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return rankingListModel?.rank?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RankingPlayerCell_TVC") as! RankingPlayerCell_TVC
        cell.updateMethods()
        cell.imgDownArrow.isHidden = true
        cell.imgUpArrow.isHidden = true
        cell.imgFlatArrow.isHidden = true
        let imageShow = rankingListModel?.rank?[indexPath.row]?.trend?.value ?? ""
        if(imageShow.lowercased() == "up") {
            cell.imgUpArrow.isHidden = false
        }else if(imageShow.lowercased() == "down") {
            cell.imgDownArrow.isHidden = false
        }else{
            cell.imgFlatArrow.isHidden = false
        }
        
        cell.viewHeader.isHidden = true
        if(indexPath.row == 0) {
            cell.viewHeader.isHidden = false
        }
        let imageId_A = Int(Double("\(rankingListModel?.rank?[indexPath.row]?.faceImageID?.value ?? "0")") ?? 0)
        cell.viewProfile.layer.cornerRadius = cell.viewProfile.layer.frame.height/2
        cell.viewProfile.clipsToBounds = true
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
            cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lbl_Rank.text = "\(indexPath.row + 1)"
        cell.lbl_PlayerName.text = "\(rankingListModel?.rank?[indexPath.row]?.name?.value ?? "")"
        cell.lbl_PlayerDetail.text = "\(rankingListModel?.rank?[indexPath.row]?.country?.value ?? "")"
        cell.lbl_Points.text = "\(rankingListModel?.rank?[indexPath.row]?.points?.value ?? "")"
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let story = UIStoryboard(name: "PlayerDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "PlayerDetailMainScreen_VC") as! PlayerDetailMainScreen_VC
        let data = rankingListModel?.rank?[indexPath.row]
        vc.playerId = "\(Int64(Double(data?.id?.value ?? "0") ?? 0))"
        //vc.matchID = matchId
        vc.playerTitle = "\(data?.name?.value ?? "")"
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}

extension RankingScreen_VC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return tabTitleList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MatchDetailTabCell_CVC", for: indexPath) as! MatchDetailTabCell_CVC
        
        cell.lbl_MatchTabTitle.setRobotoFont(style: ._400, size: 13.5)
        cell.lbl_MatchTabTitle.text = tabTitleList[indexPath.row]
        
        if(selectedTab == indexPath.row) {
            cell.lbl_MatchTabTitle.textColor = UIColor(named: "white_FFFFFF")
            cell.viewBottomTab.backgroundColor = UIColor.white
        }else{
            cell.lbl_MatchTabTitle.textColor = UIColor(named: "96F2E3")
            cell.viewBottomTab.backgroundColor = UIColor.clear
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if(selectedTab != indexPath.row) {
            selectedTab = indexPath.row
            collectionTabList.reloadData()
            updateMatch()
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let font = UIFont.systemFont(ofSize: 16)
        let text = tabTitleList[indexPath.row]
        let width = getTextWidth(text, withFont: font) + 20
        let height = CGFloat(40)
        return CGSize(width: width, height: height)
    }
    
}

extension RankingScreen_VC {
    
    func getRankingAPI(apiType:String, matchType: String) {
        var genderType: String = ""
        genderType = isManStatus ? "0" : "1"
        
        let urlStr = UrlConstant().rankingsURL + "\(apiType)?formatType=\(matchType)&women=\(genderType)"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else { return }
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.rankingListModel = try JSONDecoder().decode(RankingListModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.tblPlayerList.reloadData()
                    }
                }catch{
                    DispatchQueue.main.async {
                        print("\(error)")
                        self.showToast(message: "\(error)")
                    }
                }
            }else{
                DispatchQueue.main.async {
                    self.showToast(message: "\(message)")
                }
            }
            
        })
    }
                           
    
}






