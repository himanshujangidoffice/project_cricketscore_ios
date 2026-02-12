//
//  HomeTab_MatchesCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 17/07/24.
//

import UIKit
import Kingfisher

class HomeTab_MatchesCell_TVC: UITableViewCell {
    
    @IBOutlet weak var lblMatchTitle: UILabel!
    @IBOutlet weak var collection_MatchesList: UICollectionView!
    @IBOutlet weak var pageController: UIPageControl!
    var parentViewController: UIViewController?
    var matchesList: [HomeListData] = []
    var searchWorkItem: DispatchWorkItem?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCollectionView()
        setupPageControl()
        updateFontStyle()
    }
    
    func updateFontStyle() {
        lblMatchTitle.setRobotoFont(style: ._500, size: 16)
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func updateCell() {
        collection_MatchesList.reloadData()
        
        // Validate data before updating page controller and scrolling
        if matchesList.isEmpty {
            pageController.numberOfPages = 0
            pageController.currentPage = 0
            return
        }
        
        pageController.numberOfPages = matchesList.count
        pageController.currentPage = 0
        scrollToInitialPosition()
    }
    
    
    
    private func setupCollectionView() {
        collection_MatchesList.register(UINib(nibName: "MatchesCell_CVC", bundle: nil), forCellWithReuseIdentifier: "MatchesCell_CVC")
        collection_MatchesList.delegate = self
        collection_MatchesList.dataSource = self
        if let layout = collection_MatchesList.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 10
            layout.itemSize = CGSize(width: collection_MatchesList.frame.width - 50, height: 195)
            layout.sectionInset = UIEdgeInsets(top: 0, left: 25, bottom: 0, right: 25)
        }
        collection_MatchesList.isPagingEnabled = false
        collection_MatchesList.decelerationRate = .fast
    }
    
    private func setupPageControl() {
        pageController.hidesForSinglePage = true
        pageController.pageIndicatorTintColor = .lightGray
        pageController.currentPageIndicatorTintColor = .black
    }
    
    private func scrollToInitialPosition() {
        guard !matchesList.isEmpty else { return } // Ensure there is data to scroll
        let initialIndexPath = IndexPath(item: matchesList.count * 10, section: 0)
        collection_MatchesList.scrollToItem(at: initialIndexPath, at: .centeredHorizontally, animated: false)
    }
}

extension HomeTab_MatchesCell_TVC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return matchesList.count * 1000 // Large multiplier for infinite scrolling
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MatchesCell_CVC", for: indexPath) as! MatchesCell_CVC
        
        cell.lbl_MatchDate.setRobotoFont(style: ._400, size: 13)
        cell.lbl_Team_A.setRobotoFont(style: ._400, size: 15)
        cell.lbl_Team_B.setRobotoFont(style: ._400, size: 15)
        cell.btnSchedule.setRobotoFont(style: ._400, size: 13)
        cell.lbl_currentMatch.setRobotoFont(style: ._400, size: 12)
        cell.lbl_MinRate.setRobotoFont(style: ._400, size: 12)
        cell.lbl_MaxRate.setRobotoFont(style: ._400, size: 12)
        cell.lbl_Status.setRobotoFont(style: ._400, size: 14)
        
       
        
        let actualIndex = indexPath.item % matchesList.count
        let data = matchesList[actualIndex]
        
        cell.lbl_MatchDate.text = "\(data.matchs?.value ?? ""), \(data.series?.value ?? "")"
        if let url = URL(string: "\(data.team_a_img?.value ?? "")") {
            cell.img_Team_A.kf.setImage(with: url, placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lbl_Team_A.text = data.team_a_short?.value ?? ""
        
        if (data.team_a_scores_over?.count ?? 0) > 0 {
            var teamAScore = ""
            var teamAOver = ""
            for item in data.team_a_scores_over ?? [] {
                teamAScore.append("\(item.score?.value ?? "") & ")
                teamAOver.append("\(item.over?.value ?? "") & ")
            }
            if teamAScore.count >= 3 { teamAScore = String(teamAScore.dropLast(2)) }
            if teamAOver.count >= 3 { teamAOver = String(teamAOver.dropLast(2)) }
            cell.lbl_Team_A_Run.attributedText = attributedString_TeamRun(team: "\(teamAScore) ", run: " \(teamAOver)")
        } else {
            cell.lbl_Team_A_Run.attributedText = attributedString_TeamRun(team: "Yet to Bat", run: "")
        }
        
        if let url = URL(string: "\(data.team_b_img?.value ?? "")") {
            cell.img_Team_B.kf.setImage(with: url, placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lbl_Team_B.text = data.team_b_short?.value ?? ""
        
        if (data.team_b_scores_over?.count ?? 0) > 0 {
            var teamBScore = ""
            var teamBOver = ""
            for item in data.team_b_scores_over ?? [] {
                teamBScore.append("\(item.score?.value ?? "") & ")
                teamBOver.append("\(item.over?.value ?? "") & ")
            }
            if teamBScore.count >= 3 { teamBScore = String(teamBScore.dropLast(2)) }
            if teamBOver.count >= 3 { teamBOver = String(teamBOver.dropLast(2)) }
            cell.lbl_Team_B_Run.attributedText = attributedString_TeamRun(team: "\(teamBScore) ", run: " \(teamBOver)")
        } else {
            cell.lbl_Team_B_Run.attributedText = attributedString_TeamRun(team: "Yet to Bat", run: "")
        }
        
        //cell.lbl_Status.text = data.toss?.value ?? ""
        
        if((data.fav_team?.value ?? "") == "") {
            cell.viewCurrentMatch.isHidden = true
        }else{
            cell.viewCurrentMatch.isHidden = false
        }
        cell.lbl_currentMatch.text = data.fav_team?.value ?? ""
        
        let status = data.match_status?.value ?? ""
        if(status.lowercased() == "Live".lowercased()) {
            cell.lbl_Status.text = ""
        }else if(status.lowercased() == "Finished".lowercased()) {
            cell.lbl_Status.text = "\(data.result?.value ?? "")"
            cell.lbl_Status.textColor = UIColor(named: "1A6990")
        }else{
            cell.lbl_Status.textColor = UIColor(named: "wicket_color")
            cell.lbl_Status.text = "\(data.match_date?.value ?? ""), \(data.match_time?.value ?? "")"
        }
        
        
        let minRate = "\(data.min_rate?.value ?? "")".components(separatedBy: ".")
        if minRate.count > 1 {
            cell.lbl_MinRate.text = minRate[1]
        }
        
        print(data.min_rate?.value ?? "")
        if((data.min_rate?.value ?? "") == "" || (Double(data.min_rate?.value ?? "") ?? 0) == 0) {
            cell.viewMinRate.isHidden = true
        }else{
            cell.viewMinRate.isHidden = false
        }
        
        print(data.max_rate?.value ?? "")
        if((data.max_rate?.value ?? "") == "" || (Double(data.max_rate?.value ?? "") ?? 0) == 0) {
            cell.viewMaxRate.isHidden = true
        }else{
            cell.viewMaxRate.isHidden = false
        }
        
        let maxRate = "\(data.max_rate?.value ?? "")".components(separatedBy: ".")
        if maxRate.count > 1 {
            cell.lbl_MaxRate.text = maxRate[1]
        }
        cell.uiUpdate()
        
        cell.btnNotification.tag = (indexPath.item % matchesList.count)
        cell.btnNotification.addTarget(self, action: #selector(actionNotification(_:)), for: .touchUpInside)
        
        cell.btnSchedule.tag = (indexPath.item % matchesList.count)
        cell.btnSchedule.addTarget(self, action: #selector(actionTable(_:)), for: .touchUpInside)
        
        return cell
    }
    
    @objc func actionTable(_ sender: UIButton) {
        print("Schedule Button Clicked")
        
        let story = UIStoryboard(name: "SeriesPage", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "SeriesPageMainScreen_VC") as! SeriesPageMainScreen_VC
        vc.matchId = "\(getSeriesName(actualIndex: sender.tag).0)"
        vc.seriesName = "\(getSeriesName(actualIndex: sender.tag).1)"
        self.parentViewController?.navigationController?.pushViewController(vc, animated: true)
    }
    
    @objc func actionNotification(_ sender: UIButton) {
        print("Notification Button Clicked")
        var matchId = "\(Int(Double(matchesList[sender.tag].match_id?.value ?? "0") ?? 0))"
        
        let story = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "NotificationScreen_VC") as! NotificationScreen_VC
        vc.modalPresentationStyle = .overFullScreen
        vc.matchId = "\(matchId)"
        self.parentViewController?.present(vc, animated: false)
    }
    
    func getSeriesName(actualIndex: Int) -> (String,String) {
        print("Selected Index - \(actualIndex)")
            
        var matchId = ""
        var cricbuzzMatchId = ""
        var seriesId = ""
        var seriesName = ""
        
        let matchDesc = (matchesList[actualIndex].matchs?.value ?? "").lowercased()
        let team1 = (matchesList[actualIndex].team_a?.value ?? "").lowercased()
        let team2 = (matchesList[actualIndex].team_b?.value ?? "").lowercased()
        let series = (matchesList[actualIndex].series?.value ?? "").lowercased()
        var containCheck = [matchDesc,team1,team2,series]
        
        print(CricbuzzMatchApiCall.liveTabListModel_Cricbuzz?.typeMatches ?? [])
        for item in CricbuzzMatchApiCall.liveTabListModel_Cricbuzz?.typeMatches ?? [] {
            for item2 in item?.seriesMatches ?? [] {
                for item3 in item2?.seriesAdWrapper?.matches ?? [] {
                    let matchDesc_Check = (item3?.matchInfo?.matchDesc?.value ?? "").lowercased()
                    let team1_Check = (item3?.matchInfo?.team1?.teamName?.value ?? "").lowercased()
                    let team2_Check = (item3?.matchInfo?.team2?.teamName?.value ?? "").lowercased()
                    let seriesName_Check = (item3?.matchInfo?.seriesName?.value ?? "").lowercased()
                    
                    print("matchDesc_Check - \(matchDesc_Check) - \(matchDesc)")
                    print("team1_Check - \(team1_Check) - \(team1)")
                    print("team2_Check - \(team2_Check) - \(team2)")
                    print("seriesName_Check - \(series) - \(seriesName_Check)\n\n\n")
                    
                    let checkArray = [matchDesc_Check, team1_Check, team2_Check, seriesName_Check]
                    print("checkArray - \(checkArray)")
                    let commonCount = checkArray.filter { containCheck.contains($0) }.count
                    print("commonCount - \(commonCount)")
                    if(commonCount>2) {
                        seriesId = "\(Int64(Double(item3?.matchInfo?.seriesID?.value ?? "0") ?? 0))"
                        
                        cricbuzzMatchId = "\(Int64(Double(item3?.matchInfo?.matchID?.value ?? "0") ?? 0))"
                        print("cricbuzzMatchId - \(cricbuzzMatchId)")
                        matchId = "\(Int(Double(matchesList[actualIndex].match_id?.value ?? "0") ?? 0))"
//                        vc.seriesId = seriesId
//                        vc.cricbuzzMatchId = cricbuzzMatchId
//                        vc.matchId = "\(Int(Double(matchId) ?? 0))"
                        
                        seriesName = "\(item3?.matchInfo?.seriesName?.value ?? "")"
                        return ("\(seriesId)","\(seriesName)")
                    }
                }
            }
        }
        
        for item in CricbuzzMatchApiCall.upcomingTabListModel_Cricbuzz?.typeMatches ?? [] {
            for item2 in item?.seriesMatches ?? [] {
                for item3 in item2?.seriesAdWrapper?.matches ?? [] {
                    
                    let matchDesc_Check = (item3?.matchInfo?.matchDesc?.value ?? "").lowercased()
                    let team1_Check = (item3?.matchInfo?.team1?.teamName?.value ?? "").lowercased()
                    let team2_Check = (item3?.matchInfo?.team2?.teamName?.value ?? "").lowercased()
                    let seriesName_Check = (item3?.matchInfo?.seriesName?.value ?? "").lowercased()
                    
                    print("matchDesc_Check - \(matchDesc_Check) - \(matchDesc)")
                    print("team1_Check - \(team1_Check) - \(team1)")
                    print("team2_Check - \(team2_Check) - \(team2)")
                    print("seriesName_Check - \(series) - \(seriesName_Check)\n\n\n")
                    
                    let checkArray = [matchDesc_Check, team1_Check, team2_Check, seriesName_Check]
                    let commonCount = checkArray.filter { containCheck.contains($0) }.count
                    
                    print("commonCount - \(commonCount)")
                    if(commonCount>2) {
                        seriesId = "\(Int64(Double(item3?.matchInfo?.seriesID?.value ?? "0") ?? 0))"
                        cricbuzzMatchId = "\(Int64(Double(item3?.matchInfo?.matchID?.value ?? "0") ?? 0))"
                        print("cricbuzzMatchId - \(cricbuzzMatchId)")
                        matchId = matchesList[actualIndex].match_id?.value ?? "0"
                        
//                        vc.seriesId = seriesId
//                        vc.cricbuzzMatchId = cricbuzzMatchId
//                        vc.matchId = "\(Int(Double(matchId) ?? 0))"
                        
                        seriesName = "\(item3?.matchInfo?.seriesName?.value ?? "")"
                        return ("\(seriesId)","\(seriesName)")
                    }
                }
            }
        }
        
        for item in CricbuzzMatchApiCall.recentTabListModel_Cricbuzz?.typeMatches ?? [] {
            for item2 in item?.seriesMatches ?? [] {
                for item3 in item2?.seriesAdWrapper?.matches ?? [] {
                    
                    let matchDesc_Check = (item3?.matchInfo?.matchDesc?.value ?? "").lowercased()
                    let team1_Check = (item3?.matchInfo?.team1?.teamName?.value ?? "").lowercased()
                    let team2_Check = (item3?.matchInfo?.team2?.teamName?.value ?? "").lowercased()
                    let status_Check = (item3?.matchInfo?.status?.value ?? "").lowercased()
                    
                    print("matchDesc_Check - \(matchDesc_Check) - \(matchDesc)")
                    print("team1_Check - \(team1_Check) - \(team1)")
                    print("team2_Check - \(team2_Check) - \(team2)")
                    
                    let checkArray = [matchDesc_Check, team1_Check, team2_Check, status_Check]
                    let commonCount = checkArray.filter { containCheck.contains($0) }.count
                    
                    print("commonCount - \(commonCount)")
                    if(commonCount>2) {
//                        vc.seriesName = "\(item3?.matchInfo?.seriesName?.value ?? "")"
                        seriesId = "\(Int64(Double(item3?.matchInfo?.seriesID?.value ?? "0") ?? 0))"
                        cricbuzzMatchId = "\(Int64(Double(item3?.matchInfo?.matchID?.value ?? "0") ?? 0))"
                        print("cricbuzzMatchId - \(cricbuzzMatchId)")
                        matchId = matchesList[actualIndex].match_id?.value ?? "0"
                        
//                        vc.seriesId = seriesId
//                        vc.cricbuzzMatchId = cricbuzzMatchId
//                        vc.matchId = "\(Int(Double(matchId) ?? 0))"
                        
                        seriesName = "\(item3?.matchInfo?.seriesName?.value ?? "")"
                        return ("\(seriesId)","\(seriesName)")
                    }
                }
            }
        }
        
        return ("","")
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let actualIndex = indexPath.item % matchesList.count
        print("Selected Index - \(actualIndex)")
        
        let matchDetailStrory = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = matchDetailStrory.instantiateViewController(withIdentifier: "MatchDetailScreen_VC") as! MatchDetailScreen_VC
        
        
        
        vc.matchType = .Live
        vc.teamA_Name = "\(matchesList[actualIndex].team_a_short?.value ?? "")"
        vc.teamB_Name = "\(matchesList[actualIndex].team_b_short?.value ?? "")"
        
        var matchId = ""
        var cricbuzzMatchId = ""
        var seriesId = ""
        
        let matchDesc = (matchesList[actualIndex].matchs?.value ?? "").lowercased()
        let team1 = (matchesList[actualIndex].team_a?.value ?? "").lowercased()
        let team2 = (matchesList[actualIndex].team_b?.value ?? "").lowercased()
        let series = (matchesList[actualIndex].series?.value ?? "").lowercased()
        var containCheck = [matchDesc,team1,team2,series]
        
        print(CricbuzzMatchApiCall.liveTabListModel_Cricbuzz?.typeMatches ?? [])
        for item in CricbuzzMatchApiCall.liveTabListModel_Cricbuzz?.typeMatches ?? [] {
            for item2 in item?.seriesMatches ?? [] {
                for item3 in item2?.seriesAdWrapper?.matches ?? [] {
                    let matchDesc_Check = (item3?.matchInfo?.matchDesc?.value ?? "").lowercased()
                    let team1_Check = (item3?.matchInfo?.team1?.teamName?.value ?? "").lowercased()
                    let team2_Check = (item3?.matchInfo?.team2?.teamName?.value ?? "").lowercased()
                    let seriesName_Check = (item3?.matchInfo?.seriesName?.value ?? "").lowercased()
                    
                    print("matchDesc_Check - \(matchDesc_Check) - \(matchDesc)")
                    print("team1_Check - \(team1_Check) - \(team1)")
                    print("team2_Check - \(team2_Check) - \(team2)")
                    print("seriesName_Check - \(series) - \(seriesName_Check)\n\n\n")
                    
                    let checkArray = [matchDesc_Check, team1_Check, team2_Check, seriesName_Check]
                    print("checkArray - \(checkArray)")
                    let commonCount = checkArray.filter { containCheck.contains($0) }.count
                    print("commonCount - \(commonCount)")
                    if(commonCount>2) {
                        seriesId = "\(Int64(Double(item3?.matchInfo?.seriesID?.value ?? "0") ?? 0))"
                        cricbuzzMatchId = "\(Int64(Double(item3?.matchInfo?.matchID?.value ?? "0") ?? 0))"
                        print("cricbuzzMatchId - \(cricbuzzMatchId)")
                        matchId = "\(Int(Double(matchesList[actualIndex].match_id?.value ?? "0") ?? 0))"
                        vc.seriesId = seriesId
                        vc.cricbuzzMatchId = cricbuzzMatchId
                        vc.matchId = "\(Int(Double(matchId) ?? 0))"
                        self.parentViewController?.navigationController?.pushViewController(vc, animated: true)
                        return
                    }
                }
            }
        }
        
        for item in CricbuzzMatchApiCall.upcomingTabListModel_Cricbuzz?.typeMatches ?? [] {
            for item2 in item?.seriesMatches ?? [] {
                for item3 in item2?.seriesAdWrapper?.matches ?? [] {
                    
                    let matchDesc_Check = (item3?.matchInfo?.matchDesc?.value ?? "").lowercased()
                    let team1_Check = (item3?.matchInfo?.team1?.teamName?.value ?? "").lowercased()
                    let team2_Check = (item3?.matchInfo?.team2?.teamName?.value ?? "").lowercased()
                    let seriesName_Check = (item3?.matchInfo?.seriesName?.value ?? "").lowercased()
                    
                    print("matchDesc_Check - \(matchDesc_Check) - \(matchDesc)")
                    print("team1_Check - \(team1_Check) - \(team1)")
                    print("team2_Check - \(team2_Check) - \(team2)")
                    print("seriesName_Check - \(series) - \(seriesName_Check)\n\n\n")
                    
                    let checkArray = [matchDesc_Check, team1_Check, team2_Check, seriesName_Check]
                    let commonCount = checkArray.filter { containCheck.contains($0) }.count
                    
                    print("commonCount - \(commonCount)")
                    if(commonCount>2) {
                        seriesId = "\(Int64(Double(item3?.matchInfo?.seriesID?.value ?? "0") ?? 0))"
                        cricbuzzMatchId = "\(Int64(Double(item3?.matchInfo?.matchID?.value ?? "0") ?? 0))"
                        print("cricbuzzMatchId - \(cricbuzzMatchId)")
                        matchId = matchesList[actualIndex].match_id?.value ?? "0"
                        
                        vc.seriesId = seriesId
                        vc.cricbuzzMatchId = cricbuzzMatchId
                        vc.matchId = "\(Int(Double(matchId) ?? 0))"
                        self.parentViewController?.navigationController?.pushViewController(vc, animated: true)
                        return
                    }
                }
            }
        }
        
        for item in CricbuzzMatchApiCall.recentTabListModel_Cricbuzz?.typeMatches ?? [] {
            for item2 in item?.seriesMatches ?? [] {
                for item3 in item2?.seriesAdWrapper?.matches ?? [] {
                    
                    let matchDesc_Check = (item3?.matchInfo?.matchDesc?.value ?? "").lowercased()
                    let team1_Check = (item3?.matchInfo?.team1?.teamName?.value ?? "").lowercased()
                    let team2_Check = (item3?.matchInfo?.team2?.teamName?.value ?? "").lowercased()
                    let status_Check = (item3?.matchInfo?.status?.value ?? "").lowercased()
                    
                    print("matchDesc_Check - \(matchDesc_Check) - \(matchDesc)")
                    print("team1_Check - \(team1_Check) - \(team1)")
                    print("team2_Check - \(team2_Check) - \(team2)")
                    
                    let checkArray = [matchDesc_Check, team1_Check, team2_Check, status_Check]
                    let commonCount = checkArray.filter { containCheck.contains($0) }.count
                    
                    print("commonCount - \(commonCount)")
                    if(commonCount>2) {
                        vc.seriesName = "\(item3?.matchInfo?.seriesName?.value ?? "")"
                        seriesId = "\(Int64(Double(item3?.matchInfo?.seriesID?.value ?? "0") ?? 0))"
                        cricbuzzMatchId = "\(Int64(Double(item3?.matchInfo?.matchID?.value ?? "0") ?? 0))"
                        print("cricbuzzMatchId - \(cricbuzzMatchId)")
                        matchId = matchesList[actualIndex].match_id?.value ?? "0"
                        
                        vc.seriesId = seriesId
                        vc.cricbuzzMatchId = cricbuzzMatchId
                        vc.matchId = "\(Int(Double(matchId) ?? 0))"
                        self.parentViewController?.navigationController?.pushViewController(vc, animated: true)
                        return
                    }
                }
            }
        }
        
        
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let itemWidth = collection_MatchesList.frame.width - 50
        let itemHeight = CGFloat(185)
        return CGSize(width: itemWidth, height: itemHeight)
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        let centerPoint = CGPoint(x: collection_MatchesList.contentOffset.x + collection_MatchesList.frame.width / 2, y: collection_MatchesList.frame.height / 2)
        if let indexPath = collection_MatchesList.indexPathForItem(at: centerPoint) {
            pageController.currentPage = indexPath.item % matchesList.count
            print("Current Index = \(indexPath.item)")
            updateCellCenter(currentIndex: indexPath.item)
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let centerPoint = CGPoint(x: collection_MatchesList.contentOffset.x + collection_MatchesList.frame.width / 2, y: collection_MatchesList.frame.height / 2)
        if let indexPath = collection_MatchesList.indexPathForItem(at: centerPoint) {
            pageController.currentPage = indexPath.item % matchesList.count
            print("Current Index... = \(indexPath.item)")
            //updateCellCenter(currentIndex: indexPath.item)
        }
    }
    
    func updateCellCenter(currentIndex: Int) {
        searchWorkItem?.cancel()
        let workItem = DispatchWorkItem { [weak self] in
            print("Scrolling Performed to Index: \(currentIndex)")
            self?.collection_MatchesList.scrollToItem(at: IndexPath(item: currentIndex, section: 0), at: .centeredHorizontally, animated: true)
        }
        searchWorkItem = workItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.02, execute: workItem)
    }
    
}

