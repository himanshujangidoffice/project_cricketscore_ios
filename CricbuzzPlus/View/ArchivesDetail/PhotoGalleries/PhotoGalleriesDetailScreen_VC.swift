//
//  PhotoGalleriesDetailScreen_VC.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 22/12/24.
//

import UIKit

class PhotoGalleriesDetailScreen_VC: UIViewController, UICollectionViewDelegate, UICollectionViewDataSource {

    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var collectionPhotoList: UICollectionView!
    var galaryID = ""
    var photoDetailModel: PhotoDetailModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        lblTitle.setRobotoFont(style: ._500, size: 20)
        collectionPhotoList.delegate = self
        collectionPhotoList.dataSource = self
        collectionPhotoList.register(UINib(nibName: "PhotoGalleriesDetailCell_CVC", bundle: nil), forCellWithReuseIdentifier: "PhotoGalleriesDetailCell_CVC")
        
        getPhotoDetailAPI(galaryID:"\(Int(Double(galaryID) ?? 0))")
    }
    
    @IBAction func actionBack(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }

}

extension PhotoGalleriesDetailScreen_VC: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return photoDetailModel?.photoGalleryDetails?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PhotoGalleriesDetailCell_CVC", for: indexPath) as! PhotoGalleriesDetailCell_CVC
        let imageId = Int64(Double("\(photoDetailModel?.photoGalleryDetails?[indexPath.row].imageID?.value ?? "0")") ?? 0)
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId)/i.jpg?p=thumb&d=large") {
            cell.imagePhotos.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionPhotoList.frame.width/3
        return CGSize(width: width, height: width)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "PhotoPreview") as! PhotoPreview
        vc.detail = "\(photoDetailModel?.photoGalleryDetails?[indexPath.row].caption?.value ?? "")"
        vc.imageId = Int64(Double("\(photoDetailModel?.photoGalleryDetails?[indexPath.row].imageID?.value ?? "0")") ?? 0)
        self.navigationController?.pushViewController(vc, animated: true)
    }
}



extension PhotoGalleriesDetailScreen_VC {
    
    func getPhotoDetailAPI(galaryID: String) {
        let urlStr = UrlConstant().photosURL + "/\(galaryID)"
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.photoDetailModel = try! JSONDecoder().decode(PhotoDetailModel.self, from: data!)
                    DispatchQueue.main.async {
                        self.collectionPhotoList.reloadData()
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

