//
//  QuotesScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 12/01/25.
//

import UIKit

class QuotesScreen_VC: UIViewController {
    
    @IBOutlet weak var tblPhotoList: UITableView!
    @IBOutlet weak var lblTitle: UILabel!
    
    var quotesModel: QuotesModel?
    var quotesList: [Quote] = []
    
    var isLoading: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblTitle.setRobotoFont(style: ._500, size: 20)
        tblPhotoList.delegate = self
        tblPhotoList.dataSource = self
        tblPhotoList.register(UINib(nibName: "QuotesScreenCell_TVC", bundle: nil), forCellReuseIdentifier: "QuotesScreenCell_TVC")
        getQuotesAPI()
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
}

extension QuotesScreen_VC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return quotesList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "QuotesScreenCell_TVC") as! QuotesScreenCell_TVC
        cell.lblTitle.setRobotoFont(style: ._400, size: 15)
        cell.lblDescription.setRobotoFont(style: ._400, size: 13.5)
        cell.lblTitle.text = quotesList[indexPath.row].rawHTML?.value
        cell.lblDescription.text = quotesList[indexPath.row].content?.value
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    
//    func scrollViewDidScroll(_ scrollView: UIScrollView) {
//        let offsetY = scrollView.contentOffset.y
//        let contentHeight = scrollView.contentSize.height
//        let height = scrollView.frame.size.height
//        
//        if offsetY > contentHeight - height - 100 {
//            if(isLoading == false) {
//                isLoading = true
//                let lastTimeStampValue = photoList.last?.publishedTime?.value ?? ""
//                getPhotoAPI(lastTimeStamp: lastTimeStampValue)
//            }
//            
//        }
//    }
    
}


extension QuotesScreen_VC {
    
    func getQuotesAPI() {
        let urlStr = UrlConstant().quotesURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.quotesModel = try! JSONDecoder().decode(QuotesModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.isLoading = false
                        for item in self.quotesModel?.quotes ?? [] {
                            if let data = item {
                                self.quotesList.append(data)
                            }
                        }
                        self.tblPhotoList.reloadData()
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

