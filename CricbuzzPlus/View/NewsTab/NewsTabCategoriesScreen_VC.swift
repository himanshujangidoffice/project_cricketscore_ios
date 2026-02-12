//
//  NewsTabCategoriesScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 19/07/24.
//

import UIKit

class NewsTabCategoriesScreen_VC: UIViewController {

    @IBOutlet weak var tbl_NewsList: UITableView!
    var newsTabCategoriesModel: NewsTabCategoriesModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateScreenLoadAPI(notification:)), name: Notification.Name("NewsTabCategoriesScreen_VC"), object: nil)
    }
    
    @objc func updateScreenLoadAPI(notification: Notification) {
//        newsTabCategoriesModel = nil
//        tbl_NewsList.reloadData()
        DispatchQueue.global().async { [self] in
            NewsCategoryList()
        }
    }
    
    func onloadUpdate() {
        tbl_NewsList.register(UINib(nibName: "NewsTab_Categories_TVC", bundle: nil), forCellReuseIdentifier: "NewsTab_Categories_TVC")
        tbl_NewsList.delegate = self
        tbl_NewsList.dataSource = self
    }
    
}

extension NewsTabCategoriesScreen_VC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return newsTabCategoriesModel?.storyType.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NewsTab_Categories_TVC", for: indexPath) as! NewsTab_Categories_TVC
        cell.lbl_Title.text = "\(newsTabCategoriesModel?.storyType[indexPath.row].name?.value ?? "")"
        cell.lbl_Description.text = "\(newsTabCategoriesModel?.storyType[indexPath.row].description?.value ?? "")"
        
        cell.lbl_Title.setRobotoFont(style: ._400, size: 15.5)
        cell.lbl_Description.setRobotoFont(style: ._400, size: 13)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "NewsCatDetailScreen_VC") as! NewsCatDetailScreen_VC
        var id = "\(Int(Double(newsTabCategoriesModel?.storyType[indexPath.row].id?.value ?? "0") ?? 0))"
        vc.url = UrlConstant().newsCategoryCricbuzzURL + "/\(id)"
        vc.titleValue = newsTabCategoriesModel?.storyType[indexPath.row].name?.value ?? ""
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}

extension NewsTabCategoriesScreen_VC {
    
    func NewsCategoryList() {
        let urlStr = UrlConstant().newsCategoryCricbuzzURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                self.newsTabCategoriesModel = try! JSONDecoder().decode(NewsTabCategoriesModel.self, from: data!)
                DispatchQueue.main.async {
                    self.tbl_NewsList.reloadData()
                }
            }else{
                print("Error")
            }
        })
    }
    
}
