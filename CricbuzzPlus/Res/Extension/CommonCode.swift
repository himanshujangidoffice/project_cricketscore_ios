//
//  CommonCode.swift
//  CricbuzzPlus
//
//  Created by Admin on 16/07/24.
//

import Foundation
import UIKit


extension UIView {
    
    func updateCornerRadius(cornerRadius: Double = 10, shadowColor: UIColor = UIColor(named: "757575")!,shadowRadius: Double = 2) {
        self.layer.cornerRadius = cornerRadius
        self.layer.shadowOffset = .zero
        self.layer.shadowOpacity = 0.5
        self.layer.shadowColor = shadowColor.cgColor
        self.layer.shadowRadius = shadowRadius
    }
    
    func slideInFromTop(duration: TimeInterval = 0.3) {
        // Start with the view off the screen (above the top edge)
        self.transform = CGAffineTransform(translationX: 0, y: -self.frame.height)
        self.alpha = 0
        self.isHidden = false
        
        UIView.animate(withDuration: duration, animations: {
            self.transform = .identity
            self.alpha = 1
        })
    }
    
    func slideOutToTop(duration: TimeInterval = 0.3, completion: ((Bool) -> Void)? = nil) {
        UIView.animate(withDuration: duration, animations: {
            self.transform = CGAffineTransform(translationX: 0, y: -self.frame.height)
            self.alpha = 0
        }, completion: { finished in
            self.isHidden = true
            self.transform = .identity
            self.alpha = 1
            completion?(finished)
        })
    }
    
}

func timeStampConverter(timestampString:String) -> String {
    if let timestampMilliseconds = Double(timestampString) {
        let timestampSeconds = timestampMilliseconds / 1000
        let date = Date(timeIntervalSince1970: timestampSeconds)
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMM d" // "Feb 15" format
        let formattedDate = dateFormatter.string(from: date)
        print(formattedDate) 
        return "\(formattedDate)"
    } else {
        return ""
    }
}

func timeStampConverter_OnlyTime(timestampString:String) -> String {
    if let timestampMilliseconds = Double(timestampString) {
        let timestampSeconds = timestampMilliseconds / 1000
        let date = Date(timeIntervalSince1970: timestampSeconds)
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "h:mm a" // "Feb 15" format
        let formattedDate = dateFormatter.string(from: date)
        print(formattedDate)
        return "\(formattedDate)"
    } else {
        return ""
    }
}

func attributedString_TeamRun(team: String, run: String) -> NSAttributedString {
    // Set team string with Roboto Medium (600)
    let teamString = team
    let teamAttributes: [NSAttributedString.Key: Any] = [
        .foregroundColor: UIColor(named: "1D1E20")!,
        .font: UIFont(name: "Roboto-Medium", size: 15)! // Roboto 600 (Medium)
    ]
    let teamAttributedString = NSAttributedString(string: teamString, attributes: teamAttributes)
    
    // Set run string with Roboto Regular (400)
    let runString = run
    let runAttributes: [NSAttributedString.Key: Any] = [
        .foregroundColor: UIColor(named: "1D1E20")!,
        .font: UIFont(name: "Roboto-Regular", size: 14)! // Roboto 400 (Regular)
    ]
    let runAttributedString = NSAttributedString(string: runString, attributes: runAttributes)
    
    // Concatenate the two attributed strings
    let combinedAttributedString = NSMutableAttributedString()
    combinedAttributedString.append(teamAttributedString)
    combinedAttributedString.append(runAttributedString)
    
    return combinedAttributedString
}

func attributedString_TeamRunRecent(team: String, run: String) -> NSAttributedString {
    // Set team string with Roboto Medium (600)
    let teamString = team
    let teamAttributes: [NSAttributedString.Key: Any] = [
        .foregroundColor: UIColor(named: "1D1E20")!,
        .font: UIFont(name: "Roboto-Regular", size: 15)!
    ]
    let teamAttributedString = NSAttributedString(string: teamString, attributes: teamAttributes)
    
    // Set run string with Roboto Regular (400)
    let runString = run
    let runAttributes: [NSAttributedString.Key: Any] = [
        .foregroundColor: UIColor(named: "1D1E20")!,
        .font: UIFont(name: "Roboto-Regular", size: 12)! // Roboto 400 (Regular)
    ]
    let runAttributedString = NSAttributedString(string: runString, attributes: runAttributes)
    
    // Concatenate the two attributed strings
    let combinedAttributedString = NSMutableAttributedString()
    combinedAttributedString.append(teamAttributedString)
    combinedAttributedString.append(runAttributedString)
    
    return combinedAttributedString
}

func atributetString_TeamRunInfo(team:String,run:String,over:String) -> NSAttributedString {
    let teamString = team
    let teamAttributes: [NSAttributedString.Key: Any] = [
        .foregroundColor: UIColor(named: "1A6990")!,
        .font: UIFont(name: "Roboto-Medium", size: 14)
    ]
    let teamAttributedString = NSAttributedString(string: teamString, attributes: teamAttributes)
    

    let runString = run
    let runAttributes: [NSAttributedString.Key: Any] = [
        .foregroundColor: UIColor(named: "1D1E20")!,
        .font: UIFont(name: "Roboto-Medium", size: 12)
    ]
    let runAttributedString = NSAttributedString(string: runString, attributes: runAttributes)
    
    
    let overString = over
    let overAttributes: [NSAttributedString.Key: Any] = [
        .foregroundColor: UIColor(named: "1D1E20")!,
        .font: UIFont(name: "Roboto-Regular", size: 10)
    ]
    let overAttributedString = NSAttributedString(string: overString, attributes: overAttributes)
    
    // Concatenate the two attributed strings
    let combinedAttributedString = NSMutableAttributedString()
    combinedAttributedString.append(teamAttributedString)
    combinedAttributedString.append(runAttributedString)
    combinedAttributedString.append(overAttributedString)
    
    return combinedAttributedString
}

func getTextWidth(_ string: String, withFont font: UIFont) -> CGFloat {
    let attributes = [NSAttributedString.Key.font: font]
    let size = (string as NSString).size(withAttributes: attributes)
    return size.width
}

func checkAndPrintDate(from timestamp: String) -> String {
    guard let timestampDouble = Double(timestamp) else {
        print("Invalid timestamp \(timestamp)")
        return "Error"
    }
    let date = Date(timeIntervalSince1970: timestampDouble / 1000)
    let today = Date()
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "dd MMM yyyy"
    let calendar = Calendar.current
    let isToday = calendar.isDateInToday(date)
    if isToday {
        let formattedDate = dateFormatter.string(from: today)
        print("Today: \(formattedDate)")
        return "Today"
    } else {
        let formattedDate = dateFormatter.string(from: date)
        print("Previous date: \(formattedDate)")
        return "\(formattedDate)"
    }
}



func checkAndPrintDate2(from timestamp: String) -> String {
    guard let timestampDouble = Double(timestamp) else {
        print("Invalid timestamp \(timestamp)")
        return "Error"
    }
    let date = Date(timeIntervalSince1970: timestampDouble / 1000)
    let today = Date()
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = "E, d MMMM yyyy"
    let calendar = Calendar.current
    let isToday = calendar.isDateInToday(date)
    if isToday {
        let formattedDate = dateFormatter.string(from: today)
        print("Today: \(formattedDate)")
        return "Today"
    } else {
        let formattedDate = dateFormatter.string(from: date)
        print("Previous date: \(formattedDate)")
        return "\(formattedDate)"
    }
}


//func atributeForamte(makeBold: [String: String], completeText: String) -> NSAttributedString {
//    let label = UILabel()
//    label.numberOfLines = 100
//    var fullText = completeText
//    var boldMappings: [String: String] = makeBold
//    let attributedString = NSMutableAttributedString(string: fullText)
//    for (placeholder, replacement) in boldMappings {
//        if let range = fullText.range(of: placeholder) {
//            fullText = fullText.replacingOccurrences(of: placeholder, with: replacement)
//        }
//    }
//    let finalAttributedString = NSMutableAttributedString(string: fullText)
//    for (_, replacement) in boldMappings {
//        let nsRange = (fullText as NSString).range(of: replacement)
//        let boldFont = UIFont.boldSystemFont(ofSize: 12)
//        finalAttributedString.addAttribute(.font, value: boldFont, range: nsRange)
//    }
//    return finalAttributedString
//}


func atributeForamte(makeBold: [String: String], completeText: String) -> NSAttributedString {
    let label = UILabel()
    label.numberOfLines = 1000
    var fullText = completeText.replacingOccurrences(of: "\\n", with: "\n") // Ensure line breaks
    
    let boldMappings: [String: String] = makeBold
    _ = NSMutableAttributedString(string: fullText)
    
    for (placeholder, replacement) in boldMappings {
        if fullText.range(of: placeholder) != nil {
            fullText = fullText.replacingOccurrences(of: placeholder, with: replacement)
        }
    }
    
    let finalAttributedString = NSMutableAttributedString(string: fullText)
    if let regularFont = UIFont(name: "Roboto-Regular", size: 13) {
        finalAttributedString.addAttribute(.font, value: regularFont, range: NSRange(location: 0, length: finalAttributedString.length))
    }
    
    for (_, replacement) in boldMappings {
        let nsRange = (fullText as NSString).range(of: replacement)
        if let boldFont = UIFont(name: "Roboto-Medium", size: 13) {
            finalAttributedString.addAttribute(.font, value: boldFont, range: nsRange)
        }
        
    }
    
    return finalAttributedString
}




func giveDateFromTimeStamp(timeStamp: String,dateFormate:String) -> String {
    let timeStampDouble = Double(timeStamp) ?? 0
    let timestamp: TimeInterval = timeStampDouble / 1000
    let date = Date(timeIntervalSince1970: timestamp)
    let dateFormatter = DateFormatter()
    dateFormatter.dateFormat = dateFormate
    let formattedDate = dateFormatter.string(from: date)
    return formattedDate
}


func resizeImage(image: UIImage, targetSize: CGSize) -> UIImage {
    let size = image.size

    let widthRatio  = targetSize.width  / size.width
    let heightRatio = targetSize.height / size.height

    // Determine the new size that maintains the aspect ratio
    var newSize: CGSize
    if(widthRatio > heightRatio) {
        newSize = CGSize(width: size.width * heightRatio, height: size.height * heightRatio)
    } else {
        newSize = CGSize(width: size.width * widthRatio, height: size.height * widthRatio)
    }

    // Resize the image
    UIGraphicsBeginImageContextWithOptions(newSize, false, 0)
    image.draw(in: CGRect(origin: .zero, size: newSize))

    let newImage = UIGraphicsGetImageFromCurrentImageContext()
    UIGraphicsEndImageContext()

    return newImage!
}


extension String {
    var html2Attributed: NSAttributedString? {
        do {
            guard let data = data(using: String.Encoding.utf8) else {
                return nil
            }
            return try NSAttributedString(data: data,
                                          options: [.documentType: NSAttributedString.DocumentType.html,
                                                    .characterEncoding: String.Encoding.utf8.rawValue],
                                          documentAttributes: nil)
        } catch {
            print("error: ", error)
            return nil
        }
    }
}


func shareURL(from viewController: UIViewController, url: URL) {
    let itemsToShare: [Any] = [url]
    let activityViewController = UIActivityViewController(activityItems: itemsToShare, applicationActivities: nil)
    activityViewController.excludedActivityTypes = [
        .addToReadingList,
        .assignToContact,
        .saveToCameraRoll
    ]
    viewController.present(activityViewController, animated: true, completion: nil)
}


extension UIViewController {
    
    func showAlert(msg:String) {
        let alert = UIAlertController(title: "Alert", message: "\(msg)", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Ok", style: .cancel))
        self.present(alert, animated: true)
    }
    
}




func createAttributedString_Live(scoreWickets: String, overs: String) -> NSAttributedString {
    let combinedString = "\(scoreWickets) \(overs)"
    let attributedString = NSMutableAttributedString(string: combinedString)

    let scoreWicketsAttributes: [NSAttributedString.Key: Any] = [
        .font: UIFont(name: "Roboto-Bold", size: 18) ?? UIFont.boldSystemFont(ofSize: 16),
        .foregroundColor: UIColor(named: "1D1E20")!
    ]

    let oversAttributes: [NSAttributedString.Key: Any] = [
        .font: UIFont(name: "Roboto-Regular", size: 18) ?? UIFont.systemFont(ofSize: 16),
        .foregroundColor: UIColor(named: "757575")!
    ]
    attributedString.addAttributes(scoreWicketsAttributes, range: (combinedString as NSString).range(of: scoreWickets))
    attributedString.addAttributes(oversAttributes, range: (combinedString as NSString).range(of: overs))
    
    return attributedString
}


func createAttributedString2_Live(scoreWickets: String, overs: String) -> NSAttributedString {
    let combinedString = "\(scoreWickets) \(overs)"
    let attributedString = NSMutableAttributedString(string: combinedString)

    let scoreWicketsAttributes: [NSAttributedString.Key: Any] = [
        .font: UIFont(name: "Roboto-Medium", size: 13) ?? UIFont.boldSystemFont(ofSize: 16),
        .foregroundColor: UIColor(named: "757575")!
    ]

    let oversAttributes: [NSAttributedString.Key: Any] = [
        .font: UIFont(name: "Roboto-Regular", size: 13) ?? UIFont.systemFont(ofSize: 16),
        .foregroundColor: UIColor(named: "757575")!
    ]
    attributedString.addAttributes(scoreWicketsAttributes, range: (combinedString as NSString).range(of: scoreWickets))
    attributedString.addAttributes(oversAttributes, range: (combinedString as NSString).range(of: overs))
    
    return attributedString
}

func createAttributedString3_Live(scoreWickets: String, overs: String) -> NSAttributedString {
    let combinedString = "\(scoreWickets) \(overs)"
    let attributedString = NSMutableAttributedString(string: combinedString)

    let scoreWicketsAttributes: [NSAttributedString.Key: Any] = [
        .font: UIFont(name: "Roboto-Medium", size: 12) ?? UIFont.boldSystemFont(ofSize: 16),
        .foregroundColor: UIColor(named: "wicket_color")!
    ]

    let oversAttributes: [NSAttributedString.Key: Any] = [
        .font: UIFont(name: "Roboto-Regular", size: 12) ?? UIFont.systemFont(ofSize: 16),
        .foregroundColor: UIColor(named: "1D1E20")!
    ]
    attributedString.addAttributes(scoreWicketsAttributes, range: (combinedString as NSString).range(of: scoreWickets))
    attributedString.addAttributes(oversAttributes, range: (combinedString as NSString).range(of: overs))
    
    return attributedString
}




func updateCommentry(commentry:String) -> String {
    
    let languageEng = true
    
    if languageEng == true {
        if "0" == commentry {
            return "zero run zero"
        } else if "1" == commentry {
            return "one run one"
        } else if "2" == commentry {
            return "two run two"
        } else if "3" == commentry {
            return "Three run three"
        } else if "4" == commentry {
            return "four run four"
        } else if "6" == commentry {
            return "six run six"
        } else if "Wicket" == commentry {
            return "Wicket gone wicket"
        } else if "Six" == commentry {
            return "six six six"
        } else if "Ball" == commentry {
            return "Bowler running"
        } else if "Four" == commentry {
            return "four run boundry"
        } else if "Over" == commentry {
            return "Over Complete"
        } else if "Bowler Stop" == commentry {
            return "Bowler stop Bowler"
        } else if "Catch Out" == commentry {
            return "Catch out "
        } else if "Wicket" == commentry {
            return "Wicket wicket wicket"
        } else if "Stump (Test)" == commentry {
            return "Stumps"
        } else if "3rd Umpire" == commentry {
            return "3rd Umpire"
        } else if "No Ball" == commentry {
            return "No Ball "
        } else if "Bolwed" == commentry {
            return "Bowled out"
        } else if "Free Hit" == commentry {
            return "Free hit "
        } else if "LBW" == commentry {
            return "L B W "
        } else if "Wide Ball" == commentry {
            return "wide ball "
        } else if "WB+1" == commentry {
            return "wide ball with one run"
        } else if "Leg Bye" == commentry {
            return "Leg bye"
        } else if "LB+1" == commentry {
            return "leg bye with one run"
        } else if "Not Out" == commentry {
            return "not out "
        } else if "Rain Start" == commentry {
            return "rain start and wait for stop"
        } else if "Rain Stop" == commentry {
            return "rain stop .. match start in sometime"
        } else if "Stump Out" == commentry {
            return "stump out "
        } else if "Bowling Review" == commentry {
            return "Bowling side review "
        } else if "NB" == commentry {
            return "No Ball"
        } else if "WB" == commentry {
            return "No Ball"
        } else if "LB" == commentry {
            return "Leg Bye"
        } else if "Stump" == commentry {
            return "Stump Out"
        } else if "Catch" == commentry {
            return "Catch Out"
        } else if "Wicket" == commentry {
            return "Stumps"
        }
        return ""
    }else{
        if "0" == commentry {
            return "Khali BALL Khali"
        } else if "1" == commentry {
            return "Single Aaya Single"
        } else if "2" == commentry {
            return "Double Aaya Double"
        } else if "3" == commentry {
            return "triple Aaya triple"
        } else if "4" == commentry {
            return "Chooukkaa Aaya Choukkaa"
        } else if "6" == commentry {
            return "Cchakka Aaya Cchakka"
        } else if "Wicket" == commentry {
            return "Wicket gya wicket"
        } else if "Six" == commentry {
            return "Chcakka Aaya Cchakka"
        } else if "Ball" == commentry {
            return "Ball Chaaloo Ball"
        } else if "Four" == commentry {
            return "Choukka Aaya Choukka"
        } else if "Over" == commentry {
            return "Over Complete"
        } else if "Bowler Stop" == commentry {
            return "Bowler rukkaa Bowler"
        } else if "Catch Out" == commentry {
            return "Catch out hua Catch out"
        } else if "Wicket" == commentry {
            return "Wicket gya wicket"
        } else if "Stump (Test)" == commentry {
            return "Stumps"
        } else if "3rd Umpire" == commentry {
            return "3rd Umpire Gya, 3rd Umpire"
        } else if "No Ball" == commentry {
            return "No Ball "
        } else if "Bolwed" == commentry {
            return "Bowled out hua Bowled out"
        } else if "Free Hit" == commentry {
            return "Free hit mila Free hit"
        } else if "LBW" == commentry {
            return "L B W out hua L B W out"
        } else if "Wide Ball" == commentry {
            return "wide ball gayee wide ball"
        } else if "WB+1" == commentry {
            return "wide ball ke sath single aaya"
        } else if "Leg Bye" == commentry {
            return "Leg byei gayee leg byei"
        } else if "LB+1" == commentry {
            return "leg bayie ke sath single aaya"
        } else if "Not Out" == commentry {
            return "not out hua not out"
        } else if "Rain Start" == commentry {
            return "barish shuru ho gayi barish rukne par match shuru hoga"
        } else if "Rain Stop" == commentry {
            return "barish ruk gayi match shuru hone wala hai"
        } else if "Stump Out" == commentry {
            return "stump out huaa stump out"
        } else if "Bowling Review" == commentry {
            return "Bowling side se review "
        } else if "NB" == commentry {
            return "No Ball gayi No ball"
        } else if "WB" == commentry {
            return "No Ball"
        } else if "LB" == commentry {
            return "Leg byei gayee leg byei"
        } else if "Stump" == commentry {
            return "stump out huaa stump out"
        } else if "Catch" == commentry {
            return "Catch Out"
        } else if "Wicket" == commentry {
            return "Wicket gya wicket"
        }
        return ""
    }
    

}


func updateRound(value:String) -> String {
    let valueArr = value.components(separatedBy: ".")
    if(valueArr.count > 1) {
        let val = Int(Double(valueArr[1]) ?? 0)
        if(val > 0) {
            return String(format: "%.2f", Double(value) ?? 0)
        }else{
            return "\(Int(Double(value) ?? 0))"
        }
    }else{
        return ""
    }
}


extension UIViewController {
    func showToastNew(message: String, duration: TimeInterval = 5.0) {
        let toastLabel = UILabel()
        toastLabel.text = message
        toastLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        toastLabel.textColor = .white
        toastLabel.backgroundColor = UIColor.black.withAlphaComponent(0.8)
        toastLabel.textAlignment = .center
        toastLabel.numberOfLines = 0
        toastLabel.alpha = 0
        toastLabel.layer.cornerRadius = 10
        toastLabel.clipsToBounds = true

        let maxWidthPercentage: CGFloat = 0.8
        let maxMessageSize = CGSize(width: self.view.frame.size.width * maxWidthPercentage, height: .greatestFiniteMagnitude)
        var expectedSize = toastLabel.sizeThatFits(maxMessageSize)
        expectedSize.width += 20
        expectedSize.height += 20

        toastLabel.frame = CGRect(x: (self.view.frame.size.width - expectedSize.width) / 2,
                                  y: self.view.frame.size.height - 150,
                                  width: expectedSize.width,
                                  height: expectedSize.height)

        self.view.addSubview(toastLabel)

        UIView.animate(withDuration: 0.5, animations: {
            toastLabel.alpha = 1
        }) { _ in
            UIView.animate(withDuration: 0.5, delay: duration, options: .curveEaseOut, animations: {
                toastLabel.alpha = 0
            }, completion: { _ in
                toastLabel.removeFromSuperview()
            })
        }
    }
}
