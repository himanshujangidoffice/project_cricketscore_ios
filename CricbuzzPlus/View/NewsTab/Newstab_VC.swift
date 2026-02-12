//
//  Newstab_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 15/07/24.
//

import UIKit

class Newstab_VC: UIViewController {
    
    enum News_TabSelector {
        case AllStories
        case Caterories
        case Topics
    }

    @IBOutlet weak var viewLogin: UIView!
    @IBOutlet weak var viewProfile: UIView!
    
    @IBOutlet weak var lbl_AllStories: UILabel!
    @IBOutlet weak var selectionAllStories: UILabel!
    
    @IBOutlet weak var lbl_Caterories: UILabel!
    @IBOutlet weak var selectionCaterories: UILabel!
    
    @IBOutlet weak var lbl_Topics: UILabel!
    @IBOutlet weak var selectionTopics: UILabel!
    
    var news_TabSelector: News_TabSelector = .AllStories
    
    @IBOutlet weak var scrollview: UIScrollView!
    private  var slides:[UIViewController] = []
    let screenWidth  = UIScreen.main.bounds.size.width
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        updateTabSelector()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        switch self.scrollview.contentOffset.x {
        case 0.0:
            selectionAllStories.backgroundColor = UIColor(named: "white_FFFFFF")
            lbl_AllStories.textColor = UIColor(named: "white_FFFFFF")
            
            selectionCaterories.backgroundColor = UIColor.clear
            lbl_Caterories.textColor = UIColor(named: "96F2E3")
            
            selectionTopics.backgroundColor = UIColor.clear
            lbl_Topics.textColor = UIColor(named: "96F2E3")
                        
            NotificationCenter.default.post(name: Notification.Name("NewsTabAllStoriesScreen_VC"), object: nil)
        case screenWidth:
            selectionAllStories.backgroundColor = UIColor.clear
            lbl_AllStories.textColor = UIColor(named: "96F2E3")
            
            selectionCaterories.backgroundColor = UIColor(named: "white_FFFFFF")
            lbl_Caterories.textColor = UIColor(named: "white_FFFFFF")
            
            selectionTopics.backgroundColor = UIColor.clear
            lbl_Topics.textColor = UIColor(named: "96F2E3")
            
            NotificationCenter.default.post(name: Notification.Name("NewsTabCategoriesScreen_VC"), object: nil)
        case screenWidth*2:
            selectionAllStories.backgroundColor = UIColor.clear
            lbl_AllStories.textColor = UIColor(named: "96F2E3")
            
            selectionCaterories.backgroundColor = UIColor.clear
            lbl_Caterories.textColor = UIColor(named: "96F2E3")
            
            selectionTopics.backgroundColor = UIColor(named: "white_FFFFFF")
            lbl_Topics.textColor = UIColor(named: "white_FFFFFF")
            
            NotificationCenter.default.post(name: Notification.Name("NewsTabTopicsScreen_VC"), object: nil)
        default:
            print("Default--")
        }
    }
    
    func onloadUpdate() {
        setupScrollView()
        //viewProfile.isHidden = true
        viewLogin.layer.cornerRadius = viewLogin.frame.height/2
        viewLogin.layer.borderWidth = 1.5
        viewLogin.layer.borderColor = UIColor.white.cgColor
        
        lbl_AllStories.setRobotoFont(style: ._400, size: 13.5)
        lbl_Caterories.setRobotoFont(style: ._400, size: 13.5)
        lbl_Topics.setRobotoFont(style: ._400, size: 13.5)
    }
    
    func updateTabSelector() {
        switch news_TabSelector {
        case .AllStories:
            selectionAllStories.backgroundColor = UIColor(named: "white_FFFFFF")
            lbl_AllStories.textColor = UIColor(named: "white_FFFFFF")
            
            selectionCaterories.backgroundColor = UIColor.clear
            lbl_Caterories.textColor = UIColor(named: "96F2E3")
            
            selectionTopics.backgroundColor = UIColor.clear
            lbl_Topics.textColor = UIColor(named: "96F2E3")
            
            scrollview.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
        case .Caterories:
            selectionAllStories.backgroundColor = UIColor.clear
            lbl_AllStories.textColor = UIColor(named: "96F2E3")
            
            selectionCaterories.backgroundColor = UIColor(named: "white_FFFFFF")
            lbl_Caterories.textColor = UIColor(named: "white_FFFFFF")
            
            selectionTopics.backgroundColor = UIColor.clear
            lbl_Topics.textColor = UIColor(named: "96F2E3")
            
            scrollview.setContentOffset(CGPoint(x: screenWidth, y: 0), animated: true)
        case .Topics:
            selectionAllStories.backgroundColor = UIColor.clear
            lbl_AllStories.textColor = UIColor(named: "96F2E3")
            
            selectionCaterories.backgroundColor = UIColor.clear
            lbl_Caterories.textColor = UIColor(named: "96F2E3")
            
            selectionTopics.backgroundColor = UIColor(named: "white_FFFFFF")
            lbl_Topics.textColor = UIColor(named: "white_FFFFFF")
            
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
    
    @IBAction func actionAllStories(_ sender: UIButton) {
        news_TabSelector = .AllStories
        updateTabSelector()
    }
    
    @IBAction func actionCaterories(_ sender: UIButton) {
        news_TabSelector = .Caterories
        updateTabSelector()
    }
    
    @IBAction func actionTopics(_ sender: UIButton) {
        news_TabSelector = .Topics
        updateTabSelector()
    }
    
}

extension Newstab_VC: UIScrollViewDelegate {
    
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
        let slide1 = self.storyboard?.instantiateViewController(withIdentifier: "NewsTabAllStoriesScreen_VC") as! NewsTabAllStoriesScreen_VC
        
        let slide2 = self.storyboard?.instantiateViewController(withIdentifier: "NewsTabCategoriesScreen_VC") as! NewsTabCategoriesScreen_VC
                 
        let slide3 = self.storyboard?.instantiateViewController(withIdentifier: "NewsTabTopicsScreen_VC") as! NewsTabTopicsScreen_VC
        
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
            selectionAllStories.backgroundColor = UIColor(named: "white_FFFFFF")
            lbl_AllStories.textColor = UIColor(named: "white_FFFFFF")
            
            selectionCaterories.backgroundColor = UIColor.clear
            lbl_Caterories.textColor = UIColor(named: "96F2E3")
            
            selectionTopics.backgroundColor = UIColor.clear
            lbl_Topics.textColor = UIColor(named: "96F2E3")
            
            NotificationCenter.default.post(name: Notification.Name("NewsTabAllStoriesScreen_VC"), object: nil)
            //print("CurrentPage - MatchTabLiveScreen_VC")
        case screenWidth:
            selectionAllStories.backgroundColor = UIColor.clear
            lbl_AllStories.textColor = UIColor(named: "96F2E3")
            
            selectionCaterories.backgroundColor = UIColor(named: "white_FFFFFF")
            lbl_Caterories.textColor = UIColor(named: "white_FFFFFF")
            
            selectionTopics.backgroundColor = UIColor.clear
            lbl_Topics.textColor = UIColor(named: "96F2E3")
            
            NotificationCenter.default.post(name: Notification.Name("NewsTabCategoriesScreen_VC"), object: nil)
            //print("CurrentPage - MatchTabUpcomingScreen_VC")
        case screenWidth*2:
            selectionAllStories.backgroundColor = UIColor.clear
            lbl_AllStories.textColor = UIColor(named: "96F2E3")
            
            selectionCaterories.backgroundColor = UIColor.clear
            lbl_Caterories.textColor = UIColor(named: "96F2E3")
            
            selectionTopics.backgroundColor = UIColor(named: "white_FFFFFF")
            lbl_Topics.textColor = UIColor(named: "white_FFFFFF")
            
            
            NotificationCenter.default.post(name: Notification.Name("NewsTabTopicsScreen_VC"), object: nil)
            //print("CurrentPage - MatchTabRecentScreen_VC")
        default:
            print("Default--")
        }
    }
    
}


