//
//  ArchivesDetail_MainScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 03/09/24.
//

import UIKit

class ArchivesDetail_MainScreen_VC: UIViewController {

    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var viewTopSection: UIView!
    @IBOutlet weak var collectionTabList: UICollectionView!
    let tabTitleList: [String] = ["INTERNATIONAL","T20LEAGUES","DOMESTIC","WOMEN"]
    var selectedTab = 0
    var matchId = ""
    
    @IBOutlet weak var scrollview: UIScrollView!
    private  var slides:[UIViewController] = []
    let screenWidth  = UIScreen.main.bounds.size.width
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print(matchId)
        lblTitle.setRobotoFont(style: ._500, size: 20)
        updateScreen()
        setupScrollView()
    }
    
    func updateScreen() {
//        viewTopSection.layer.shadowOffset = .zero
//        viewTopSection.layer.shadowOpacity = 0.5
//        viewTopSection.layer.shadowColor = UIColor.black.cgColor
//        viewTopSection.layer.shadowRadius = 2
        
        collectionTabList.delegate = self
        collectionTabList.dataSource = self
        collectionTabList.register(UINib(nibName: "MatchDetailTabCell_CVC", bundle: nil), forCellWithReuseIdentifier: "MatchDetailTabCell_CVC")
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
}

extension ArchivesDetail_MainScreen_VC: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return tabTitleList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "MatchDetailTabCell_CVC", for: indexPath) as! MatchDetailTabCell_CVC
        
        cell.lbl_MatchTabTitle.setRobotoFont(style: ._400, size: 13.5)
        cell.lbl_MatchTabTitle.text = tabTitleList[indexPath.row]
        cell.lbl_MatchTabTitle.textColor = UIColor(named: "white_FFFFFF")
        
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


extension ArchivesDetail_MainScreen_VC: UIScrollViewDelegate {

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
        let slide1 = self.storyboard?.instantiateViewController(withIdentifier: "ArchivesDetail_InternationalScreen_VC") as! ArchivesDetail_InternationalScreen_VC
        
        let slide2 = self.storyboard?.instantiateViewController(withIdentifier: "ArchivesDetail_T20LeaguesScreen_VC") as! ArchivesDetail_T20LeaguesScreen_VC
        
        let slide3 = self.storyboard?.instantiateViewController(withIdentifier: "ArchivesDetail_DomesticScreen_VC") as! ArchivesDetail_DomesticScreen_VC
        
        let slide4 = self.storyboard?.instantiateViewController(withIdentifier: "ArchivesDetail_WomenScreen_VC") as! ArchivesDetail_WomenScreen_VC
        
        return [slide1,slide2,slide3,slide4]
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
            //print("CurrentPage - BrowseSeries_InternationalScreen_VC")
        case screenWidth*1:
            selectedTab = 1
            collectionTabList.reloadData()
            //print("CurrentPage - BrowseSeries_T20LeaguesScreen_VC")
        case screenWidth*2:
            selectedTab = 2
            collectionTabList.reloadData()
            //print("CurrentPage - BrowseSeries_DomesticScreen_VC")
        case screenWidth*3:
            selectedTab = 3
            collectionTabList.reloadData()
            //print("CurrentPage - BrowseSeries_WomenScreen_VC")
        default:
            print("CurrentPage - Default")
        }
    }
    
}







