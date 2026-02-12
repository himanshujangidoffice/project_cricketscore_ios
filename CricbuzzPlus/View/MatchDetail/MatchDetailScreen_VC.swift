//
//  MatchDetailScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 24/07/24.
//

import UIKit

enum MatchDetailType {
    case Live
    case Upcoming
    case Recent
}

class MatchDetailScreen_VC: UIViewController {
    
    @IBOutlet weak var viewTopSection: UIView!
    @IBOutlet weak var collectionTabList: UICollectionView!
    @IBOutlet weak var lblTeamName: UILabel!
    @IBOutlet weak var menuCard: UIView!
    @IBOutlet weak var scrollview: UIScrollView!
    
    var matchId = ""
    var cricbuzzMatchId = ""
    var seriesId = ""
    var titleValue = ""
    var seriesName = ""
    var teamA_Name = ""
    var teamB_Name = ""
    
    var matchType: MatchDetailType = .Live

    let tabTitleList: [String] = ["INFO","LIVE","LIVE LINE","SCORECARD","SQUAD","OVER","HILIGHTES","ODDS","GRAPH"]
    var selectedTab = 0
    private var slides:[UIViewController] = []
    let screenWidth  = UIScreen.main.bounds.size.width
    
    var hideMenuCard = true
    var workItem: DispatchWorkItem?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("matchType: \(matchType)")
        print("matchId: \(matchId)")
        print("cricbuzzMatchId: \(cricbuzzMatchId)")
        print("seriesId: \(seriesId)")
        print("titleValue: \(titleValue)")
        print("seriesName: \(seriesName)")
        print("teamA_Name: \(teamA_Name)")
        print("teamB_Name: \(teamB_Name)")
        
        lblTeamName.text = titleValue
        updateScreen()
        setupScrollView()
    }
    
    func updateTitle(name: String) {
        lblTeamName.text = name
    }
    
    override func viewWillAppear(_ animated: Bool) {
        onScrollViewUpdate()
    }
    
    func updateScreen() {
        menuCard.isHidden = hideMenuCard
        menuCard.layer.shadowOffset = .zero
        menuCard.layer.shadowOpacity = 0.5
        menuCard.layer.shadowColor = UIColor.black.cgColor
        menuCard.layer.shadowRadius = 2

        collectionTabList.delegate = self
        collectionTabList.dataSource = self
        collectionTabList.register(UINib(nibName: "MatchDetailTabCell_CVC", bundle: nil), forCellWithReuseIdentifier: "MatchDetailTabCell_CVC")
    }
    
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func dropDownArrow(_ sender: UIButton) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "MatchDetailDropDownMatches_VC") as! MatchDetailDropDownMatches_VC
        vc.modalPresentationStyle = .overFullScreen
        self.navigationController?.present(vc, animated: true)
    }
    
    @IBAction func actionPin(_ sender: UIButton) {
        let story = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "PinScoreScreenPopUp_VC") as! PinScoreScreenPopUp_VC
        vc.modalPresentationStyle = .overFullScreen
        self.navigationController?.present(vc, animated: false)
    }
    
    @IBAction func actionNotification(_ sender: UIButton) {
        let story = UIStoryboard(name: "MatchDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "NotificationScreen_VC") as! NotificationScreen_VC
        vc.modalPresentationStyle = .overFullScreen
        vc.matchId = "\(matchId)"
        self.navigationController?.present(vc, animated: false)
    }
    
    @IBAction func actionMenu(_ sender: UIButton) {
        hideMenuCard = !hideMenuCard
        if(hideMenuCard == false) {
            menuCard.slideInFromTop()
        }else{
            menuCard.slideOutToTop()
        }
    }
    
    @IBAction func actionSahre(_ sender: UIButton) {
        if let url = URL(string: "https://www.example.com") {
            shareURL(url: url)
        }
    }
    
    @IBAction func actionTable(_ sender: UIButton) {
        let story = UIStoryboard(name: "SeriesPage", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "SeriesPageMainScreen_VC") as! SeriesPageMainScreen_VC
        vc.matchId = "\(seriesId)"
        vc.seriesName = seriesName
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionSeriesPage(_ sender: UIButton) {
        let story = UIStoryboard(name: "SeriesPage", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "SeriesPageMainScreen_VC") as! SeriesPageMainScreen_VC
        vc.matchId = "\(seriesId)"
        vc.seriesName = seriesName
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction func actionShareFeedback(_ sender: UIButton) {
    }
    
}

extension MatchDetailScreen_VC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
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
            scrollview.setContentOffset(CGPoint(x: Int(screenWidth)*(indexPath.row), y: 0), animated: true)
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


extension MatchDetailScreen_VC: UIScrollViewDelegate {
    
    func setupScrollView() {
        scrollview.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
        
        slides = createSlides()
        setupSlideScrollView(slides: slides)
        scrollview.delegate = self
        scrollview.isScrollEnabled = true
        scrollview.isPagingEnabled = true
        scrollview.bounces = false
        scrollview.showsHorizontalScrollIndicator = false
        scrollview.showsVerticalScrollIndicator = false
    }
    
    func createSlides() -> [UIViewController] {
        let slide1 = self.storyboard?.instantiateViewController(withIdentifier: "MatchDetail_INFO_Screen_VC") as! MatchDetail_INFO_Screen_VC
        slide1.matchType = matchType
        slide1.matchId = matchId
        slide1.cricbuzzMatchId = cricbuzzMatchId
        slide1.parentVC = self
        
        
        let slide2 = self.storyboard?.instantiateViewController(withIdentifier: "MatchDetail_LiveScreen_VC") as! MatchDetail_LiveScreen_VC
        slide2.matchType = matchType
        slide2.matchId = matchId
        slide2.cricbuzzMatchId = cricbuzzMatchId
        slide2.parentVC = self
        
        
        let slide3 = self.storyboard?.instantiateViewController(withIdentifier: "MatchDetail_LIVELINE_Screen_VC") as! MatchDetail_LIVELINE_Screen_VC
        slide3.matchType = matchType
        slide3.matchId = matchId
        slide3.cricbuzzMatchId = cricbuzzMatchId
        slide3.parentVC = self
        
        
        let slide4 = self.storyboard?.instantiateViewController(withIdentifier: "MatchDetail_SCORECARD_Screen_VC") as! MatchDetail_SCORECARD_Screen_VC
        slide4.matchType = matchType
        slide4.matchId = matchId
        slide4.cricbuzzMatchId = cricbuzzMatchId
        slide4.parentVC = self
        
        
        let slide5 = self.storyboard?.instantiateViewController(withIdentifier: "MatchDetail_SQUAD_Screen_VC") as! MatchDetail_SQUAD_Screen_VC
        slide5.matchType = matchType
        slide5.matchId = matchId
        slide5.cricbuzzMatchId = cricbuzzMatchId
        slide5.parentVC = self
        
        
        let slide6 = self.storyboard?.instantiateViewController(withIdentifier: "MatchDetail_OVER_Screen_VC") as! MatchDetail_OVER_Screen_VC
        slide6.matchType = matchType
        slide6.matchId = matchId
        slide6.cricbuzzMatchId = cricbuzzMatchId
        slide6.parentVC = self
        
        
        let slide7 = self.storyboard?.instantiateViewController(withIdentifier: "MatchDetail_HILIGHTES_Screen_VC") as! MatchDetail_HILIGHTES_Screen_VC
        slide7.matchType = matchType
        slide7.matchId = matchId
        slide7.cricbuzzMatchId = cricbuzzMatchId
        slide7.parentVC = self
        
        
        let slide8 = self.storyboard?.instantiateViewController(withIdentifier: "MatchDetail_ODDS_Screen_VC") as! MatchDetail_ODDS_Screen_VC
        slide8.matchType = matchType
        slide8.matchId = matchId
        slide8.cricbuzzMatchId = cricbuzzMatchId
        slide8.parentVC = self
        
        
        let slide9 = self.storyboard?.instantiateViewController(withIdentifier: "MatchDetail_GRAPH_Screen_VC") as! MatchDetail_GRAPH_Screen_VC
        slide9.matchType = matchType
        slide9.matchId = matchId
        slide9.cricbuzzMatchId = cricbuzzMatchId
        slide9.parentVC = self
        
        
        return [slide1,slide2,slide3,slide4,slide5,slide6,slide7,slide8,slide9]
        //return [slide5]
    }
    
    func setupSlideScrollView(slides : [UIViewController]) {
        scrollview.contentSize = CGSize(width: view.frame.width * CGFloat(slides.count), height: 1)
        for i in 0 ..< slides.count {
            addChild(slides[i])
            slides[i].view.frame = CGRect(x: view.frame.width * CGFloat(i), y: 0, width: scrollview.frame.width, height: scrollview.frame.height)
            scrollview.addSubview(slides[i].view)
            slides[i].didMove(toParent: self)
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if(scrollView != collectionTabList) {
            workItem?.cancel()
            workItem = DispatchWorkItem { [weak self] in
                self?.onScrollViewUpdate()
            }
            if let workItem = workItem {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.01, execute: workItem)
            }
        }
    }
    
    func scrollToTab(index: Int) {
        let indexPath = IndexPath(item: index, section: 0)
        collectionTabList.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
    }
    
    func onScrollViewUpdate() {
        NotificationCenter.default.post(name: Notification.Name("MatchDetailScreen_RemoveTabData"), object: nil)
        
        switch self.scrollview.contentOffset.x {
        case 0.0:
            selectedTab = 0
            collectionTabList.reloadData()
            NotificationCenter.default.post(name: Notification.Name("MatchDetail_INFO_Screen_VC"), object: nil)
            
        case screenWidth*1:
            selectedTab = 1
            collectionTabList.reloadData()
            NotificationCenter.default.post(name: Notification.Name("MatchDetail_LiveScreen_VC"), object: nil)
            
        case screenWidth*2:
            selectedTab = 2
            collectionTabList.reloadData()
            NotificationCenter.default.post(name: Notification.Name("MatchDetail_LIVELINE_Screen_VC"), object: nil)
            
        case screenWidth*3:
            selectedTab = 3
            collectionTabList.reloadData()
            NotificationCenter.default.post(name: Notification.Name("MatchDetail_SCORECARD_Screen_VC"), object: nil)
            
        case screenWidth*4:
            selectedTab = 4
            collectionTabList.reloadData()
            NotificationCenter.default.post(name: Notification.Name("MatchDetail_SQUAD_Screen_VC"), object: nil)
            
        case screenWidth*5:
            selectedTab = 5
            collectionTabList.reloadData()
            NotificationCenter.default.post(name: Notification.Name("MatchDetail_OVER_Screen_VC"), object: nil)
            
        case screenWidth*6:
            selectedTab = 6
            collectionTabList.reloadData()
            NotificationCenter.default.post(name: Notification.Name("MatchDetail_HILIGHTES_Screen_VC"), object: nil)
            
        case screenWidth*7:
            selectedTab = 7
            collectionTabList.reloadData()
            NotificationCenter.default.post(name: Notification.Name("MatchDetail_ODDS_Screen_VC"), object: nil)
            
        case screenWidth*8:
            selectedTab = 8
            collectionTabList.reloadData()
            NotificationCenter.default.post(name: Notification.Name("MatchDetail_GRAPH_Screen_VC"), object: nil)
            
        default:
            print("CurrentPage - Default")
        }
        
        scrollToTab(index: selectedTab)
    }
}


//MARK: Extra Detail
extension MatchDetailScreen_VC {
    func shareURL(url: URL) {
        let activityViewController = UIActivityViewController(
            activityItems: [url],
            applicationActivities: nil
        )
        if let popoverController = activityViewController.popoverPresentationController {
            popoverController.sourceView = self.view // or your source view
            popoverController.sourceRect = CGRect(x: self.view.bounds.midX, y: self.view.bounds.midY, width: 0, height: 0)
            popoverController.permittedArrowDirections = []
        }
        present(activityViewController, animated: true, completion: nil)
    }

}


