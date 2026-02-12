//
//  MatchDetail_LIVELINE_Screen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit
import AVFAudio
import Lottie

var muteStatus = false
var lastCommentry = ""
var matchResult = ""

class MatchDetail_LIVELINE_Screen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var viewLottie: UIView!
    
    
    var matchType: MatchDetailType = .Live
    
    var matchId = ""
    var cricbuzzMatchId = ""
    let synthesizer = AVSpeechSynthesizer()
    
    //MARK: Live Score running
    @IBOutlet weak var lbl_TeamA_liveName: UILabel!
    @IBOutlet weak var lbl_TeamA_liveScr1: UILabel!
    @IBOutlet weak var lbl_TeamA_liveScr2: UILabel!
    @IBOutlet weak var viewTeamA_Min: UIView!
    @IBOutlet weak var viewTeamA_Max: UIView!
    
    @IBOutlet weak var lbl_TeamB_liveName: UILabel!
    @IBOutlet weak var lbl_TeamB_liveScr1: UILabel!
    @IBOutlet weak var lbl_TeamB_liveScr2: UILabel!
    @IBOutlet weak var viewTeamB_LiveScr: UIView!
    
    @IBOutlet weak var lbl_TeamDraw_liveName: UILabel!
    @IBOutlet weak var lbl_TeamDraw_liveScr1: UILabel!
    @IBOutlet weak var lbl_TeamDraw_liveScr2: UILabel!
    @IBOutlet weak var viewTeamDraw_LiveScr: UIView!
    
    @IBOutlet weak var imgMute: UIImageView!
    
    //MARK: Live Score
    @IBOutlet weak var viewLive: UIView!
    @IBOutlet weak var lbl_TeamName: UILabel!
    @IBOutlet weak var lbl_TeamScore: UILabel!
    @IBOutlet weak var lbl_CRR: UILabel!
    @IBOutlet weak var lbl_REQ: UILabel!
    @IBOutlet weak var lbl_LiveStatus: UILabel!
    
    @IBOutlet weak var viewLive2: UIView!
    @IBOutlet weak var viewLive3: UIView!
    @IBOutlet weak var lbl_LiveMatchStatus: UILabel!
    
    //MARK: Recent Score
    @IBOutlet weak var viewRecent: UIView!
    @IBOutlet weak var lbl_TeamA: UILabel!
    @IBOutlet weak var lbl_TeamAScore: UILabel!
    @IBOutlet weak var lbl_TeamB: UILabel!
    @IBOutlet weak var lbl_TeamBScore: UILabel!
    @IBOutlet weak var lbl_MatchStatus: UILabel!

    //MARK: Batsman Data
    @IBOutlet weak var lbl_BatsManA: UILabel!
    @IBOutlet weak var lbl_BatsManA_R: UILabel!
    @IBOutlet weak var lbl_BatsManA_B: UILabel!
    @IBOutlet weak var lbl_BatsManA_4s: UILabel!
    @IBOutlet weak var lbl_BatsManA_6s: UILabel!
    @IBOutlet weak var lbl_BatsManA_SR: UILabel!
    
    @IBOutlet weak var lbl_BatsManB: UILabel!
    @IBOutlet weak var lbl_BatsManB_R: UILabel!
    @IBOutlet weak var lbl_BatsManB_B: UILabel!
    @IBOutlet weak var lbl_BatsManB_4s: UILabel!
    @IBOutlet weak var lbl_BatsManB_6s: UILabel!
    @IBOutlet weak var lbl_BatsManB_SR: UILabel!
    
    //MARK: Other Data
    @IBOutlet weak var lbl_PartnerShip: UILabel!
    @IBOutlet weak var lbl_LastWkt: UILabel!
    @IBOutlet weak var lbl_NextBatsman: UILabel!
    @IBOutlet weak var lbl_YetToBat: UILabel!
    
    //MARK: Batsman Data
    @IBOutlet weak var lbl_Bowler: UILabel!
    @IBOutlet weak var lbl_Bowler_Over: UILabel!
    @IBOutlet weak var lbl_Bowler_Mdn: UILabel!
    @IBOutlet weak var lbl_Bowler_Run: UILabel!
    @IBOutlet weak var lbl_Bowler_Wkt: UILabel!
    @IBOutlet weak var lbl_Bowler_eco: UILabel!
    
    @IBOutlet weak var lbl_TeamA_Score: UILabel!
    @IBOutlet weak var lbl_TeamB_Score: UILabel!
    @IBOutlet weak var lbl_BallStatus: UILabel!
    @IBOutlet weak var lbl_SessionSummry: UILabel!
    @IBOutlet weak var collectionOver: UICollectionView!
    @IBOutlet weak var viewHindi: UIView!
    @IBOutlet weak var viewEnglish: UIView!
    @IBOutlet weak var viewSessionSummary: UIView!
    
    @IBOutlet weak var heightInning: NSLayoutConstraint!
    @IBOutlet weak var tblMatchInningList: UITableView!
    var selectedInning: [Int] = []
    
    var matchLiveLineModel: MatchLiveLineModel?
    var parentVC: MatchDetailScreen_VC?
    
    var oddScreenModel : MatchOddScreen_Model?
    var inningsListArr_Data:[OddScreenData] = []
    
    var sessionHistory: [SessionFinalData] = []
    
    func updateData() {
        lbl_BallStatus.setRobotoFont(style: ._700, size: 14)
    }
    
    var isUpdateStatus_Live = true
    var isUpdateStatus_OddList = true
    var timer: Timer?
    private var animationView: LottieAnimationView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateTimer()
        timer = Timer.scheduledTimer(timeInterval: 5.0, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
    }
    
    func addLottie() {
        viewLottie
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        timer?.invalidate()
    }
    
    @objc func updateTimer() {
        updateScreen()
        if(isUpdateStatus_Live) {
            isUpdateStatus_Live = false
            liveLineAPI()
        }
        
        if(isUpdateStatus_OddList) {
            isUpdateStatus_OddList = false
            matchOddListAPI()
        }
        
    }
    
    func updateScreen() {
        viewTeamA_Min.clipsToBounds = true
        viewTeamA_Min.layer.cornerRadius = 5
        
        viewTeamA_Max.clipsToBounds = true
        viewTeamA_Max.layer.cornerRadius = 5
        
        viewTeamB_LiveScr.clipsToBounds = true
        viewTeamB_LiveScr.layer.cornerRadius = 5
        
        viewTeamDraw_LiveScr.clipsToBounds = true
        viewTeamDraw_LiveScr.layer.cornerRadius = 5
        
        
        if parentVC?.matchType == .Live {
            viewLive.isHidden = false
            //viewLive2.isHidden = false
            viewLive3.isHidden = false
            viewRecent.isHidden = true
        }else if parentVC?.matchType == .Upcoming {
            print("Upcoming......")
        }else if parentVC?.matchType == .Recent {
            viewLive.isHidden = true
            //viewLive2.isHidden = true
            viewLive3.isHidden = true
            viewRecent.isHidden = false
        }
        
        if muteStatus == false {
            imgMute.image = UIImage(named: "soundon")
        }else{
            imgMute.image = UIImage(named: "soundoff")
        }
        
        collectionOver.delegate = self
        collectionOver.dataSource = self
        collectionOver.register(UINib(nibName: "LiveLineOverDetailCell_CVC", bundle: nil), forCellWithReuseIdentifier: "LiveLineOverDetailCell_CVC")
        
        viewSessionSummary.updateCornerRadius(cornerRadius: 5)
        
        viewHindi.layer.cornerRadius = 8
        viewHindi.layer.borderWidth = 2
        viewHindi.layer.borderColor = UIColor(named: "4DA984")?.withAlphaComponent(0.3).cgColor
        
        viewEnglish.layer.cornerRadius = 8
        viewEnglish.layer.borderWidth = 2
        viewEnglish.layer.borderColor = UIColor(named: "4DA984")?.withAlphaComponent(0.3).cgColor

        tblMatchInningList.delegate = self
        tblMatchInningList.dataSource = self
        tblMatchInningList.register(UINib(nibName: "MatchDetailLiveLineInningCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchDetailLiveLineInningCell_TVC")
        tblMatchInningList.addObserver(self, forKeyPath: "contentSize", options: .new, context: nil)
    }
    
    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        if(keyPath == "contentSize"){
            if let newvalue = change?[.newKey] as? CGSize {
                if object as? UITableView == tblMatchInningList {
                    heightInning.constant = newvalue.height
                }
            }
        }
    }
    

    @IBAction func actionTeamAScore(_ sender: UIButton) {
    }
    
    @IBAction func actionTeamBScore(_ sender: UIButton) {
    }
    
    @IBAction func actionMute(_ sender: UIButton) {
        if muteStatus == false {
            muteStatus = true
            imgMute.image = UIImage(named: "soundoff")
        }else{
            muteStatus = false
            imgMute.image = UIImage(named: "soundon")
        }
    }
    
    
}


extension MatchDetail_LIVELINE_Screen_VC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout  {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return matchLiveLineModel?.data.last4Overs?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LiveLineOverDetailCell_CVC", for: indexPath) as! LiveLineOverDetailCell_CVC
        let data = matchLiveLineModel?.data.last4Overs?[indexPath.row]
        
        cell.balls = data?.balls ?? []
        cell.updateCell()
        cell.lbl_Over.text = "Over \(Int(Double(data?.over?.value ?? "0") ?? 0))  "
        cell.lbl_TotalRun.text = "  =  \(Int(Double(data?.runs?.value ?? "0") ?? 0)) Runs"
        
        return cell
    }
    

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let data = matchLiveLineModel?.data.last4Overs?[indexPath.row]
        
        let font = UIFont.systemFont(ofSize: 16)
        let text = "  =  \(Int(Double(data?.runs?.value ?? "0") ?? 0)) Runs"
        let over = "Over \(Int(Double(data?.over?.value ?? "0") ?? 0))  "
        let width = getTextWidth(text, withFont: font) + getTextWidth(over, withFont: font) + CGFloat((data?.balls.count ?? 0)*30)
        let height = CGFloat(30)
        return CGSize(width: width, height: height)
    }
}

extension MatchDetail_LIVELINE_Screen_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sessionHistory.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MatchDetailLiveLineInningCell_TVC") as! MatchDetailLiveLineInningCell_TVC
        
        if(selectedInning.contains(indexPath.row)) {
            cell.viewTableView.isHidden = false
        }else{
            cell.viewTableView.isHidden = true
        }
        cell.sessionFinalData = sessionHistory[indexPath.row]
        cell.updateCell()
        cell.tblSessionSummary.reloadData()
        
        cell.btnHideShow.tag = indexPath.row
        cell.btnHideShow.addTarget(self, action: #selector(updateSelecteSession(_:)), for: .touchUpInside)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    
    @objc func updateSelecteSession(_ sender: UIButton) {
        let contian = selectedInning.contains { value in return value == sender.tag }
        if(contian) {
            selectedInning.removeAll { $0 == sender.tag }
        }else{
            selectedInning.append(sender.tag)
        }
        tblMatchInningList.reloadData()
    }
    
}

extension MatchDetail_LIVELINE_Screen_VC {
    
    func matchOddListAPI() {
        let urlStr = UrlConstant().matchOddHistory
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        let params : [String:String] = [
            "match_id":matchId,
        ]
        print("Url Error : \(urlStr)")
        print(params)
        ApiService.callPostAPI(url: url, params: params) { (status: Int, message: String, data: Data?) in
            print(status)
            if status == 200 {
                self.oddScreenModel = try! JSONDecoder().decode(MatchOddScreen_Model.self, from: data!)
                self.isUpdateStatus_OddList = true
                for item in self.oddScreenModel?.data ?? [] {
                    let over = Double(item.overs?.value ?? "0") ?? 0
                    if(over == 6) {
                        print(item)
                        self.inningsListArr_Data.append(item)
                    }
                }
                
                DispatchQueue.main.async {
                    print(self.inningsListArr_Data)
                    self.tblMatchInningList.reloadData()
                }
            }
        }
    }
    
    func liveLineAPI() {
        let urlStr = UrlConstant().liveMatchURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        let params : [String:String] = [
            "match_id":matchId.replacingOccurrences(of: ".0", with: ""),
        ]
        ApiService.callPostAPI(url: url, params: params) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.matchLiveLineModel = try! JSONDecoder().decode(MatchLiveLineModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.isUpdateStatus_Live = true
                        //MARK: Live Score Data
                        let battingTeam = Double(self.matchLiveLineModel?.data.battingTeam?.value ?? "0") ?? 0
                        let teamA_ID = Double(self.matchLiveLineModel?.data.teamAID?.value ?? "0") ?? 0
                        let teamB_ID = Double(self.matchLiveLineModel?.data.teamBID?.value ?? "0") ?? 0

                        if(battingTeam == teamA_ID){
                            
                            self.parentVC?.updateTitle(name: "\(self.matchLiveLineModel?.data.teamAShort?.value ?? "") v \(self.matchLiveLineModel?.data.teamBShort?.value ?? "")")
                            
                            let scoreTeamA = (self.matchLiveLineModel?.data.teamAScores?.value ?? "")
                            let overTeamA = (self.matchLiveLineModel?.data.teamAOver?.value ?? "")
                            
                            self.lbl_TeamName.text = self.matchLiveLineModel?.data.teamAShort?.value ?? ""
                            self.lbl_TeamScore.attributedText = createAttributedString_Live(scoreWickets: "\(scoreTeamA)",overs: "(\(overTeamA))")
                            self.lbl_CRR.text = "CRR \(String(format: "%.2f", Double(self.matchLiveLineModel?.data.currRate?.value ?? "0") ?? 0))"
                            self.lbl_REQ.text = "REQ \(String(format: "%.2f", Double(self.matchLiveLineModel?.data.rrRate?.value ?? "0") ?? 0))"
                        }else if(battingTeam == teamB_ID){
                            
                            self.parentVC?.updateTitle(name: "\(self.matchLiveLineModel?.data.teamBShort?.value ?? "") v \(self.matchLiveLineModel?.data.teamAShort?.value ?? "")")
                            
                            let scoreTeamB = (self.matchLiveLineModel?.data.teamBScores?.value ?? "")
                            let overTeamB = (self.matchLiveLineModel?.data.teamBOver?.value ?? "")
                            
                            self.lbl_TeamName.text = self.matchLiveLineModel?.data.teamBShort?.value ?? ""
                            self.lbl_TeamScore.attributedText = createAttributedString_Live(scoreWickets: "\(scoreTeamB)",overs: "(\(overTeamB))")
                            self.lbl_CRR.text = "CRR \(String(format: "%.2f", Double(self.matchLiveLineModel?.data.currRate?.value ?? "0") ?? 0))"
                            self.lbl_REQ.text = "REQ \(String(format: "%.2f", Double(self.matchLiveLineModel?.data.rrRate?.value ?? "0") ?? 0))"
                        }
                        
                        
                        
                        
                        //MARK: Live Score running
                        self.lbl_TeamA_liveName.text = "\(self.matchLiveLineModel?.data.teamAShort?.value ?? "")"
                        let num0 = "\(self.matchLiveLineModel?.data.minRate?.value ?? "0")"
                        self.lbl_TeamA_liveScr1.text = "\(updateRound(value: num0))".components(separatedBy: ".").last
                        let num10 = "\(self.matchLiveLineModel?.data.maxRate?.value ?? "0")"
                        self.lbl_TeamA_liveScr2.text = "\(updateRound(value: num10))".components(separatedBy: ".").last
                        
                        self.lbl_TeamB_liveName.text = "\(self.matchLiveLineModel?.data.teamBShort?.value ?? "")"
                        let num1 = "\(self.matchLiveLineModel?.data.min_rate_1?.value ?? "0")"
                        self.lbl_TeamB_liveScr1.text = updateRound(value: num1)
                        let num11 = "\(self.matchLiveLineModel?.data.max_rate_1?.value ?? "0")"
                        self.lbl_TeamB_liveScr2.text = updateRound(value: num11)
                        
                        self.lbl_TeamDraw_liveName.text = "\(self.matchLiveLineModel?.data.teamBShort?.value ?? "")"
                        let num2 = "\(self.matchLiveLineModel?.data.min_rate_2?.value ?? "0")"
                        self.lbl_TeamDraw_liveScr1.text = updateRound(value: num2)
                        let num12 = "\(self.matchLiveLineModel?.data.max_rate_2?.value ?? "0")"
                        self.lbl_TeamDraw_liveScr2.text = updateRound(value: num12)
                        
                        
                        //MARK: Recent Score Data
                        self.lbl_TeamA.text = "\(self.matchLiveLineModel?.data.teamAShort?.value ?? "")"
                        let scoreTeamA = (self.matchLiveLineModel?.data.teamAScores?.value ?? "")
                        let overTeamA = (self.matchLiveLineModel?.data.teamAOver?.value ?? "")
                        self.lbl_TeamAScore.text = "\(scoreTeamA)(\(overTeamA))"
                        
                        self.lbl_TeamB.text = "\(self.matchLiveLineModel?.data.teamBShort?.value ?? "")"
                        let scoreTeamB = (self.matchLiveLineModel?.data.teamBScores?.value ?? "")
                        let overTeamB = (self.matchLiveLineModel?.data.teamBOver?.value ?? "")
                        self.lbl_TeamBScore.text = "\(scoreTeamB)(\(overTeamB))"
                        
                        self.lbl_MatchStatus.text = "\(self.matchLiveLineModel?.data.firstCircle?.value ?? "")"
                        
                        
                        
                        
                       
                        
                        
                        
                        //MARK: Other Data
                        
                        self.lbl_BallStatus.text = "\(self.matchLiveLineModel?.data.firstCircle?.value ?? "")"
                        
                                            
                        let liveStatus = "\(self.matchLiveLineModel?.data.trail_lead?.value ?? "")"
                        let liveStatus1 = "\(self.matchLiveLineModel?.data.toss?.value ?? "")"
                        
                        if(liveStatus != "") {
                            self.lbl_LiveStatus.text = liveStatus
                            self.lbl_LiveMatchStatus.text = liveStatus
                        }else if(liveStatus1 != "") {
                            self.lbl_LiveStatus.text = liveStatus1
                            self.lbl_LiveMatchStatus.text = liveStatus1
                        }
                        
                        
                        for i in 0..<(self.matchLiveLineModel?.data.batsman.count ?? 0) {
                            let data = self.matchLiveLineModel?.data.batsman[i]
                            if(i == 0) {
                                self.lbl_BatsManA.text = "\(data?.name?.value ?? "")"
                                self.lbl_BatsManA_R.text = "\(Int(Double(data?.run?.value ?? "0") ?? 0))"
                                self.lbl_BatsManA_B.text = "\(Int(Double(data?.ball?.value ?? "0") ?? 0))"
                                self.lbl_BatsManA_4s.text = "\(Int(Double(data?.fours?.value ?? "0") ?? 0))"
                                self.lbl_BatsManA_6s.text = "\(Int(Double(data?.sixes?.value ?? "0") ?? 0))"
                                self.lbl_BatsManA_SR.text = "\(data?.strikeRate?.value ?? "")"
                            }else if(i == 1) {
                                self.lbl_BatsManB.text = "\(data?.name?.value ?? "")"
                                self.lbl_BatsManB_R.text = "\(Int(Double(data?.run?.value ?? "0") ?? 0))"
                                self.lbl_BatsManB_B.text = "\(Int(Double(data?.ball?.value ?? "0") ?? 0))"
                                self.lbl_BatsManB_4s.text = "\(Int(Double(data?.fours?.value ?? "0") ?? 0))"
                                self.lbl_BatsManB_6s.text = "\(Int(Double(data?.sixes?.value ?? "0") ?? 0))"
                                self.lbl_BatsManB_SR.text = "\(data?.strikeRate?.value ?? "")"
                            }
                        }
                                                
                        let partnerShip_R = "\(Int(Double(self.matchLiveLineModel?.data.partnership?.run?.value ?? "") ?? 0))"
                        let partnerShip_B = "\(Int(Double(self.matchLiveLineModel?.data.partnership?.ball?.value ?? "") ?? 0))"
                        self.lbl_PartnerShip.text = "Partnership: \(partnerShip_R)(\(partnerShip_B))"
                        
                        let lastWkt_Name = self.matchLiveLineModel?.data.lastwicket?.player?.value ?? ""
                        let lastWkt_R = "\(Int(Double(self.matchLiveLineModel?.data.lastwicket?.run?.value ?? "") ?? 0))"
                        let lastWkt_B = "\(Int(Double(self.matchLiveLineModel?.data.lastwicket?.ball?.value ?? "") ?? 0))"
                        self.lbl_LastWkt.text = "\(lastWkt_Name) \(lastWkt_R)(\(lastWkt_B))"
                        self.lbl_NextBatsman.text = ""
                        
                        var yetToBat = ""
                        for item in self.matchLiveLineModel?.data.yetToBet ?? [] {
                            yetToBat.append("\(item?.value ?? ""), ")
                        }
                        self.lbl_YetToBat.text = "\(yetToBat)"
                        
                        
                        self.lbl_Bowler.text = "\(self.matchLiveLineModel?.data.bolwer?.name?.value ?? "")"
                        self.lbl_Bowler_Over.text = "\(self.matchLiveLineModel?.data.bolwer?.over?.value ?? "")"
                        self.lbl_Bowler_Mdn.text = "--"
                        self.lbl_Bowler_Run.text = "\(self.matchLiveLineModel?.data.bolwer?.run?.value ?? "")"
                        self.lbl_Bowler_Wkt.text = "\(self.matchLiveLineModel?.data.bolwer?.wicket?.value ?? "")"
                        self.lbl_Bowler_eco.text = "\(self.matchLiveLineModel?.data.bolwer?.economy?.value ?? "")"
                        
                        if(scoreTeamA == "" && overTeamA == "") {
                            self.lbl_TeamA_Score.text = "\(self.matchLiveLineModel?.data.teamAShort?.value ?? ""): Yet to Bat"
                        }else{
                            self.lbl_TeamA_Score.text = "\(self.matchLiveLineModel?.data.teamAShort?.value ?? ""): \(scoreTeamA)(\(overTeamA))"
                        }
                        
                        if(scoreTeamB == "" && overTeamB == "") {
                            self.lbl_TeamB_Score.text = "\(self.matchLiveLineModel?.data.teamBShort?.value ?? ""): Yet to Bat"
                        }else{
                            self.lbl_TeamB_Score.text = "\(self.matchLiveLineModel?.data.teamBShort?.value ?? ""): \(scoreTeamB)(\(overTeamB))"
                        }
                        self.collectionOver.reloadData()
                        self.lbl_SessionSummry.attributedText = "\(self.matchLiveLineModel?.data.session?.value ?? "")".html2Attributed
                        
                        self.commentryCodeUpdate()
                        if let jsonData = data {
                            self.createSessionSummary(jsonData: jsonData)
                        }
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

        }
    }
    
    func commentryCodeUpdate() {
        let commentry = self.matchLiveLineModel?.data.firstCircle?.value ?? ""
        let count = self.matchLiveLineModel?.data.last36Ball?.count ?? 0
        print("last Commentry : ",lastCommentry)
        print("Count : ",count)
        print("Commentry",commentry)
        matchResult = self.matchLiveLineModel?.data.result?.value ?? ""
        if matchResult == "" {
            DispatchQueue.main.async {
                if lastCommentry != commentry {
                    
                    var commentryArray = UserDefaults.standard.array(forKey: "CommentryList") as? [String]
                    let contain = commentryArray?.contains { item in return item == lastCommentry }
                    print("contain - \(contain ?? false)")
                    if(!(contain ?? false)) {
                        commentryArray?.append(lastCommentry)
                        print("CommentryArray List- \(commentryArray ?? [])")
                        UserDefaults.standard.set(commentryArray, forKey: "CommentryList")
                    }
                    
                    
                    
                    lastCommentry = commentry
                    var newcomentry = updateCommentry(commentry: "\(commentry)")
                    if newcomentry == "" {
                        newcomentry = commentry
                    }
                    let utterance = AVSpeechUtterance(string: "\(newcomentry)")
                    utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
                    utterance.rate = 0.5
                    if muteStatus == false {
                        self.synthesizer.speak(utterance)
                    }
                }
            }
        }
    }
    
    func createSessionSummary(jsonData: Data) {
        sessionHistory.removeAll()
        do{
            if let jsonObject = try JSONSerialization.jsonObject(with: jsonData, options: []) as? [String: Any],
               let dataDict = jsonObject["data"] as? [String: Any] {
                let sHistoryKeys = dataDict.keys.filter { $0.hasPrefix("s_history") }
                
                for key in sHistoryKeys {
                    if let historyArray = dataDict[key] as? [[String: Any]] {
                        print("Section: \(key)")
                        var sessionHistoryValue: [SessionHistoryStr] = []
                        for entry in historyArray {
                            if let teamID = entry["team_id"], let over = entry["over"], let sOMin = entry["s_o_min"],
                               let sMin = entry["s_min"], let sOMax = entry["s_o_max"], let sMax = entry["s_max"],
                               let maxRate = entry["max_rate"], let minRate = entry["min_rate"], let favTeam = entry["fav_team"],
                               let wicket = entry["wicket"], let score = entry["score"] {
                                
                                let sessionHistoryData = SessionHistoryStr(
                                    favTeam: "\(favTeam)",
                                    over: "\(over)",
                                    sOMax: "\(sOMax)",
                                    sMax: "\(sMax)",
                                    minRate: "\(minRate)",
                                    wicket: "\(wicket)",
                                    score: "\(score)",
                                    teamID: "\(teamID)",
                                    sOMin: "\(sOMin)",
                                    maxRate: "\(maxRate)",
                                    sMin: "\(sMin)"
                                )
                                sessionHistoryValue.append(sessionHistoryData)
                            }
                        }
                        
                        let teamId_A = Double(self.matchLiveLineModel?.data.teamAID?.value ?? "0") ?? 0
                        let teamId_B = Double(self.matchLiveLineModel?.data.teamBID?.value ?? "0") ?? 0
                        
                        if(sessionHistoryValue.count > 0) {
                            let teamId = Double(sessionHistoryValue[0].teamID ?? "0") ?? 0
                            if(teamId == teamId_A) {
                                let value = "\(key)"
                                let teamInning = Int(value.compactMap { $0.isNumber ? $0 : nil }.map { String($0) }.joined()) ?? 0
                                print(teamInning)
                                
                                let sessionFinalData = SessionFinalData(
                                    teamName: matchLiveLineModel?.data.teamAShort?.value ?? "",
                                    teamInning: "\(teamInning)",
                                    teamImage: matchLiveLineModel?.data.teamAImg?.value ?? "",
                                    sessionHistory: sessionHistoryValue
                                )
                                sessionHistory.append(sessionFinalData)
                            }
                            
                            
                            if(teamId == teamId_B) {
                                let value = "\(key)"
                                let teamInning = Int(value.compactMap { $0.isNumber ? $0 : nil }.map { String($0) }.joined()) ?? 0
                                
                                let sessionFinalData = SessionFinalData(
                                    teamName: matchLiveLineModel?.data.teamBShort?.value ?? "",
                                    teamInning: "\(teamInning)",
                                    teamImage: matchLiveLineModel?.data.teamBImg?.value ?? "",
                                    sessionHistory: sessionHistoryValue
                                )
                                sessionHistory.append(sessionFinalData)
                            }
                        }
                    }
                }
                
                tblMatchInningList.reloadData()
            }
        }catch{
            print(error)
        }
    }
    
}



struct SessionFinalData {
    let teamName: String
    let teamInning: String
    let teamImage: String
    let sessionHistory: [SessionHistoryStr]
}



struct SessionHistoryStr {
    let favTeam: String?
    let over: String?
    let sOMax: String?
    let sMax: String?
    let minRate: String?
    let wicket: String?
    let score: String?
    let teamID: String?
    let sOMin: String?
    let maxRate: String?
    let sMin: String?
}
