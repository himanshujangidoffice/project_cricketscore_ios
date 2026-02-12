//
//  MainTabBar_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 15/07/24.
//

import UIKit

class MainTabBar_VC: UITabBarController {
    
    @IBOutlet weak var tabSelection: UITabBar!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onLoad()
    }
    
    func onLoad() {
        self.tabBar.tintColor = UIColor.black
        let HomeTab_storyboard = UIStoryboard(name: "HomeTab", bundle: nil)
        let firstVC = HomeTab_storyboard.instantiateViewController(withIdentifier: "Hometab_VC") as! Hometab_VC
        firstVC.view.backgroundColor = .white
        let homeImage = resizeImage(image: UIImage(named: "Home_TabIcon")!, targetSize: CGSize(width: 22, height: 22))
        firstVC.tabBarItem = UITabBarItem(title: "Home", image: homeImage.withTintColor(UIColor(named: "696969")!), tag: 0)

        let MatchesTab_storyboard = UIStoryboard(name: "MatchesTab", bundle: nil)
        let secondVC = MatchesTab_storyboard.instantiateViewController(withIdentifier: "Matchtab_VC") as! Matchtab_VC
        secondVC.view.backgroundColor = .white
        let cricketImage = resizeImage(image: UIImage(named: "Match_TabIcon")!, targetSize: CGSize(width: 22, height: 22))
        secondVC.tabBarItem = UITabBarItem(title: "Matches", image: cricketImage.withTintColor(UIColor(named: "696969")!), tag: 1)

        let VideosTab_storyboard = UIStoryboard(name: "VideosTab", bundle: nil)
        let thirdVC = VideosTab_storyboard.instantiateViewController(withIdentifier: "Videotab_VC") as! Videotab_VC
        thirdVC.view.backgroundColor = .white
        let ratingImage = resizeImage(image: UIImage(named: "Expert_TabIcon")!, targetSize: CGSize(width: 22, height: 22))
        thirdVC.tabBarItem = UITabBarItem(title: "Experts", image: ratingImage.withTintColor(UIColor(named: "696969")!), tag: 2)

        let NewsTab_storyboard = UIStoryboard(name: "NewsTab", bundle: nil)
        let fourVC = NewsTab_storyboard.instantiateViewController(withIdentifier: "Newstab_VC") as! Newstab_VC
        fourVC.view.backgroundColor = .white
        let newsImage = resizeImage(image: UIImage(named: "News_TabIcon")!, targetSize: CGSize(width: 22, height: 22))
        fourVC.tabBarItem = UITabBarItem(title: "News", image: newsImage.withTintColor(UIColor(named: "696969")!), tag: 3)

        let MoreTab_storyboard = UIStoryboard(name: "MoreTab", bundle: nil)
        let fiveVC = MoreTab_storyboard.instantiateViewController(withIdentifier: "Moretab_VC") as! Moretab_VC
        fiveVC.view.backgroundColor = .white
        let moreImage = resizeImage(image: UIImage(named: "More_TabIcon")!, targetSize: CGSize(width: 22, height: 22))
        fiveVC.tabBarItem = UITabBarItem(title: "More", image: moreImage.withTintColor(UIColor(named: "696969")!), tag: 4)

        self.viewControllers = [firstVC, secondVC, thirdVC, fourVC, fiveVC]
    }
    
}
