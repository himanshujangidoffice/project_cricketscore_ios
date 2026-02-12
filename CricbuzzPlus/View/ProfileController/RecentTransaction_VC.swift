//
//  RecentTransaction_VC.swift
//  CricketScore
//
//  Created by Himanshu Jangid on 30/06/24.
//

import UIKit


class RecentTransaction_VC: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var tbl_TransactionList: UITableView!
    @IBOutlet weak var lblTitle: UILabel!
    var recentTransactionHistoryModel: RecentTransactionHistoryModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateScreen()
        getDocumentDetail()
        lblTitle.setRobotoFont(style: ._500, size: 20)
    }
   
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    
    func updateScreen() {
        tbl_TransactionList.delegate = self
        tbl_TransactionList.dataSource = self
    }
    
}


extension RecentTransaction_VC {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return recentTransactionHistoryModel?.data.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RecentTransactionCell_TVC", for: indexPath) as! RecentTransactionCell_TVC
        let data = recentTransactionHistoryModel?.data[indexPath.row]
        cell.lbl_Title.text = data?.title?.value ?? "--"
        cell.lbl_Amount.text = data?.amount?.value ?? "--"
        cell.lbl_TransactionID.text = data?.transactionID?.value ?? "--"
        cell.lbl_TransactionStatus.text = data?.status?.value ?? "--"
        
        if (data?.status?.value ?? "").lowercased() == "Pending".lowercased() {
            cell.lbl_TransactionStatus.textColor = UIColor.black
        }else{
            cell.lbl_TransactionStatus.textColor = UIColor.systemGreen
        }
            
        
        return cell
    }
    

    
    func getDocumentDetail() {
        let urlStr = UrlConstant().withdrawalListURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            print("Url Error : \(urlStr)")
            return
        }
        
        DispatchQueue.main.async {
            LoaderManager.show()
        }
        
        ApiService.callGet(url: url, finish: { (status: Int, message: String, data: Data?) in
            DispatchQueue.main.async {
                LoaderManager.hide()
            }
            
            if status == 200 {
                self.recentTransactionHistoryModel = try! JSONDecoder().decode(RecentTransactionHistoryModel.self, from: data!)
                DispatchQueue.main.async {
                    self.tbl_TransactionList.reloadData()
                }
            }else{
                print("Error")
            }
        })
    }
    
    
}
