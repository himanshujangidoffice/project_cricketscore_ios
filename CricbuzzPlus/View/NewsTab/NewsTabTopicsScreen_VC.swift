//
//  NewsTabTopicsScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 19/07/24.
//

import UIKit

class NewsTabTopicsScreen_VC: UIViewController {

    @IBOutlet weak var tbl_NewsList: UITableView!
    var topicsNewNewsList: TopicsNewNewsList?
        
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateScreenLoadAPI(notification:)), name: Notification.Name("NewsTabTopicsScreen_VC"), object: nil)
    }
    
    @objc func updateScreenLoadAPI(notification: Notification) {
//        topicsNewNewsList = nil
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

extension NewsTabTopicsScreen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return topicsNewNewsList?.topics.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NewsTab_Categories_TVC", for: indexPath) as! NewsTab_Categories_TVC
        cell.lbl_Title.text = "\(topicsNewNewsList?.topics[indexPath.row].headline?.value ?? "")"
        cell.lbl_Description.text = "\(topicsNewNewsList?.topics[indexPath.row].description?.value ?? "")"
                
        cell.lbl_Title.setRobotoFont(style: ._400, size: 15.5)
        cell.lbl_Description.setRobotoFont(style: ._400, size: 13)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "NewsCatDetailScreen_VC") as! NewsCatDetailScreen_VC
        let id = "\(Int(Double(topicsNewNewsList?.topics[indexPath.row].id?.value ?? "0") ?? 0))"
        vc.url = UrlConstant().newsTopicsCricbuzzURL + "/\(id)"
        vc.titleValue = "\(topicsNewNewsList?.topics[indexPath.row].headline?.value ?? "")"
        
        
        
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}



extension NewsTabTopicsScreen_VC {
    
    func NewsCategoryList() {
        let urlStr = UrlConstant().newsTopicsCricbuzzURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            if status == 200 {
                self.topicsNewNewsList = try! JSONDecoder().decode(TopicsNewNewsList.self, from: data!)
                DispatchQueue.main.async {
                    self.tbl_NewsList.reloadData()
                }
            }else{
                print("Error")
            }
        })
    }
    
}
