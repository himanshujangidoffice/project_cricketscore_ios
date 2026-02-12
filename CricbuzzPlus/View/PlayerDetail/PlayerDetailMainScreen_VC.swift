//
//  PlayerDetailMainScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 08/08/24.
//

import UIKit

class PlayerDetailMainScreen_VC: UIViewController {

    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var viewTopSection: UIView!
    @IBOutlet weak var collectionTabList: UICollectionView!
    let tabTitleList: [String] = ["INFO","BATTING","BOWLING","CAREER","NEWS"]
    var selectedTab = 0
    var playerId = ""
    var matchID = ""
    var playerTitle = ""
    
    @IBOutlet weak var scrollview: UIScrollView!
    private  var slides:[UIViewController] = []
    let screenWidth  = UIScreen.main.bounds.size.width
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lbl_Title.text = playerTitle
        lbl_Title.setRobotoFont(style: ._500, size: 20)
        
        print(playerId)
        updateScreen()
        setupScrollView()
    }
    
    func updateScreen() {
        collectionTabList.delegate = self
        collectionTabList.dataSource = self
        collectionTabList.register(UINib(nibName: "MatchDetailTabCell_CVC", bundle: nil), forCellWithReuseIdentifier: "MatchDetailTabCell_CVC")
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
}

extension PlayerDetailMainScreen_VC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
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


extension PlayerDetailMainScreen_VC: UIScrollViewDelegate {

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
        let slide1 = self.storyboard?.instantiateViewController(withIdentifier: "PlayerDetail_InfoScreen_VC") as! PlayerDetail_InfoScreen_VC
        slide1.playerId = playerId
        
        let slide2 = self.storyboard?.instantiateViewController(withIdentifier: "PlayerDetail_BattingScreen_VC") as! PlayerDetail_BattingScreen_VC
        slide2.playerId = playerId
        
        let slide3 = self.storyboard?.instantiateViewController(withIdentifier: "PlayerDetail_BowlingScreen_VC") as! PlayerDetail_BowlingScreen_VC
        slide3.playerId = playerId
        
        let slide4 = self.storyboard?.instantiateViewController(withIdentifier: "PlayerDetail_CareerScreen_VC") as! PlayerDetail_CareerScreen_VC
        slide4.playerId = playerId
        
        let slide5 = self.storyboard?.instantiateViewController(withIdentifier: "PlayerDetail_NewsScreen_VC") as! PlayerDetail_NewsScreen_VC
        slide5.matchId = matchID
        
        return [slide1,slide2,slide3,slide4,slide5]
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
        switch self.scrollview.contentOffset.x {
        case 0.0:
            selectedTab = 0
            collectionTabList.reloadData()
            //print("CurrentPage - MatchDetail_INFO_Screen_VC")
        case screenWidth*1:
            selectedTab = 1
            collectionTabList.reloadData()
            //print("CurrentPage - MatchDetail_LiveScreen_VC")
        case screenWidth*2:
            selectedTab = 2
            collectionTabList.reloadData()
            //print("CurrentPage - MatchDetail_LIVELINE_Screen_VC")
        case screenWidth*3:
            selectedTab = 3
            collectionTabList.reloadData()
            //print("CurrentPage - MatchDetail_CHAT_Screen_VC")
        case screenWidth*4:
            selectedTab = 4
            collectionTabList.reloadData()
            //print("CurrentPage - MatchDetail_SCORECARD_Screen_VC")
        case screenWidth*5:
            selectedTab = 5
            collectionTabList.reloadData()
            //print("CurrentPage - MatchDetail_SQUAD_Screen_VC")
        case screenWidth*6:
            selectedTab = 6
            collectionTabList.reloadData()
            //print("CurrentPage - MatchDetail_OVER_Screen_VC")
        case screenWidth*7:
            selectedTab = 7
            collectionTabList.reloadData()
            //print("CurrentPage - MatchDetail_HILIGHTES_Screen_VC")
        case screenWidth*8:
            selectedTab = 8
            collectionTabList.reloadData()
            //print("CurrentPage - MatchDetail_ODDS_Screen_VC")
        case screenWidth*9:
            selectedTab = 9
            collectionTabList.reloadData()
            //print("CurrentPage - MatchDetail_GRAPH_Screen_VC")
        default:
            print("CurrentPage - Default")
        }
    }
    
}



