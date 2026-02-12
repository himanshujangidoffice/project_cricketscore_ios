//
//  PlayerDetail_InfoScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 08/08/24.
//

import UIKit

class PlayerDetail_InfoScreen_VC: UIViewController {

    @IBOutlet weak var viewProfileImage: UIView!
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var lbl_PlayerName: UILabel!
    @IBOutlet weak var lbl_PlayerCountry: UILabel!
    
    @IBOutlet weak var lblPersonalInformation: UILabel!
    @IBOutlet weak var lbl_ICCRANKINGS: UILabel!
    @IBOutlet weak var lblTEAMS: UILabel!
    @IBOutlet weak var lblPROFILE: UILabel!

    @IBOutlet weak var lblBornDate_Lable: UILabel!
    @IBOutlet weak var lblBornPlace_Lable: UILabel!
    @IBOutlet weak var lblNikeName_Lable: UILabel!
    @IBOutlet weak var lblRole_Lable: UILabel!
    @IBOutlet weak var lblBattingStyle_Lable: UILabel!
    @IBOutlet weak var lblBowlingStyle_Lable: UILabel!
    
    @IBOutlet weak var lbl_BornDate: UILabel!
    @IBOutlet weak var lbl_BornPlace: UILabel!
    @IBOutlet weak var lbl_NikeName: UILabel!
    @IBOutlet weak var lbl_Role: UILabel!
    @IBOutlet weak var lbl_BattingStyle: UILabel!
    @IBOutlet weak var lbl_BowlingStyle: UILabel!
    
    @IBOutlet weak var lbl_TEST: UILabel!
    @IBOutlet weak var lbl_ODI: UILabel!
    @IBOutlet weak var lbl_T20I: UILabel!
    
    @IBOutlet weak var lbl_Bat: UILabel!
    @IBOutlet weak var lbl_Bowl: UILabel!
    @IBOutlet weak var lbl_AllRound: UILabel!
    
    @IBOutlet weak var lbl_Bat_TestRank: UILabel!
    @IBOutlet weak var lbl_Bat_BestTestRank: UILabel!
    @IBOutlet weak var lbl_Bat_ODIRank: UILabel!
    @IBOutlet weak var lbl_Bat_BestODIRank: UILabel!
    @IBOutlet weak var lbl_Bat_T20Rank: UILabel!
    @IBOutlet weak var lbl_Bat_BestT20Rank: UILabel!
    
    @IBOutlet weak var lbl_Bowl_TestRank: UILabel!
    @IBOutlet weak var lbl_Bowl_BestTestRank: UILabel!
    @IBOutlet weak var lbl_Bowl_ODIRank: UILabel!
    @IBOutlet weak var lbl_Bowl_BestODIRank: UILabel!
    @IBOutlet weak var lbl_Bowl_T20Rank: UILabel!
    @IBOutlet weak var lbl_Bowl_BestT20Rank: UILabel!
    
    @IBOutlet weak var lbl_All_TestRank: UILabel!
    @IBOutlet weak var lbl_All_BestTestRank: UILabel!
    @IBOutlet weak var lbl_All_ODIRank: UILabel!
    @IBOutlet weak var lbl_All_BestODIRank: UILabel!
    @IBOutlet weak var lbl_All_T20Rank: UILabel!
    @IBOutlet weak var lbl_All_BestT20Rank: UILabel!
    
    @IBOutlet weak var lbl_TeamInfo: UILabel!
    
    @IBOutlet weak var lbl_ProfileInfo: UILabel!
    
    var playerId = ""
    var browsePlayerInfoModel: BrowsePlayerInfoModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print(playerId)
        squadePlayerListAPI()
        updateFont()
    }
    
    func updateFont() {
        lbl_PlayerName.setRobotoFont(style: ._400, size: 15)
        lbl_PlayerCountry.setRobotoFont(style: ._400, size: 14)
        
        lblPersonalInformation.setRobotoFont(style: ._400, size: 14)
        lbl_ICCRANKINGS.setRobotoFont(style: ._400, size: 14)
        lblTEAMS.setRobotoFont(style: ._400, size: 14)
        lblPROFILE.setRobotoFont(style: ._400, size: 14)
        
        lblBornDate_Lable.setRobotoFont(style: ._400, size: 15)
        lblBornPlace_Lable.setRobotoFont(style: ._400, size: 15)
        lblNikeName_Lable.setRobotoFont(style: ._400, size: 15)
        lblRole_Lable.setRobotoFont(style: ._400, size: 15)
        lblBattingStyle_Lable.setRobotoFont(style: ._400, size: 15)
        lblBowlingStyle_Lable.setRobotoFont(style: ._400, size: 15)
        
        lbl_BornDate.setRobotoFont(style: ._400, size: 15)
        lbl_BornPlace.setRobotoFont(style: ._400, size: 15)
        lbl_NikeName.setRobotoFont(style: ._400, size: 15)
        lbl_Role.setRobotoFont(style: ._400, size: 15)
        lbl_BattingStyle.setRobotoFont(style: ._400, size: 15)
        lbl_BowlingStyle.setRobotoFont(style: ._400, size: 15)
        
        lbl_TEST.setRobotoFont(style: ._400, size: 14)
        lbl_ODI.setRobotoFont(style: ._400, size: 14)
        lbl_T20I.setRobotoFont(style: ._400, size: 14)
        
        lbl_Bat.setRobotoFont(style: ._400, size: 14)
        lbl_Bowl.setRobotoFont(style: ._400, size: 14)
        lbl_AllRound.setRobotoFont(style: ._400, size: 14)
        
        lbl_Bat_TestRank.setRobotoFont(style: ._500, size: 14)
        lbl_Bat_BestTestRank.setRobotoFont(style: ._400, size: 14)
        lbl_Bat_ODIRank.setRobotoFont(style: ._500, size: 14)
        lbl_Bat_BestODIRank.setRobotoFont(style: ._400, size: 14)
        lbl_Bat_T20Rank.setRobotoFont(style: ._500, size: 14)
        lbl_Bat_BestT20Rank.setRobotoFont(style: ._400, size: 14)
        
        lbl_Bowl_TestRank.setRobotoFont(style: ._500, size: 14)
        lbl_Bowl_BestTestRank.setRobotoFont(style: ._400, size: 14)
        lbl_Bowl_ODIRank.setRobotoFont(style: ._500, size: 14)
        lbl_Bowl_BestODIRank.setRobotoFont(style: ._400, size: 14)
        lbl_Bowl_T20Rank.setRobotoFont(style: ._500, size: 14)
        lbl_Bowl_BestT20Rank.setRobotoFont(style: ._400, size: 14)
        
        lbl_All_TestRank.setRobotoFont(style: ._500, size: 14)
        lbl_All_BestTestRank.setRobotoFont(style: ._400, size: 14)
        lbl_All_ODIRank.setRobotoFont(style: ._500, size: 14)
        lbl_All_BestODIRank.setRobotoFont(style: ._400, size: 14)
        lbl_All_T20Rank.setRobotoFont(style: ._500, size: 14)
        lbl_All_BestT20Rank.setRobotoFont(style: ._400, size: 14)
        
        lbl_TeamInfo.setRobotoFont(style: ._400, size: 14)
        lbl_ProfileInfo.setRobotoFont(style: ._400, size: 14)
    }

}

extension PlayerDetail_InfoScreen_VC {
    
    func squadePlayerListAPI() {
        let urlStr = UrlConstant().browsePlayerURL + "\(playerId)"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.browsePlayerInfoModel = try! JSONDecoder().decode(BrowsePlayerInfoModel.self, from: data!)
                    DispatchQueue.main.async { [self] in
                                                
                        viewProfileImage.layer.cornerRadius = viewProfileImage.frame.height/2
                        
                        let image = self.browsePlayerInfoModel?.image?.value ?? ""
                        if let url = URL(string: image) {
                            imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
                        }
                        
                        lbl_PlayerName.text = self.browsePlayerInfoModel?.name?.value ?? ""
                        lbl_PlayerCountry.text = self.browsePlayerInfoModel?.intlTeam?.value ?? ""
                        
                        lbl_BornDate.text = self.browsePlayerInfoModel?.doB?.value ?? ""
                        lbl_BornPlace.text = self.browsePlayerInfoModel?.birthPlace?.value ?? ""
                        lbl_NikeName.text = self.browsePlayerInfoModel?.nickName?.value ?? ""
                        lbl_Role.text = self.browsePlayerInfoModel?.role?.value ?? ""
                        lbl_BattingStyle.text = self.browsePlayerInfoModel?.bat?.value ?? ""
                        lbl_BowlingStyle.text = self.browsePlayerInfoModel?.bowl?.value ?? ""
                        
                        lbl_Bat_TestRank.text = self.browsePlayerInfoModel?.rankings?.bat?.testRank?.value ?? "--"
                        lbl_Bat_BestTestRank.text = "Best: \(self.browsePlayerInfoModel?.rankings?.bat?.testBestRank?.value ?? "0")"
                        lbl_Bat_ODIRank.text = self.browsePlayerInfoModel?.rankings?.bat?.odiRank?.value ?? "--"
                        lbl_Bat_BestODIRank.text = "Best: \(self.browsePlayerInfoModel?.rankings?.bat?.odiBestRank?.value ?? "0")"
                        lbl_Bat_T20Rank.text = self.browsePlayerInfoModel?.rankings?.bat?.t20Rank?.value ?? "--"
                        lbl_Bat_BestT20Rank.text = "Best: \(self.browsePlayerInfoModel?.rankings?.bat?.t20BestRank?.value ?? "0")"
                        
                        lbl_Bowl_TestRank.text = self.browsePlayerInfoModel?.rankings?.bowl?.testRank?.value ?? "--"
                        lbl_Bowl_BestTestRank.text = "Best: \(self.browsePlayerInfoModel?.rankings?.bowl?.testBestRank?.value ?? "0")"
                        lbl_Bowl_ODIRank.text = self.browsePlayerInfoModel?.rankings?.bowl?.odiRank?.value ?? "--"
                        lbl_Bowl_BestODIRank.text = "Best: \(self.browsePlayerInfoModel?.rankings?.bowl?.odiBestRank?.value ?? "0")"
                        lbl_Bowl_T20Rank.text = self.browsePlayerInfoModel?.rankings?.bowl?.t20Rank?.value ?? "--"
                        lbl_Bowl_BestT20Rank.text = "Best: \(self.browsePlayerInfoModel?.rankings?.bowl?.t20BestRank?.value ?? "0")"
                        
                        lbl_All_TestRank.text = self.browsePlayerInfoModel?.rankings?.all?.testRank?.value ?? "--"
                        lbl_All_BestTestRank.text = "Best: \(self.browsePlayerInfoModel?.rankings?.all?.testBestRank?.value ?? "0")"
                        lbl_All_ODIRank.text = self.browsePlayerInfoModel?.rankings?.all?.odiRank?.value ?? "--"
                        lbl_All_BestODIRank.text = "Best: \(self.browsePlayerInfoModel?.rankings?.all?.odiBestRank?.value ?? "0")"
                        lbl_All_T20Rank.text = self.browsePlayerInfoModel?.rankings?.all?.t20Rank?.value ?? "--"
                        lbl_All_BestT20Rank.text = "Best: \(self.browsePlayerInfoModel?.rankings?.all?.t20BestRank?.value ?? "0")"
                        
                        lbl_TeamInfo.text = self.browsePlayerInfoModel?.teams?.value ?? "--"
                        lbl_ProfileInfo.text = self.browsePlayerInfoModel?.bio?.value ?? "--"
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


