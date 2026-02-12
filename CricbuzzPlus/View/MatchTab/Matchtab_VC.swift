//
//  Matchtab_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 15/07/24.
//

import UIKit



class Matchtab_VC: UIViewController {
    
    enum Match_TabSelector {
        case Live
        case Upcoming
        case Recent
    }

    @IBOutlet weak var viewLogin: UIView!
    @IBOutlet weak var viewProfile: UIView!
    
    @IBOutlet weak var lblSelectionLive: UILabel!
    @IBOutlet weak var selectionLive: UILabel!
    
    @IBOutlet weak var lblSelectionUpcoming: UILabel!
    @IBOutlet weak var selectionUpcoming: UILabel!
    
    @IBOutlet weak var lblSelectionRecent: UILabel!
    @IBOutlet weak var selectionRecent: UILabel!
    
    @IBOutlet weak var scrollview: UIScrollView!
    private  var slides:[UIViewController] = []
    let screenWidth  = UIScreen.main.bounds.size.width
    
    var matchTabSelector: Match_TabSelector = .Live
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        updateTabSelector()
        updateFontStyle()
    }
    
    func updateFontStyle() {
        lblSelectionLive.setRobotoFont(style: ._400, size: 13)
        lblSelectionRecent.setRobotoFont(style: ._400, size: 13)
        lblSelectionUpcoming.setRobotoFont(style: ._400, size: 13)
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        switch self.scrollview.contentOffset.x {
        case 0.0:
            selectionLive.backgroundColor = UIColor(named: "white_FFFFFF")
            lblSelectionLive.textColor = UIColor(named: "white_FFFFFF")
            
            selectionUpcoming.backgroundColor = UIColor.clear
            lblSelectionUpcoming.textColor = UIColor(named: "96F2E3")
            
            selectionRecent.backgroundColor = UIColor.clear
            lblSelectionRecent.textColor = UIColor(named: "96F2E3")
            
            //print("CurrentPage - MatchTabLiveScreen_VC")
            NotificationCenter.default.post(name: Notification.Name("MatchTabLiveScreen_VC"), object: nil)
        case screenWidth:
            selectionLive.backgroundColor = UIColor.clear
            lblSelectionLive.textColor = UIColor(named: "96F2E3")
            
            selectionUpcoming.backgroundColor = UIColor(named: "white_FFFFFF")
            lblSelectionUpcoming.textColor = UIColor(named: "white_FFFFFF")
            
            selectionRecent.backgroundColor = UIColor.clear
            lblSelectionRecent.textColor = UIColor(named: "96F2E3")
            
            
            //print("CurrentPage - MatchTabUpcomingScreen_VC")
            NotificationCenter.default.post(name: Notification.Name("MatchTabUpcomingScreen_VC"), object: nil)
        case screenWidth*2:
            selectionLive.backgroundColor = UIColor.clear
            lblSelectionLive.textColor = UIColor(named: "96F2E3")
            
            selectionUpcoming.backgroundColor = UIColor.clear
            lblSelectionUpcoming.textColor = UIColor(named: "96F2E3")
            
            selectionRecent.backgroundColor = UIColor(named: "white_FFFFFF")
            lblSelectionRecent.textColor = UIColor(named: "white_FFFFFF")
            
            //print("CurrentPage - MatchTabRecentScreen_VC")
            NotificationCenter.default.post(name: Notification.Name("MatchTabRecentScreen_VC"), object: nil)
        default:
            print("Default")
        }
    }
    
    func onloadUpdate() {
        //viewProfile.isHidden = true
        setupScrollView()
        viewLogin.layer.cornerRadius = viewLogin.frame.height/2
        viewLogin.layer.borderWidth = 1.5
        viewLogin.layer.borderColor = UIColor.white.cgColor
    }
    
    func updateTabSelector() {
        switch matchTabSelector {
        case .Live:
            selectionLive.backgroundColor = UIColor(named: "white_FFFFFF")
            lblSelectionLive.textColor = UIColor(named: "white_FFFFFF")
            
            selectionUpcoming.backgroundColor = UIColor.clear
            lblSelectionUpcoming.textColor = UIColor(named: "96F2E3")
            
            selectionRecent.backgroundColor = UIColor.clear
            lblSelectionRecent.textColor = UIColor(named: "96F2E3")
            
            scrollview.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
        case .Upcoming:
            selectionLive.backgroundColor = UIColor.clear
            lblSelectionLive.textColor = UIColor(named: "96F2E3")
            
            selectionUpcoming.backgroundColor = UIColor(named: "white_FFFFFF")
            lblSelectionUpcoming.textColor = UIColor(named: "white_FFFFFF")
            
            selectionRecent.backgroundColor = UIColor.clear
            lblSelectionRecent.textColor = UIColor(named: "96F2E3")
            
            scrollview.setContentOffset(CGPoint(x: screenWidth, y: 0), animated: true)
        case .Recent:
            selectionLive.backgroundColor = UIColor.clear
            lblSelectionLive.textColor = UIColor(named: "96F2E3")
            
            selectionUpcoming.backgroundColor = UIColor.clear
            lblSelectionUpcoming.textColor = UIColor(named: "96F2E3")
            
            selectionRecent.backgroundColor = UIColor(named: "white_FFFFFF")
            lblSelectionRecent.textColor = UIColor(named: "white_FFFFFF")
            
            
            scrollview.setContentOffset(CGPoint(x: screenWidth*2, y: 0), animated: true)
        }
    }
    
    @IBAction func actionProfile(_ sender: UIButton) {
        let isLoggedIn = UserDefaultsManager.shared.isLoggedIn
        print(isLoggedIn)
        if(isLoggedIn == true) {
            let story = UIStoryboard(name: "ProfileStory", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "ProfileScreen_VC") as! ProfileScreen_VC
            self.navigationController?.pushViewController(vc, animated: true)
        }else{
            let story = UIStoryboard(name: "Authentication", bundle: nil)
            let vc = story.instantiateViewController(withIdentifier: "LoginScreen_VC") as! LoginScreen_VC
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    @IBAction func actionLogin(_ sender: UIButton) {
    }
    
    @IBAction func actionLive(_ sender: UIButton) {
        matchTabSelector = .Live
        updateTabSelector()
    }
    
    @IBAction func actionUpcoming(_ sender: UIButton) {
        matchTabSelector = .Upcoming
        updateTabSelector()
    }
    
    @IBAction func actionRecent(_ sender: UIButton) {
        matchTabSelector = .Recent
        updateTabSelector()
    }
    
}

extension Matchtab_VC: UIScrollViewDelegate {
    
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
        let slide1 = self.storyboard?.instantiateViewController(withIdentifier: "MatchTabLiveScreen_VC") as! MatchTabLiveScreen_VC
        
        let slide2 = self.storyboard?.instantiateViewController(withIdentifier: "MatchTabUpcomingScreen_VC") as! MatchTabUpcomingScreen_VC
                 
        let slide3 = self.storyboard?.instantiateViewController(withIdentifier: "MatchTabRecentScreen_VC") as! MatchTabRecentScreen_VC
        
        return [slide1,slide2,slide3]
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
            selectionLive.backgroundColor = UIColor(named: "white_FFFFFF")
            lblSelectionLive.textColor = UIColor(named: "white_FFFFFF")
            
            selectionUpcoming.backgroundColor = UIColor.clear
            lblSelectionUpcoming.textColor = UIColor(named: "96F2E3")
            
            selectionRecent.backgroundColor = UIColor.clear
            lblSelectionRecent.textColor = UIColor(named: "96F2E3")
            
            //print("CurrentPage - MatchTabLiveScreen_VC")
            NotificationCenter.default.post(name: Notification.Name("MatchTabLiveScreen_VC"), object: nil)
        case screenWidth:
            selectionLive.backgroundColor = UIColor.clear
            lblSelectionLive.textColor = UIColor(named: "96F2E3")
            
            selectionUpcoming.backgroundColor = UIColor(named: "white_FFFFFF")
            lblSelectionUpcoming.textColor = UIColor(named: "white_FFFFFF")
            
            selectionRecent.backgroundColor = UIColor.clear
            lblSelectionRecent.textColor = UIColor(named: "96F2E3")
            
            //print("CurrentPage - MatchTabUpcomingScreen_VC")
            NotificationCenter.default.post(name: Notification.Name("MatchTabUpcomingScreen_VC"), object: nil)
        case screenWidth*2:
            selectionLive.backgroundColor = UIColor.clear
            lblSelectionLive.textColor = UIColor(named: "96F2E3")
            
            selectionUpcoming.backgroundColor = UIColor.clear
            lblSelectionUpcoming.textColor = UIColor(named: "96F2E3")
            
            selectionRecent.backgroundColor = UIColor(named: "white_FFFFFF")
            lblSelectionRecent.textColor = UIColor(named: "white_FFFFFF")
            
            //print("CurrentPage - MatchTabRecentScreen_VC")
            NotificationCenter.default.post(name: Notification.Name("MatchTabRecentScreen_VC"), object: nil)
        default:
            print("Default")
        }
    }
    
}


