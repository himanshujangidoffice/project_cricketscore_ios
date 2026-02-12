//
//  Live_PlayerofMatch.swift
//  DemoScreen
//
//  Created by Admin on 29/07/24.
//

import UIKit

class Live_PlayerofMatch: UITableViewCell {

    @IBOutlet weak var lbl_TitlePlayerOFMatch: UILabel!
    @IBOutlet weak var viewPlayerDetail: UIStackView!
    @IBOutlet weak var viewPlayerImage: UIView!
    @IBOutlet weak var imgPlayerImage: UIImageView!
    @IBOutlet weak var lblPlayerName: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func updateCell(hideExtraDetail: Bool = true) {
        viewPlayerImage.clipsToBounds = true
        viewPlayerImage.layer.cornerRadius = 20
        if(hideExtraDetail == true) {
            lbl_TitlePlayerOFMatch.isHidden = true
            viewPlayerDetail.isHidden = true
        }else{
            lbl_TitlePlayerOFMatch.isHidden = false
            viewPlayerDetail.isHidden = false
        }
    }
    
}


func liveStringAtributed(boldString:String,normalString:String) -> NSAttributedString {
    let firstAttributedString = NSMutableAttributedString(string: boldString, attributes: [
        .font: UIFont.boldSystemFont(ofSize: 12)
    ])
    let secondAttributedString = NSMutableAttributedString(string: normalString, attributes: [
        .font: UIFont.systemFont(ofSize: 12)
    ])
    let combinedAttributedString = NSMutableAttributedString()
    combinedAttributedString.append(firstAttributedString)
    combinedAttributedString.append(secondAttributedString)
    return combinedAttributedString
}
