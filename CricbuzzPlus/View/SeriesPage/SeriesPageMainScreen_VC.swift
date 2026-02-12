//
//  SeriesPageMainScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 11/08/24.
//

import UIKit

class SeriesPageMainScreen_VC: UIViewController {
    
    @IBOutlet weak var viewTopSection: UIView!
    @IBOutlet weak var collectionTabList: UICollectionView!
    @IBOutlet weak var lblTitel: UILabel!
    let tabTitleList: [String] = ["MATCHES","TABLE","SQUADS","STATS","VENUES","NEWS"]
    var selectedTab = 0
    var matchId = ""
    var seriesName = ""
    
    @IBOutlet weak var scrollview: UIScrollView!
    private  var slides:[UIViewController] = []
    let screenWidth  = UIScreen.main.bounds.size.width
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print(matchId)
        lblTitel.setRobotoFont(style: ._700, size: 17)
        lblTitel.text = seriesName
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

extension SeriesPageMainScreen_VC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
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


extension SeriesPageMainScreen_VC: UIScrollViewDelegate {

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
        let slide1 = self.storyboard?.instantiateViewController(withIdentifier: "SeriesPage_Mathes_VC") as! SeriesPage_Mathes_VC
        slide1.matchId = matchId
        
        let slide2 = self.storyboard?.instantiateViewController(withIdentifier: "SeriesPage_Table_VC") as! SeriesPage_Table_VC
        slide2.matchId = matchId
        
        let slide3 = self.storyboard?.instantiateViewController(withIdentifier: "SeriesPage_Squads_VC") as! SeriesPage_Squads_VC
        slide3.matchId = matchId
        
        let slide4 = self.storyboard?.instantiateViewController(withIdentifier: "SeriesPage_Stats_VC") as! SeriesPage_Stats_VC
        slide4.matchId = matchId
        
        let slide5 = self.storyboard?.instantiateViewController(withIdentifier: "SeriesPage_Venues_VC") as! SeriesPage_Venues_VC
        slide5.matchId = matchId
        
        let slide6 = self.storyboard?.instantiateViewController(withIdentifier: "SeriesPage_News_VC") as! SeriesPage_News_VC
        slide6.matchId = matchId
        
        return [slide1,slide2,slide3,slide4,slide5,slide6]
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
            //print("CurrentPage - SeriesPage_Mathes_VC")
        case screenWidth*1:
            selectedTab = 1
            collectionTabList.reloadData()
            //print("CurrentPage - SeriesPage_Table_VC")
        case screenWidth*2:
            selectedTab = 2
            collectionTabList.reloadData()
            //print("CurrentPage - SeriesPage_Squads_VC")
        case screenWidth*3:
            selectedTab = 3
            collectionTabList.reloadData()
            //print("CurrentPage - SeriesPage_Stats_VC")
        case screenWidth*4:
            selectedTab = 4
            collectionTabList.reloadData()
            //print("CurrentPage - SeriesPage_Venues_VC")
        case screenWidth*5:
            selectedTab = 5
            collectionTabList.reloadData()
            //print("CurrentPage - SeriesPage_News_VC")
        default:
            print("CurrentPage - Default")
        }
    }
    
}



