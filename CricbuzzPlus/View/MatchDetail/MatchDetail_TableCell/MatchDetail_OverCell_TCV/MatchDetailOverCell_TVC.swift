//
//  MatchDetailOverCell_TVC.swift
//  iOSFrameworks
//
//  Created by Admin on 06/08/24.
//

import UIKit

class MatchDetailOverCell_TVC: UITableViewCell {

    @IBOutlet weak var collectionBallList: UICollectionView!
    @IBOutlet weak var lbl_OverDetail: UILabel!
    @IBOutlet weak var lbl_Run: UILabel!
    @IBOutlet weak var lbl_Over: UILabel!
    
    var overList: [String] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func updateCell() {
        collectionBallList.delegate = self
        collectionBallList.dataSource = self
        collectionBallList.register(UINib(nibName: "MatchDetailOverBallCell_CVC", bundle: nil), forCellWithReuseIdentifier: "MatchDetailOverBallCell_CVC")
    }
    
}

extension MatchDetailOverCell_TVC:UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return overList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MatchDetailOverBallCell_CVC", for: indexPath) as! MatchDetailOverBallCell_CVC
        cell.viewMainCard.layer.cornerRadius = 10
        let data = overList[indexPath.row]
        
        cell.lbl_BallDetail.text = data
        if(data.lowercased() == "w") {
            cell.viewMainCard.backgroundColor = UIColor(named: "wicket_color")
        }else if(data.lowercased() == "1") {
            cell.viewMainCard.backgroundColor = UIColor(named: "68BA7F")
        }else if(data.lowercased() == "4") {
            cell.viewMainCard.backgroundColor = UIColor(named: "5DAFEB")
        }else if(data.lowercased() == "6") {
            cell.viewMainCard.backgroundColor = UIColor(named: "CE86E4")
        }else{
            cell.viewMainCard.backgroundColor = UIColor(named: "9A9B9D")
        }
        
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 20, height: 20)
    }
    
}
