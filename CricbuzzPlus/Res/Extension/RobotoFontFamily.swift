import UIKit

enum RobotoFontStyle: String {
    case _400 = "Regular"
    case _300 = "Thin"
    case _500 = "Medium"
    case _700 = "Bold"
    case _900 = "Black"
}


extension UILabel {
    
    // Method to set font using Roboto font family with enum style
    func setRobotoFont(style: RobotoFontStyle, size: CGFloat) {
        let fontName = "Roboto-\(style.rawValue)"
        self.font = UIFont(name: fontName, size: size)
    }
}




extension UIButton {
    func setRobotoFont(style: RobotoFontStyle, size: CGFloat, for state: UIControl.State = .normal) {
        let fontName = "Roboto-\(style.rawValue)"
        self.titleLabel?.font = UIFont(name: fontName, size: size)
    }
}
