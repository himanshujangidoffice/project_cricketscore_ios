//
//  NewsDetailScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Admin on 25/07/24.
//

import UIKit

class NewsDetailScreen_VC: UIViewController {
    
    @IBOutlet weak var imgNewDetail: UIImageView!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_AuthorName: UILabel!
    @IBOutlet weak var lbl_NewsDay: UILabel!
    @IBOutlet weak var lbl_Detail: UILabel!
    
    var newsDetailModel: NewsDetailModel?
    var newsId = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        newsDetails_DataAPI()
        updateFont()
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func updateFont() {
        lbl_Title.setRobotoFont(style: ._400, size: 20)
        lbl_AuthorName.setRobotoFont(style: ._400, size: 15)
        lbl_NewsDay.setRobotoFont(style: ._400, size: 15)
        lbl_Detail.setRobotoFont(style: ._400, size: 15)
    }
    
    @IBAction func actionShare(_ sender: Any) {
        shareContent()
    }
    func shareContent() {
        let textToShare = "Check out this awesome content!"
        let imageToShare = imgNewDetail.image
        let urlToShare = URL(string: "\(UrlConstant().newsDetailsURL + newsId)")
        
        let activityViewController = UIActivityViewController(activityItems: [textToShare, imageToShare!, urlToShare!], applicationActivities: nil)
        
        activityViewController.excludedActivityTypes = [
            UIActivity.ActivityType.postToFacebook,
            UIActivity.ActivityType.postToTwitter,
            UIActivity.ActivityType.message
        ]
        
        present(activityViewController, animated: true, completion: nil)
    }
    
}

extension NewsDetailScreen_VC {
    
    func newsDetails_DataAPI() {
        let urlStr = UrlConstant().newsDetailsURL + newsId
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.newsDetailModel = try! JSONDecoder().decode(NewsDetailModel.self, from: data!)
                    DispatchQueue.main.async {
                        let imageId = Int(Double(self.newsDetailModel?.coverImage?.id?.value ?? "0") ?? 0)
                        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId)/i.jpg?p=thumb&d=large") {
                            self.imgNewDetail.kf.setImage(with: url,placeholder: UIImage(named: "match"))
                        }
                        
                        self.lbl_Title.text = self.newsDetailModel?.headline?.value ?? ""
                        
                        var authorName = ""
                        for item in self.newsDetailModel?.authors ?? [] {
                            authorName.append("\(item.name?.value ?? ""),")
                        }
                        authorName = String(authorName.dropLast(1))
                        self.lbl_AuthorName.text = authorName
                        
                        var detailValue = ""
                        for item in self.newsDetailModel?.content ?? [] {
                            detailValue.append("\(item.content?.contentValue?.value ?? "")\n\n")
                        }
                        self.lbl_Detail.text = detailValue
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
