//
//  BrowsePlayerScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 02/09/24.
//

import UIKit

class BrowsePlayerScreen_VC: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var lbl_title: UILabel!
    @IBOutlet weak var viewSearch: UIView!
    @IBOutlet weak var txtSearch: UITextField!
    @IBOutlet weak var lblCategory: UILabel!
    @IBOutlet weak var viewCategory: UIView!
    @IBOutlet weak var tblPlayerList: UITableView!
    
    var browsePlayerListModel: BrowsePlayerListModel?
    var browsePlayer = ""
    var searchTask: DispatchWorkItem?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        txtSearch.delegate = self
        txtSearch.addTarget(self, action: #selector(textDidChange(_:)), for: .editingChanged)
        
        lbl_title.setRobotoFont(style: ._500, size: 20)
        lblCategory.setRobotoFont(style: ._400, size: 14)
        lbl_title.text = browsePlayer
        
        viewSearch.layer.cornerRadius = 2
        viewSearch.layer.shadowOffset = .zero
        viewSearch.layer.shadowColor = UIColor.gray.cgColor
        viewSearch.layer.shadowRadius = 2
        viewSearch.layer.shadowOpacity = 0.5
        
        tblPlayerList.delegate = self
        tblPlayerList.dataSource = self
        tblPlayerList.register(UINib(nibName: "BrowsePlayerCell_TVC", bundle: nil), forCellReuseIdentifier: "BrowsePlayerCell_TVC")
        
        playerBowlingListAPI(searchString: "")
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @objc func textDidChange(_ textField: UITextField) {
        guard let searchText = textField.text?.trimmingCharacters(in: .whitespacesAndNewlines), !searchText.isEmpty else {
            return
        }
        searchTask?.cancel()
        let task = DispatchWorkItem { [weak self] in
            print("SearchText - \(searchText)")
            self?.playerBowlingListAPI(searchString: searchText)
        }
        searchTask = task
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5, execute: task) // 0.5-second debounce
    }
    
}

extension BrowsePlayerScreen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return browsePlayerListModel?.player?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "BrowsePlayerCell_TVC") as! BrowsePlayerCell_TVC
        cell.viewProfile.layer.cornerRadius = 25
        cell.viewProfile.clipsToBounds = true
        let imageId_A = Int64(Double("\(browsePlayerListModel?.player?[indexPath.row]?.faceImageID?.value ?? "0")") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId_A)/i.jpg?p=thumb&d=large") {
            cell.imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        cell.lblPlayerName.setRobotoFont(style: ._400, size: 15)
        cell.lblCricketTeam.setRobotoFont(style: ._400, size: 14)
        cell.lblPlayerName.text = "\(browsePlayerListModel?.player?[indexPath.row]?.name?.value ?? "0")"
        cell.lblCricketTeam.text = "\(browsePlayerListModel?.player?[indexPath.row]?.teamName?.value ?? "0")"
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let story = UIStoryboard(name: "PlayerDetail", bundle: nil)
        let vc = story.instantiateViewController(withIdentifier: "PlayerDetailMainScreen_VC") as! PlayerDetailMainScreen_VC
        vc.playerId = "\(Int(Double("\(browsePlayerListModel?.player?[indexPath.row]?.id?.value ?? "0")") ?? 0))"
        vc.matchID = "\(Int(Double("\(browsePlayerListModel?.player?[indexPath.row]?.id?.value ?? "0")") ?? 0))"
        vc.playerTitle = "\(browsePlayerListModel?.player?[indexPath.row]?.name?.value ?? "")"
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
}


extension BrowsePlayerScreen_VC {
    
    func playerBowlingListAPI(searchString: String) {
        let urlStr = UrlConstant().browsePlayerURL + "?search=\(searchString)"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.browsePlayerListModel = try! JSONDecoder().decode(BrowsePlayerListModel.self, from: data!)
                    DispatchQueue.main.async { [self] in
                        self.lblCategory.text = self.browsePlayerListModel?.category?.value ?? ""
                        self.tblPlayerList.reloadData()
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


