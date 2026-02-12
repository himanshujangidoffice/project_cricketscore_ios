//
//  HomeTab_TopStoriesCell_TVC.swift
//  CricbuzzPlus
//
//  Created by Admin on 17/07/24.
//

import UIKit

class HomeTab_TopStoriesCell_TVC: UITableViewCell {

    @IBOutlet weak var lblTitleTopSTORy: UILabel!
    @IBOutlet weak var viewTitle: UIView!
    @IBOutlet weak var viewMainCard: UIView!
    @IBOutlet weak var viewImage: UIView!
    @IBOutlet weak var img_TopStory: UIImageView!
    @IBOutlet weak var lbl_Title: UILabel!
    @IBOutlet weak var lbl_Description: UILabel!
    @IBOutlet weak var lbl_Context: UILabel!
    
    @IBOutlet weak var tbl_DataList: UITableView!
    @IBOutlet weak var height_DataList: NSLayoutConstraint!
    var homepage: [Homepage] = []
    var parentVC: UIViewController?
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func dataUpdate() {
        
        lblTitleTopSTORy.setRobotoFont(style: ._500, size: 16)
        lbl_Context.setRobotoFont(style: ._500, size: 14)
        lbl_Title.setRobotoFont(style: ._500, size: 17)
        lbl_Description.setRobotoFont(style: ._400, size: 14)
        
        viewMainCard.updateCornerRadius(cornerRadius: 5)
        viewImage.clipsToBounds = true
        viewImage.updateCornerRadius(cornerRadius: 5)
 
        tbl_DataList.register(UINib(nibName: "HomeTab_TopStories_Inner_Cell_TVC", bundle: nil), forCellReuseIdentifier: "HomeTab_TopStories_Inner_Cell_TVC")
        tbl_DataList.delegate = self
        tbl_DataList.dataSource = self        
        height_DataList.constant = CGFloat(homepage.count*110)
        
        tbl_DataList.reloadData()
    }
    
}


extension HomeTab_TopStoriesCell_TVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return homepage.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "HomeTab_TopStories_Inner_Cell_TVC", for: indexPath) as! HomeTab_TopStories_Inner_Cell_TVC
        cell.selectionStyle = .none
        let data = homepage[indexPath.row].stories
        cell.lbl_Detail.setRobotoFont(style: ._500, size: 15)
        cell.lbl_Detail.text = data?.headline?.value ?? ""
        let imageId = Int(Double(data?.imageID?.value ?? "") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId)/i.jpg?p=thumb&d=large") {
            cell.img_TopStory.kf.setImage(with: url,placeholder: UIImage(named: "match"))
        }
        cell.uiUpdate()
        
        
        
        
        
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let id = Int(Double(homepage[indexPath.row].stories?.itemID?.value ?? "0") ?? 0)
        print("Inside Side - \(id)")
        let vc = self.parentVC?.storyboard?.instantiateViewController(withIdentifier: "NewsDetailScreen_VC") as! NewsDetailScreen_VC
        vc.newsId = "\(id)"
        self.parentVC?.navigationController?.pushViewController(vc, animated: true)
    }
    
}
