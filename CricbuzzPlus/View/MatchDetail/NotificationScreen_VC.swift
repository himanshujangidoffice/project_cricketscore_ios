//
//  NotificationScreen_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 03/07/24.
//

import UIKit

struct NotifiationModel {
    var name:String
    var isSelected: Bool
}

class NotificationScreen_VC: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource {

    @IBOutlet weak var tapGesture: UIView!
    @IBOutlet weak var viewCard: UIView!
    @IBOutlet weak var notificationList_collection: UICollectionView!
    @IBOutlet weak var viewSubmitButton: UIView!
    var notificationList:[NotifiationModel] = [
        NotifiationModel(name: "Match Start", isSelected: false),
        NotifiationModel(name: "Match Toss", isSelected: false),
        NotifiationModel(name: "Match Result", isSelected: false),
        NotifiationModel(name: "Player 50", isSelected: false),
        NotifiationModel(name: "Player 100", isSelected: false),
        NotifiationModel(name: "Player 200", isSelected: false),
        NotifiationModel(name: "Four", isSelected: false),
        NotifiationModel(name: "Six", isSelected: false),
        NotifiationModel(name: "Wicket", isSelected: false),
    ]
    
    var matchId = ""
    var matchStartValue = false
    var tossValue = false
    var resulttValue = false
    var fiftyValue = false
    var hundradeValue = false
    var twohundradeValue = false
    var fourrValue = false
    var sixValue = false
    var wicketValue = false
    
    var notificationModel: NotificationModel?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let swipGesture = UISwipeGestureRecognizer(target: self, action: #selector(dismissScreen))
        swipGesture.direction = .down
        tapGesture.addGestureRecognizer(swipGesture)
        
        
        viewSubmitButton.layer.cornerRadius = 8
        viewCard.layer.cornerRadius = 15
        viewCard.layer.maskedCorners = [.layerMinXMinYCorner,.layerMaxXMinYCorner]
        
        notificationList_collection.delegate = self
        notificationList_collection.dataSource = self
        notificationList_collection.register(UINib(nibName: "NotificationCollectionCell_CVC", bundle: nil), forCellWithReuseIdentifier: "NotificationCollectionCell_CVC")
        
        getNotificationDetail(matchId: matchId, token: "fcmTokenVal")
    }
    
    @IBAction func actionSubmit(_ sender: UIButton) {
        let params:[String:Any] = [
            "match_id":"\(matchId)",
            "matchStart": matchStartValue,
            "toss": tossValue,
            "result": resulttValue,
            "fifty": fiftyValue,
            "hundrade": hundradeValue,
            "twohundrade": twohundradeValue,
            "four": fourrValue,
            "six": sixValue,
            "wicket": wicketValue,
            "token": "fcmTokenVal",
        ]
        
        updateNotificationDetail(params: params)
    }
    
    
    @objc func dismissScreen() {
        self.dismiss(animated: true)
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return notificationList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NotificationCollectionCell_CVC", for: indexPath) as! NotificationCollectionCell_CVC
        cell.updateCell(isSelected: notificationList[indexPath.row].isSelected)
        cell.lbl_Title.text = notificationList[indexPath.row].name
        cell.imgIcon.image = UIImage(named: notificationList[indexPath.row].name)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        notificationList[indexPath.row].isSelected = !notificationList[indexPath.row].isSelected
        notificationList_collection.reloadData()
        
        if(indexPath.row == 0) {
            matchStartValue = !matchStartValue
        }else if(indexPath.row == 1) {
            tossValue = !tossValue
        }else if(indexPath.row == 2) {
            resulttValue = !resulttValue
        }else if(indexPath.row == 3) {
            fiftyValue = !fiftyValue
        }else if(indexPath.row == 4) {
            hundradeValue = !hundradeValue
        }else if(indexPath.row == 5) {
            twohundradeValue = !twohundradeValue
        }else if(indexPath.row == 6) {
            fourrValue = !fourrValue
        }else if(indexPath.row == 7) {
            sixValue = !sixValue
        }else if(indexPath.row == 8) {
            wicketValue = !wicketValue
        }
        
    }
    
    

}


extension NotificationScreen_VC: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (view.frame.width/3 - 25)
        return CGSize(width: width, height: width)
    }
}

extension NotificationScreen_VC {
    
    func getNotificationDetail(matchId:String,token:String) {
        let urlStr = UrlConstant().subscribeMatchDetailsURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        
        let params = [
            "match_id":"\(matchId)",
            "token":"\(token)"
        ]
        
        ApiService.callPostAPI(url: url, params: params) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                if let data = data {
                    self.notificationModel = try! JSONDecoder().decode(NotificationModel.self, from: data)
                    DispatchQueue.main.async {
                        self.matchStartValue = false
                        self.tossValue = false
                        self.resulttValue = false
                        self.fiftyValue = false
                        self.hundradeValue = false
                        self.twohundradeValue = false
                        self.fourrValue = false
                        self.sixValue = false
                        self.wicketValue = false
                        
                        let matchStartValue = self.notificationModel?.data?.matchStart?.value ?? "false"
                        let tossValue = self.notificationModel?.data?.toss?.value ?? "false"
                        let resulttValue = self.notificationModel?.data?.result?.value ?? "false"
                        let fiftyValue = self.notificationModel?.data?.fifty?.value ?? "false"
                        let hundradeValue = self.notificationModel?.data?.hundrade?.value ?? "false"
                        let twohundradeValue = self.notificationModel?.data?.twohundrade?.value ?? "false"
                        let fourrValue = self.notificationModel?.data?.four?.value ?? "false"
                        let sixValue = self.notificationModel?.data?.six?.value ?? "false"
                        let wicketValue = self.notificationModel?.data?.wicket?.value ?? "false"
                        
                        if(matchStartValue == "true") {
                            self.notificationList[0].isSelected = true
                            self.matchStartValue = true
                        }
                        if(tossValue == "true") {
                            self.notificationList[1].isSelected = true
                            self.tossValue = true
                        }
                        if(resulttValue == "true") {
                            self.notificationList[2].isSelected = true
                            self.resulttValue = true
                        }
                        if(fiftyValue == "true") {
                            self.notificationList[3].isSelected = true
                            self.fiftyValue = true
                        }
                        if(hundradeValue == "true") {
                            self.notificationList[4].isSelected = true
                            self.hundradeValue = true
                        }
                        if(twohundradeValue == "true") {
                            self.notificationList[5].isSelected = true
                            self.twohundradeValue = true
                        }
                        if(fourrValue == "true") {
                            self.notificationList[6].isSelected = true
                            self.fourrValue = true
                        }
                        if(sixValue == "true") {
                            self.notificationList[7].isSelected = true
                            self.sixValue = true
                        }
                        if(wicketValue == "true") {
                            self.notificationList[8].isSelected = true
                            self.wicketValue = true
                        }
                        self.notificationList_collection.reloadData()
                    }
                }
            }else{
                print("Error")
            }
        }
    }
    
    func updateNotificationDetail(params:[String:Any]) {
        let urlStr = UrlConstant().subscribeMatchURL
        
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        
        ApiService.callPostAPI(url: url, params: params) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                DispatchQueue.main.async {
                    self.dismiss(animated: true) {
                        
                    }
                }
            }else{
                print("Error")
            }
        }
    }
    
}



// MARK: - NotificationModel
struct NotificationModel: Codable {
    let data: DataNotificationModel?
    let errors, msg: DynamicObject?
    let status: DynamicObject?
}

// MARK: - DataClass
struct DataNotificationModel: Codable {
    let createdAt: DynamicObject?
    let fifty, four, hundrade: DynamicObject?
    let id: DynamicObject?
    let matchStart: DynamicObject?
    let matchID: DynamicObject?
    let result, six: DynamicObject?
    let token: DynamicObject?
    let toss, twohundrade: DynamicObject?
    let updatedAt: DynamicObject?
    let wicket: DynamicObject?

    enum CodingKeys: String, CodingKey {
        case createdAt, fifty, four, hundrade, id, matchStart
        case matchID = "match_id"
        case result, six, token, toss, twohundrade, updatedAt, wicket
    }
}
