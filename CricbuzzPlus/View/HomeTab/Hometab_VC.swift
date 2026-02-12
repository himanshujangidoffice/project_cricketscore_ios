//
//  Hometab_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 15/07/24.
//

import UIKit



class Hometab_VC: UIViewController {

    enum Home_TabSelector {
        case Featured
        case Cricbuzzplus
    }

    @IBOutlet weak var lblLogin: UILabel!
    @IBOutlet weak var viewLogin: UIView!
    @IBOutlet weak var viewProfile: UIView!
    
    @IBOutlet weak var lblSelectdFeatured: UILabel!
    @IBOutlet weak var selectionFeatured: UILabel!
    
    @IBOutlet weak var lblSelectdCricBuzzPlus: UILabel!
    @IBOutlet weak var selectionCricBuzzPlus: UILabel!
        
    @IBOutlet weak var scrollview: UIScrollView!
    private  var slides:[UIViewController] = []
    let screenWidth  = UIScreen.main.bounds.size.width
    
    var homeTabSelector: Home_TabSelector = .Featured
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        updateTabSelector()
        updateFontStyle()
    }
    
    func updateFontStyle() {
        lblSelectdFeatured.setRobotoFont(style: ._400, size: 13.5)
        lblSelectdCricBuzzPlus.setRobotoFont(style: ._400, size: 13.5)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        switch self.scrollview.contentOffset.x {
        case 0.0:
            lblSelectdFeatured.textColor = UIColor(named: "white_FFFFFF")
            selectionFeatured.backgroundColor = UIColor(named: "white_FFFFFF")
            
            lblSelectdCricBuzzPlus.textColor = UIColor(named: "96F2E3")
            selectionCricBuzzPlus.backgroundColor = UIColor.clear
            //print("CurrentPage - HomeTabFeaturedScreen_VC")
            
            NotificationCenter.default.post(name: Notification.Name("HomeTabFeaturedScreen_VC"), object: nil)
        case screenWidth:
            lblSelectdFeatured.textColor = UIColor(named: "96F2E3")
            selectionFeatured.backgroundColor = UIColor.clear
            
            lblSelectdCricBuzzPlus.textColor = UIColor(named: "white_FFFFFF")
            selectionCricBuzzPlus.backgroundColor = UIColor.white
            //print("CurrentPage - HomeTabCricbuzzplusScreen_VC")
            
            NotificationCenter.default.post(name: Notification.Name("HomeTabCricbuzzplusScreen_VC"), object: nil)
        default:
            print("Default--")
        }
    }
    
    func onloadUpdate() {
        //viewProfile.isHidden = true
        viewLogin.layer.cornerRadius = viewLogin.frame.height/2
        viewLogin.layer.borderWidth = 1.5
        viewLogin.layer.borderColor = UIColor.white.cgColor
        setupScrollView()
    }
    
    func updateTabSelector() {
        switch homeTabSelector {
        case .Featured:
            lblSelectdFeatured.textColor = UIColor(named: "white_FFFFFF")
            selectionFeatured.backgroundColor = UIColor(named: "white_FFFFFF")
            
            lblSelectdCricBuzzPlus.textColor = UIColor(named: "96F2E3")
            selectionCricBuzzPlus.backgroundColor = UIColor.clear
            
            scrollview.setContentOffset(CGPoint(x: 0, y: 0), animated: true)
        case .Cricbuzzplus:
            lblSelectdFeatured.textColor = UIColor(named: "96F2E3")
            selectionFeatured.backgroundColor = UIColor.clear
            
            lblSelectdCricBuzzPlus.textColor = UIColor(named: "white_FFFFFF")
            selectionCricBuzzPlus.backgroundColor = UIColor.white
            
            scrollview.setContentOffset(CGPoint(x: screenWidth, y: 0), animated: true)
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
    
    @IBAction func actionFeatured(_ sender: UIButton) {
        homeTabSelector = .Featured
        updateTabSelector()
    }
    
    @IBAction func actionCricbuzzplus(_ sender: UIButton) {
        homeTabSelector = .Cricbuzzplus
        updateTabSelector()
    }
    
}


extension Hometab_VC: UIScrollViewDelegate {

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
        let slide1 = self.storyboard?.instantiateViewController(withIdentifier: "HomeTabFeaturedScreen_VC") as! HomeTabFeaturedScreen_VC
        let slide2 = self.storyboard?.instantiateViewController(withIdentifier: "HomeTabCricbuzzplusScreen_VC") as! HomeTabCricbuzzplusScreen_VC
        return [slide1,slide2]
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
            lblSelectdFeatured.textColor = UIColor(named: "white_FFFFFF")
            selectionFeatured.backgroundColor = UIColor(named: "white_FFFFFF")
            
            lblSelectdCricBuzzPlus.textColor = UIColor(named: "96F2E3")
            selectionCricBuzzPlus.backgroundColor = UIColor.clear
            
            //print("CurrentPage - HomeTabFeaturedScreen_VC")
            NotificationCenter.default.post(name: Notification.Name("HomeTabFeaturedScreen_VC"), object: nil)
        case screenWidth*1:
            lblSelectdFeatured.textColor = UIColor(named: "96F2E3")
            selectionFeatured.backgroundColor = UIColor.clear
            
            lblSelectdCricBuzzPlus.textColor = UIColor(named: "white_FFFFFF")
            selectionCricBuzzPlus.backgroundColor = UIColor.white
            
            //print("CurrentPage - HomeTabCricbuzzplusScreen_VC")
            NotificationCenter.default.post(name: Notification.Name("HomeTabCricbuzzplusScreen_VC"), object: nil)
        default:
            print("Default")
        }
    }
    
}
