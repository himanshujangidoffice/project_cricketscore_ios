//
//  MatchDetailDropDownMatches_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 27/04/25.
//

import UIKit

class MatchDetailDropDownMatches_VC: UIViewController {

    @IBOutlet weak var lblOngoingMatches: UILabel!
    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var tblUpcomingMatchesList: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateScreen()
    }
    
    @IBAction func actionClose(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    func updateScreen() {
        viewMainCard.clipsToBounds = true
        viewMainCard.layer.cornerRadius = 25
        lblOngoingMatches.setRobotoFont(style: ._500, size: 18)
        
        
        tblUpcomingMatchesList.register(UINib(nibName: "MatchDetailDropDownMatchesCell_TVC", bundle: nil), forCellReuseIdentifier: "MatchDetailDropDownMatchesCell_TVC")
        tblUpcomingMatchesList.delegate = self
        tblUpcomingMatchesList.dataSource = self
    }

}

extension MatchDetailDropDownMatches_VC: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 40
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MatchDetailDropDownMatchesCell_TVC") as! MatchDetailDropDownMatchesCell_TVC
        cell.lblTeamName.setRobotoFont(style: ._400, size: 14)
        cell.lblStatus.setRobotoFont(style: ._400, size: 12)
        
        cell.lblTeamName.text = "NOTTS vs SUS"
        cell.lblStatus.text = "Live"
        return cell
    }
    
}


extension MatchDetailDropDownMatches_VC {
    
    
    
}
