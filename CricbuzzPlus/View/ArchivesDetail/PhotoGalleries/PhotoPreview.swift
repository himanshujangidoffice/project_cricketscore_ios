//
//  PhotoPreview.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 12/01/25.
//

import UIKit

class PhotoPreview: UIViewController {

    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var lblDetail: UILabel!
    var detail = ""
    var imageId:Int64 = 0
    override func viewDidLoad() {
        super.viewDidLoad()
        lblDetail.setRobotoFont(style: ._400, size: 16)
        lblDetail.text = detail
        
        if let url = URL(string: "https://api.cricbuzz.com/a/img/v1/i1/c\(imageId)/i.jpg?p=thumb&d=large") {
            imgProfile.kf.setImage(with: url,placeholder: UIImage(named: "icon-circle-green-bg-white-color"))
        }
        
    }
    
    @IBAction func actionBack(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func actionShare(_ sender: Any) {
    }
    
}
