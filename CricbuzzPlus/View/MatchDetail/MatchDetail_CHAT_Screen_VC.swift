//
//  MatchDetail_CHAT_Screen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit

class MatchDetail_CHAT_Screen_VC: UIViewController {

    var matchId = ""
    var cricbuzzMatchId = ""
    var parentVC: MatchDetailScreen_VC?
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        NotificationCenter.default.removeObserver(self, name: Notification.Name("MatchDetail_CHAT_Screen_VC"), object: nil)
//        NotificationCenter.default.removeObserver(self, name: Notification.Name("MatchDetailScreen_RemoveTabData"), object: nil)
//
//        NotificationCenter.default.addObserver(self, selector: #selector(self.updateScreenLoadAPI(notification:)), name: Notification.Name("MatchDetail_CHAT_Screen_VC"), object: nil)
//        NotificationCenter.default.addObserver(self, selector: #selector(self.clearData(notification:)), name: Notification.Name("MatchDetailScreen_RemoveTabData"), object: nil)
    }
    
    @objc func clearData(notification: Notification) {
    
    }
    
    @objc func updateScreenLoadAPI(notification: Notification) {
        print("MatchDetail_CHAT_Screen_VC ---- UpdateScreen")
    }


}
