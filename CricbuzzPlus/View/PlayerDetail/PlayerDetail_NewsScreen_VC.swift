//
//  PlayerDetail_NewsScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 08/08/24.
//

import UIKit

class PlayerDetail_NewsScreen_VC: UIViewController {

    @IBOutlet weak var tbl_NewsList: UITableView!
    var newsTabModel: NewsTabModel?
    var matchId = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        onloadUpdate()
        newsListAPI()
    }
    
    func onloadUpdate() {
        tbl_NewsList.register(UINib(nibName: "NewsTab_AllStoriesCell_TVC", bundle: nil), forCellReuseIdentifier: "NewsTab_AllStoriesCell_TVC")
        tbl_NewsList.delegate = self
        tbl_NewsList.dataSource = self
    }
    
}

extension PlayerDetail_NewsScreen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return newsTabModel?.storyList.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NewsTab_AllStoriesCell_TVC", for: indexPath) as! NewsTab_AllStoriesCell_TVC
        
        let data = newsTabModel?.storyList[indexPath.row].story
        let imageId = Int64(Double(data?.imageID?.value ?? "0") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId)/i.jpg?p=thumb&d=large") {
            print("url - \(url)")
            cell.imgMatch.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lbl_Title.text = data?.hline?.value ?? ""
        cell.lbl_Date.text = checkAndPrintDate(from: data?.pubTime?.value ?? "")
        cell.lbl_Detail.text = data?.intro?.value ?? ""

        cell.uiUpdate()
        
        
        
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let id = Int(Double(newsTabModel?.storyList[indexPath.row].story?.id?.value ?? "0") ?? 0)
        let story = UIStoryboard(name: "HomeTab", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "NewsDetailScreen_VC") as! NewsDetailScreen_VC
        vc.newsId = "\(id)"
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}

extension PlayerDetail_NewsScreen_VC {
    
    func newsListAPI() {
        let urlStr = UrlConstant().browsePlayerURL + "\(matchId)/news"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.newsTabModel = try? JSONDecoder().decode(NewsTabModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.tbl_NewsList.reloadData()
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
