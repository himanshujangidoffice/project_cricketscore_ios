//
//  MatchDetail_ODDS_Screen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit

class MatchDetail_ODDS_Screen_VC: UIViewController, UITableViewDelegate, UITableViewDataSource, UICollectionViewDataSource, UICollectionViewDelegate {
    var matchType: MatchDetailType = .Live
    
    var matchId = ""
    var cricbuzzMatchId = ""
    
    @IBOutlet weak var tblOddsList: UITableView!
    @IBOutlet weak var inningsList: UICollectionView!
    var selectedIndex:[Int] = []
    var oddScreenModel : MatchOddScreen_Model?
    
    var inningsListArr_Data:[[OddScreenData]] = []
    var inningsListArr:[Int] = []
    var finalOddsList:[[Int]] = []
    var selectedInning = 0
    
    var parentVC: MatchDetailScreen_VC?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        selectedIndex.removeAll()
        oddScreenModel = nil
        inningsListArr_Data.removeAll()
        inningsListArr.removeAll()
        finalOddsList.removeAll()
        tblOddsList.reloadData()
        inningsList.reloadData()
        
        onLoadScreen()
        matchOddListAPI()
    }
    
    func onLoadScreen() {
        inningsList.delegate = self
        inningsList.dataSource = self
        inningsList.register(UINib(nibName: "OddInningCell_CVC", bundle: nil), forCellWithReuseIdentifier: "OddInningCell_CVC")
        
        tblOddsList.delegate = self
        tblOddsList.dataSource = self
        tblOddsList.register(UINib(nibName: "MatchDetailOddsCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchDetailOddsCell_TVC")
    }
    
}

extension MatchDetail_ODDS_Screen_VC: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return inningsListArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "OddInningCell_CVC", for: indexPath) as! OddInningCell_CVC
        cell.viewMainCard.layer.cornerRadius = 5
        cell.lbl_InningDetail.text = "\(inningsListArr[indexPath.row])st inns"
        if(selectedInning == indexPath.row) {
            cell.viewMainCard.backgroundColor = UIColor(named: "primaryColor_4EAB86")!
        }else{
            cell.viewMainCard.backgroundColor = UIColor(named: "757575")!
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedInning = indexPath.row
        tblOddsList.reloadData()
        inningsList.reloadData()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let font = UIFont.systemFont(ofSize: 16)
        let width = CGFloat(110)
        let height = CGFloat(30)
        return CGSize(width: width, height: height)
    }
    
}

extension MatchDetail_ODDS_Screen_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return (inningsListArr_Data.count > 0) ? finalOddsList[selectedInning].count : 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MatchDetailOddsCell_TVC") as! MatchDetailOddsCell_TVC
        
        cell.lbl_Over.setRobotoFont(style: ._400, size: 14)
        cell.lbl_Over.text = "\(finalOddsList[selectedInning][indexPath.row]) Over"
        
        let arrayList = inningsListArr_Data[selectedInning].filter { value in
            let ovaerValue = Double(value.overs?.value ?? "0") ?? 0
            print("ovaerValue : \(ovaerValue) - \(ceil(ovaerValue))")
            return ceil(ovaerValue) == Double(finalOddsList[selectedInning][indexPath.row])
        }
        cell.inningsListArr = arrayList
        cell.updateCell()
        if(selectedIndex.contains(where: { value in
            return value == indexPath.row
        })) {
            cell.viewBallSection.isHidden = false
        }else{
            cell.viewBallSection.isHidden = true
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if(!selectedIndex.contains(where: { value in return value == indexPath.row })) {
            selectedIndex.append(indexPath.row)
        }else{
            selectedIndex = selectedIndex.filter { $0 != indexPath.row }
        }
        tblOddsList.reloadData()
    }
    
}

extension MatchDetail_ODDS_Screen_VC {
    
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
                for item in self.oddScreenModel?.data ?? [] {
                    let inning = Int(Double(item.inning?.value ?? "0") ?? 0)
                    self.inningsListArr.append(inning)
                }
                let uniqueInningsSet = Set(self.inningsListArr)
                let uniqueInningsArr = Array(uniqueInningsSet)
                
                self.inningsListArr = uniqueInningsArr.sorted()
                for item in self.inningsListArr {
                    let data = self.oddScreenModel?.data ?? []
                    let arrayList = data.filter { value in
                        let inning = Int(Double(value.inning?.value ?? "0") ?? 0)
                        return inning == item
                    }
                    self.inningsListArr_Data.append(arrayList)
                }
                
                for item in self.inningsListArr_Data {
                    var over:[Int] = []
                    print("item count- \(item.count)")
                    for data in item {
                        let ovaerValue = Int(ceil(Double(data.overs?.value ?? "0") ?? 0))
                        print("ovaerValue - \(ovaerValue) - \(data.overs?.value ?? "0")")
                        over.append(ovaerValue)
                    }
                    print("over count - \(over.count)")
                    print("over - \(over)")
                    let uniqueOverSet = Set(over)
                    var uniqueOverArr = Array(uniqueOverSet)
                    uniqueOverArr.sort()
                    print(uniqueOverArr.reversed())
                    print(uniqueOverArr.count)
                    self.finalOddsList.append(uniqueOverArr.reversed())
                }
                DispatchQueue.main.async {
                    UITableView.performWithoutAnimation {
                        self.tblOddsList.reloadData()
                        self.inningsList.reloadData()
                    }
                }
            }
        }
    }

}
