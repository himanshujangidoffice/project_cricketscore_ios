//
//  HomeTabFeaturedScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 19/07/24.
//

import UIKit

class HomeTabFeaturedScreen_VC: UIViewController {

    @IBOutlet weak var tbl_FeaturedHomeData: UITableView!
    var parentVC: Hometab_VC?
    
    var homeDataModel: HomeDataModel?
    //var featuredMatchesList: [MatchElement] = []
    var homeTabMatchesModel: HomeTab_MatchesModel?
    var featuredHomepageList: [FeaturedHomepage] = []
        
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
       
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateScreenLoadAPI(notification:)), name: Notification.Name("HomeTabFeaturedScreen_VC"), object: nil)
    }
            
    @objc func updateScreenLoadAPI(notification: Notification) {
        
//        homeDataModel = nil
//        homeTabMatchesModel = nil
//        featuredHomepageList.removeAll()
//        
//        tbl_FeaturedHomeData.reloadData()
        
        DispatchQueue.global().async { [self] in
            gatHome_Featured_MatchesDataAPI()
            gatHome_Featured_TopStoriesDataAPI()
        }
        
    }
    
    func onloadUpdate() {
        tbl_FeaturedHomeData.register(UINib(nibName: "HomeTab_MatchesCell_TVC", bundle: nil), forCellReuseIdentifier: "HomeTab_MatchesCell_TVC")
        tbl_FeaturedHomeData.register(UINib(nibName: "HomeTab_TopStoriesCell_TVC", bundle: nil), forCellReuseIdentifier: "HomeTab_TopStoriesCell_TVC")
        tbl_FeaturedHomeData.delegate = self
        tbl_FeaturedHomeData.dataSource = self
    }
    
}

extension HomeTabFeaturedScreen_VC: UITableViewDelegate, UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return featuredHomepageList.count + 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if(indexPath.row == 0) {
            let cell = tableView.dequeueReusableCell(withIdentifier: "HomeTab_MatchesCell_TVC", for: indexPath) as! HomeTab_MatchesCell_TVC
            cell.parentViewController = self
            cell.selectionStyle = .none
            cell.matchesList = homeTabMatchesModel?.data ?? []
            cell.updateCell()
            return cell
        }else{
            let cell = tableView.dequeueReusableCell(withIdentifier: "HomeTab_TopStoriesCell_TVC", for: indexPath) as! HomeTab_TopStoriesCell_TVC
            cell.selectionStyle = .none
            cell.parentVC = self
            let data = featuredHomepageList[indexPath.row-1]
            if(indexPath.row == 1) {
                cell.viewTitle.isHidden = false
            }else{
                cell.viewTitle.isHidden = true
            }
            let imageId = Int(Double(data.stories?.imageID?.value ?? "0") ?? 0)
            if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId)/i.jpg?p=thumb&d=large") {
                cell.img_TopStory.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
            }
            cell.lbl_Title.text = "\(data.stories?.headline?.value ?? "")"
            cell.lbl_Description.text = "\(data.stories?.intro?.value ?? "")"
            cell.lbl_Context.text = "\(data.stories?.context?.value ?? "")"
            cell.homepage = featuredHomepageList[indexPath.row-1].homepage
            cell.dataUpdate()
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("Selected Index - \(indexPath.row)")
        if(indexPath.row != 0) {
            let id = Int(Double(featuredHomepageList[indexPath.row-1].stories?.itemID?.value ?? "0") ?? 0)
            print("Out Side - \(id)")
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "NewsDetailScreen_VC") as! NewsDetailScreen_VC
            vc.newsId = "\(id)"
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
}

extension HomeTabFeaturedScreen_VC {
    
    func gatHome_Featured_MatchesDataAPI() {
        let urlStr = UrlConstant().homeListURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.homeTabMatchesModel = try! JSONDecoder().decode(HomeTab_MatchesModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.tbl_FeaturedHomeData.reloadData()
                    }
                }catch{
                    DispatchQueue.main.async {
                        print("\(error)")
                        self.showToast(message: "\(error)")
                    }
                }
            }else{
                print("Fail")
                DispatchQueue.main.async {
                    self.showToast(message: "\(message)")
                }
            }
        }
    }
    
    func gatHome_Featured_TopStoriesDataAPI() {
        let urlStr = UrlConstant().homeURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.homeDataModel = try! JSONDecoder().decode(HomeDataModel.self, from: data!)
                    DispatchQueue.main.async {
                        //self.featuredMatchesList.append(contentsOf: self.homeDataModel?.matches ?? [])
                        
                        let homeDataListCount = (self.homeDataModel?.homepage?.count ?? 0) + 1
                        for i in 0..<homeDataListCount {
                            let homeTopSeriesList = self.homeDataModel?.homepage?.filter({ value in
                                var analyticsTag = ""
                                if((value.stories?.analyticsTag?.value.components(separatedBy: "-").count ?? 0) > 0) {
                                    analyticsTag = value.stories?.analyticsTag?.value.components(separatedBy: "-")[0] ?? "0"
                                }
                                return analyticsTag == "\(i+1)"
                            })
                            var featuredHomepage = FeaturedHomepage()
                            for count in 0..<(homeTopSeriesList?.count ?? 0) {
                                if(count == 0){
                                    featuredHomepage.stories = homeTopSeriesList?[0].stories
                                }else{
                                    if let data = homeTopSeriesList?[count] {
                                        featuredHomepage.homepage.append(data)
                                    }
                                }
                            }
                            if((homeTopSeriesList?.count ?? 0) > 0) {
                                self.featuredHomepageList.append(featuredHomepage)
                            }
                            
                        }
                        
                        self.tbl_FeaturedHomeData.reloadData()
                    }
                }catch{
                    DispatchQueue.main.async {
                        print("\(error)")
                        self.showToast(message: "\(error)")
                    }
                }
            }else{
                print("Fail")
                DispatchQueue.main.async {
                    self.showToast(message: "\(message)")
                }
            }
        }
    }
    
    
}
