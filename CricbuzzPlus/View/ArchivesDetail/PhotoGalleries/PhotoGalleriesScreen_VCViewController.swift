//
//  PhotoGalleriesScreen_VCViewController.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 22/12/24.
//

import UIKit

class PhotoGalleriesScreen_VCViewController: UIViewController {

    @IBOutlet weak var tblPhotoList: UITableView!
    @IBOutlet weak var lblTitle: UILabel!
    
    var photoListModel: PhotoListModel?
    var photoList: [PhotoGalleryInfo] = []
    
    var isLoading: Bool = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblTitle.setRobotoFont(style: ._500, size: 20)
        tblPhotoList.delegate = self
        tblPhotoList.dataSource = self
        tblPhotoList.register(UINib(nibName: "PhotoGalleriesCell_TVC", bundle: nil), forCellReuseIdentifier: "PhotoGalleriesCell_TVC")
        getPhotoAPI(lastTimeStamp: "")
    }

    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
}

extension PhotoGalleriesScreen_VCViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return photoList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PhotoGalleriesCell_TVC") as! PhotoGalleriesCell_TVC
        
        cell.lblTitle.setRobotoFont(style: ._500, size: 15)
        cell.lblDate.setRobotoFont(style: ._400, size: 13)
        
        cell.lblTitle.text = photoList[indexPath.row].headline?.value ?? ""
        let date = photoList[indexPath.row].publishedTime?.value ?? ""
        cell.lblDate.text = giveDateFromTimeStamp(timeStamp: date,dateFormate: "E, dd MMM yyyy")
        
        
        cell.imgPhoto.contentMode = .scaleAspectFill
        let imageId = Int64(Double("\(photoList[indexPath.row].imageID?.value ?? "0")") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId)/i.jpg?p=thumb&d=large") {
            cell.imgPhoto.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "PhotoGalleriesDetailScreen_VC") as! PhotoGalleriesDetailScreen_VC
        vc.galaryID = photoList[indexPath.row].galleryID?.value ?? ""
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let height = scrollView.frame.size.height
        
        if offsetY > contentHeight - height - 100 {
            if(isLoading == false) {
                isLoading = true
                let lastTimeStampValue = photoList.last?.publishedTime?.value ?? ""
                getPhotoAPI(lastTimeStamp: lastTimeStampValue)
            }
            
        }
    }
    
}


extension PhotoGalleriesScreen_VCViewController {
    
    func getPhotoAPI(lastTimeStamp: String) {
        let urlStr = UrlConstant().photosURL + "?timestamp=\(lastTimeStamp)"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.photoListModel = try! JSONDecoder().decode(PhotoListModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.isLoading = false
                        for item in self.photoListModel?.photoGalleryInfoList ?? [] {
                            if item?.photoGalleryInfo != nil {
                                if let data = item?.photoGalleryInfo {
                                    self.photoList.append(data)
                                }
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

