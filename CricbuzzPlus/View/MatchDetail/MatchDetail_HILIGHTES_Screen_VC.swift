//
//  MatchDetail_HILIGHTES_Screen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit
import DropDown

class MatchDetail_HILIGHTES_Screen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    var matchType: MatchDetailType = .Live
    
    var matchId = ""
    var cricbuzzMatchId = ""
    
    @IBOutlet weak var tblBallList: UITableView!
    @IBOutlet weak var viewTeams: UIView!
    @IBOutlet weak var viewHilightes: UIView!
    
    @IBOutlet weak var lbl_Team: UILabel!
    @IBOutlet weak var lbl_Type: UILabel!
    
    var liveTabListModel: LiveTabListModel?
    var matchDetailHighlightsModel: MatchDetailHighlightsModel?
    var inningsScoreListMatch: [InningsScoreList_LiveTabList?] = []
    var dropdownList = DropDown()
    var highlightsList = ["All","Others","Fours","Sixes","Wickets","Fifties","Hundreds","Dropped Catches","UDRS"]
    var highlightsListData:[String] = ["","1","2","4","8","16","32","128","512"]
    
    var dropdownListTeam = DropDown()
    var teamList:[String] = []
    var teamListData:[String] = []

    var inningData = ""
    var highLightTypeData = ""
    
    var parentVC: MatchDetailScreen_VC?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lbl_Team.setRobotoFont(style: ._400, size: 16)
        lbl_Type.setRobotoFont(style: ._400, size: 16)
        onLoadScreen()
        
        liveTabListModel = nil
        matchDetailHighlightsModel = nil
        inningsScoreListMatch.removeAll()
        teamList.removeAll()
        teamListData.removeAll()
        tblBallList.reloadData()
        
        matchCommantryAPI()
    }
    
    
    func onLoadScreen() {
        tblBallList.delegate = self
        tblBallList.dataSource = self
        tblBallList.register(UINib(nibName: "MatchDetailHighLightsCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchDetailHighLightsCell_TVC")

        self.lbl_Type.text = "All"
        self.highLightTypeData = ""
        
        dropdownListTeam.anchorView = viewHilightes
        dropdownListTeam.dataSource = highlightsList
        dropdownListTeam.bottomOffset = CGPoint(x: 0, y: (dropdownListTeam.anchorView?.plainView.bounds.height)!)
        dropdownListTeam.topOffset = CGPoint(x: 0, y: -(dropdownListTeam.anchorView?.plainView.bounds.height)!)
        dropdownListTeam.selectionAction = {(index:Int,item:String) in
            print("index: \(index) - item: \(item)")
            
            self.lbl_Type.text = item
            self.highLightTypeData = self.highlightsListData[index]
            self.MatchHighlightsList()
        }
    }
    
    @IBAction func actionTeamOpen(_ sender: UIButton) {
        dropdownList.show()
    }
    
    @IBAction func hilightListOpen(_ sender: UIButton) {
        dropdownListTeam.show()
    }
    
     
}

extension MatchDetail_HILIGHTES_Screen_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return matchDetailHighlightsModel?.commentaryList.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MatchDetailHighLightsCell_TVC") as! MatchDetailHighLightsCell_TVC
        cell.viewBall.layer.cornerRadius = 12.5
        //cell.lbl_Description.text = matchDetailHighlightsModel?.commentaryList[indexPath.row].commText?.value ?? ""
        cell.lbl_Over.text = matchDetailHighlightsModel?.commentaryList[indexPath.row].overNumber?.value ?? ""
        cell.lbl_Over.setRobotoFont(style: ._500, size: 13)
        
        cell.viewBall.isHidden = true
        
        var comment = matchDetailHighlightsModel?.commentaryList[indexPath.row].commText?.value ?? ""
        let commentryformatID = matchDetailHighlightsModel?.commentaryList[indexPath.row].commentaryFormats?.bold?.formatID
        let commentryFormatValue = matchDetailHighlightsModel?.commentaryList[indexPath.row].commentaryFormats?.bold?.formatValue
        for i in 0..<(commentryformatID?.count ?? 0) {
            let formateID = commentryformatID?[i]?.value ?? ""
            let formateValue = commentryFormatValue?[i]?.value ?? ""
            comment = comment.replacingOccurrences(of: formateID, with: formateValue)
        }
        
        let regularFont = UIFont(name: "Roboto-Regular", size: 13) ?? UIFont.systemFont(ofSize: 13)
        let mediumFont = UIFont(name: "Roboto-Medium", size: 13) ?? UIFont.boldSystemFont(ofSize: 13)
        let attributedString = NSMutableAttributedString(string: comment, attributes: [.font: regularFont])

        for formatValue in commentryFormatValue ?? [] {
            if let formatText = formatValue?.value {
                let range = (comment as NSString).range(of: formatText)
                if range.location != NSNotFound {
                    attributedString.addAttribute(.font, value: mediumFont, range: range)
                }
            }
        }
        cell.lbl_Description.attributedText = attributedString
        
        if (matchDetailHighlightsModel?.commentaryList[indexPath.row].commentaryFormats?.bold?.formatValue.count ?? 0) > 0 {
            let event = matchDetailHighlightsModel?.commentaryList[indexPath.row].commentaryFormats?.bold?.formatValue[0]?.value ?? ""
            if(event.lowercased() == "FOUR".lowercased()) {
                cell.viewBall.isHidden = false
                cell.viewBall.backgroundColor = UIColor.systemGreen
                cell.lbl_BallStatus.text = "4"
            }else if(event.lowercased() == "SIX".lowercased()) {
                cell.viewBall.isHidden = false
                cell.viewBall.backgroundColor = UIColor.systemPink
                cell.lbl_BallStatus.text = "6"
            }else if(event.lowercased() == "WICKET".lowercased()) {
                cell.viewBall.isHidden = false
                cell.viewBall.backgroundColor = UIColor.systemRed
                cell.lbl_BallStatus.text = "W"
            }else if(event.contains("WICKET")) {
                cell.viewBall.isHidden = false
                cell.viewBall.backgroundColor = UIColor.systemRed
                cell.lbl_BallStatus.text = "W"
            }else{
                cell.viewBall.isHidden = true
            }
        }
        
        
        
        
        
        return cell
    }
    
}

extension MatchDetail_HILIGHTES_Screen_VC {
    
    func matchCommantryAPI() {
        let id = Int(Double(cricbuzzMatchId) ?? 0)
        if(id == 0) { return }
        
        let urlStr = UrlConstant().matchDetailURL + "\(cricbuzzMatchId)/commentary"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.liveTabListModel = try! JSONDecoder().decode(LiveTabListModel.self, from: data!)
                    DispatchQueue.main.async { [self] in
                        inningsScoreListMatch = self.liveTabListModel?.miniscore?.matchScoreDetails?.inningsScoreList ?? []
                        
                        teamList.removeAll()
                        teamListData.removeAll()
                        
                        for item in inningsScoreListMatch {
                            self.teamList.append(item?.batTeamName?.value ?? "")
                            let inninId = "\(Int(Double(item?.inningsID?.value ?? "") ?? 0))"
                            self.teamListData.append(inninId)
                        }
                    
                        if (!teamList.isEmpty && !teamListData.isEmpty) {
                            inningData = teamListData[0]
                            lbl_Team.text = teamList[0]
                        }
                            
                        print(self.teamList)
                        print(self.teamListData)
                        self.dropdownList.anchorView = self.viewTeams
                        self.dropdownList.dataSource = self.teamList
                        self.dropdownList.bottomOffset = CGPoint(x: 0, y: (self.dropdownList.anchorView?.plainView.bounds.height)!)
                        
                        self.dropdownList.topOffset = CGPoint(x: 0, y: -(self.dropdownList.anchorView?.plainView.bounds.height)!)
                        self.dropdownList.selectionAction = {(index:Int,item:String) in
                            print("index: \(index) - item: \(item)")
                            self.inningData = self.teamListData[index]
                            self.MatchHighlightsList()
                            self.lbl_Team.text = "\(item)"
                        }
                        
                        MatchHighlightsList()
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
    
    
    
    func MatchHighlightsList() {
        let id = Int(Double(cricbuzzMatchId) ?? 0)
        if(id == 0) { return }
        
        let urlStr = "https://blazerbob.com/cricbuzz/match/\(cricbuzzMatchId)/highlights?inning=\(inningData)&highLightType=\(highLightTypeData)"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                self.matchDetailHighlightsModel = try? JSONDecoder().decode(MatchDetailHighlightsModel.self, from: data!)
                DispatchQueue.main.async {
                    self.tblBallList.reloadData()
                }
            }else{
                print("Error")
            }
        })
    }
}

