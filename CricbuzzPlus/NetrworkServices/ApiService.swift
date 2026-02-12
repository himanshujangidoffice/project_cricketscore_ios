//
//  ApiService.swift
//  CricbuzzPlus
//
//  Created by Admin on 20/07/24.
//

import Foundation
import SystemConfiguration
import UIKit

class ApiService {
    
    //MARK: Convert dictionary into JSON
    static func getPostString(params:[String:Any]) -> String {
        var data = [String]()
        for(key, value) in params
        {
            data.append(key + "=\(value)")
        }
        return data.map { String($0) }.joined(separator: "&")
    }
    
    
    //MARK: Post API with media
    static func callPostAPI_Image(url:URL,image:UIImage,imageName:String,coverName:String,coverImage:UIImage?,params:[String:Any], finish: @escaping ((status:Int, message:String, data:Data?)) -> Void) {
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = 180
        var result:(status:Int, message:String, data:Data?) = (status: 200,message: "Fail", data: nil)
        print("\n\n\n------------------------------- API Call -------------------------------\n\n\n")
        print("URL :- \(url)")
        convertDictionaryToJson(dictionary: params)
        
        if  NetworkUtils.isNetworkReachable() == true {
            guard let imageData = image.jpegData(compressionQuality: 0.5) else {
                return
            }
            let session = URLSession.shared
            let boundary = "Boundary-\(UUID().uuidString)"
            request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
            let authorizationToken = UserDefaultsManager.shared.accessToken ?? ""
            request.setValue("\(authorizationToken)", forHTTPHeaderField: "Authorization")
            print("Authorization :- \(authorizationToken)")
            var bodyData = Data()
            for (key, value) in params {
                bodyData.append("--\(boundary)\r\n".data(using: .utf8)!)
                bodyData.append("Content-Disposition: form-data; name=\"\(key)\"\r\n\r\n".data(using: .utf8)!)
                bodyData.append("\(value)\r\n".data(using: .utf8)!)
            }
             bodyData.append("--\(boundary)\r\n".data(using: .utf8)!)
             bodyData.append("Content-Disposition: form-data; name=\"\(imageName)\"; filename=\"profileImage.jpg\"\r\n".data(using: .utf8)!)
             bodyData.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
             bodyData.append(imageData)
             bodyData.append("\r\n".data(using: .utf8)!)
            if(coverImage != nil) {
                guard let coverData = coverImage?.jpegData(compressionQuality: 0.5) else {
                    return
                }
                bodyData.append("--\(boundary)\r\n".data(using: .utf8)!)
                bodyData.append("Content-Disposition: form-data; name=\"\(coverName)\"; filename=\"coverImage.jpg\"\r\n".data(using: .utf8)!)
                bodyData.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
                bodyData.append(coverData)
                bodyData.append("\r\n".data(using: .utf8)!)
            }
             bodyData.append("--\(boundary)--\r\n".data(using: .utf8)!)
             request.httpBody = bodyData
            let task = session.dataTask(with: request) { data, response, error in
                if let error = error {
                    print("API --> Error: \(error.localizedDescription)")
                    result.message = "Error: \(error.localizedDescription)"
                    result.status = 0
                    finish(result)
                    return
                }
                
                if let httpResponse = response as? HTTPURLResponse {
                    let statusCode = httpResponse.statusCode
                    print("API --> StatusCode: -",statusCode)
                    if statusCode == 200 {
                        if let dataVal = data {
                            do {
                                if let json = try JSONSerialization.jsonObject(with: dataVal, options: []) as? [String: Any] {
                                    if let jsonData = try? JSONSerialization.data(withJSONObject: json, options: .prettyPrinted),
                                       let jsonString = String(data: jsonData, encoding: .utf8) {
                                        print("Response",jsonString)
                                    }
                                    let msg = (json["message"] as? String) ?? ""
                                    if let status = json["status"] as? Bool,status == true {
                                        result.message = msg
                                        result.data = data
                                        result.status = 200
                                        finish(result)
                                    }else{
                                        result.message = msg
                                        result.data = data
                                        result.status = 0
                                        finish(result)
                                    }
                                }
                            } catch {
                                print("Error parsing JSON: \(error.localizedDescription)")
                                print("API --> Response :- \(String(describing: response))")
                                result.message = "Messages: \(error.localizedDescription)"
                                result.status = 0
                                finish(result)
                            }
                        } else {
                            result.message = "Data is nil."
                            result.status = 0
                            finish(result)
                            print("API Error - Status Code: \(statusCode)")
                        }
                    } else if statusCode == 403 {
                        UserDefaultsManager.shared.isLoggedIn = false
                        UserDefaultsManager.shared.userId = ""
                        UserDefaultsManager.shared.accessToken = ""
                        UserDefaultsManager.shared.userName = ""
                        UserDefaultsManager.shared.userProfileImage = ""
                    } else {
                        print("API --> Bad Request :- \(String(describing: response))")
                        result.message = "No Internet Connection. Please try again"
                        result.status = 0
                        finish(result)
                    }
                }
            }
            task.resume()
        }else{
            result.message = "No Internet Connection"
            result.status = 0
            finish(result)
        }
        
    }
    
    
    
    //MARK: Post API Call
    static func callPostAPI(url:URL, params:[String:Any], finish: @escaping ((status:Int, message:String, data:Data?)) -> Void) {
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = 180
        let postString = self.getPostString(params: params)
        request.httpBody = postString.data(using: .utf8)
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        let authorizationToken = UserDefaultsManager.shared.accessToken ?? ""
        request.addValue("\(authorizationToken)", forHTTPHeaderField: "Authorization")
        var result:(status:Int, message:String, data:Data?) = (status: 200,message: "Fail", data: nil)
        print("\n\n\n------------------------------- API Call -------------------------------\n\n\n")
        print("URL :- \(url)")
        print("Authorization :- \(authorizationToken)")
        convertDictionaryToJson(dictionary: params)
        if  NetworkUtils.isNetworkReachable() == true {
            let task = URLSession.shared.dataTask(with: request) { data, response, error in
                if let error = error {
                    print("API --> Error: \(error.localizedDescription)")
                    result.message = "Error: \(error.localizedDescription)"
                    result.status = 0
                    finish(result)
                    return
                }
                if let httpResponse = response as? HTTPURLResponse {
                    let statusCode = httpResponse.statusCode
                    if statusCode == 200 {
                        if let dataVal = data {
                            do {
                                if let json = try JSONSerialization.jsonObject(with: dataVal, options: []) as? [String: Any] {
                                    if let jsonData = try? JSONSerialization.data(withJSONObject: json, options: .prettyPrinted),
                                       let jsonString = String(data: jsonData, encoding: .utf8) {
                                        print("Response",jsonString)
                                    }
                                    let msg = (json["msg"] as? String) ?? ""
                                    if let status = json["status"] as? Bool,status == true {
                                        result.message = msg
                                        result.data = data
                                        result.status = 200
                                        finish(result)
                                    }else{
                                        result.message = msg
                                        result.data = data
                                        result.status = 0
                                        finish(result)
                                    }
                                }
                            } catch {
                                print("Error parsing JSON: \(error.localizedDescription)")
                                print("API --> Response :- \(String(describing: response))")
                                result.message = "Messages: \(error.localizedDescription)"
                                result.status = 0
                                finish(result)
                            }
                        } else {
                            result.message = "Data is nil."
                            result.status = 0
                            finish(result)
                            print("API Error - Status Code: \(statusCode)")
                        }
                    } else if statusCode == 403 {
                        UserDefaultsManager.shared.isLoggedIn = false
                        UserDefaultsManager.shared.userId = ""
                        UserDefaultsManager.shared.accessToken = ""
                        UserDefaultsManager.shared.userName = ""
                        UserDefaultsManager.shared.userProfileImage = ""
                    } else {
                        print("API --> Bad Request :- \(String(describing: response))")
                        result.message = "No Internet Connection. Please try again"
                        result.status = 0
                        finish(result)
                    }
                }
            }
            task.resume()
        }else{
            result.message = "No Internet Connection"
            result.status = 0
            finish(result)
        }
        
    }
    
    
    //MARK: Get API Call
    static func callGet(url:URL, finish: @escaping ((status: Int, message:String, data:Data?)) -> Void) {
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 180
        var result:(status:Int, message:String, data:Data?) = (status: 0,message: "Fail", data: nil)
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        let authorizationToken = UserDefaultsManager.shared.accessToken ?? ""
        request.addValue("\(authorizationToken)", forHTTPHeaderField: "Authorization")
        request.addValue("\(authToken)", forHTTPHeaderField: "x-auth-user")
        request.addValue("\(authTokenExp)", forHTTPHeaderField: "x-auth-token")
        
        print("\n\n\n------------------------------- API Call -------------------------------\n\n\n")
        print("API --> URL :-",url)
        print("Authorization :- \(authorizationToken)")
        print("x-auth-user: \(authToken)")
        print("x-auth-token: \(authTokenExp)")
        if  NetworkUtils.isNetworkReachable() == true {
            let task = URLSession.shared.dataTask(with: request) { data, response, error in
                if let error = error {
                    print("API --> Error :-",error.localizedDescription)
                    result.message = "Error: \(error.localizedDescription)"
                    result.status = 0
                    finish(result)
                    return
                }
                if let httpResponse = response as? HTTPURLResponse {
                    let statusCode = httpResponse.statusCode
                    print("API --> StatusCode :-",statusCode)
                    if statusCode == 200 {
                        if let dataVal = data {
                            do {
                                if let json = try JSONSerialization.jsonObject(with: dataVal, options: []) as? [String: Any] {
                                    if let jsonData = try? JSONSerialization.data(withJSONObject: json, options: .prettyPrinted),
                                       let jsonString = String(data: jsonData, encoding: .utf8) {
                                        print("API --> Response :-",jsonString)
                                    }
                                    result.message = "Success"
                                    result.data = data
                                    result.status = 200
                                    finish(result)
                                }
                            } catch {
                                print("API --> Response :-",error.localizedDescription)
                                result.message = "Messages: \(error.localizedDescription)"
                                result.status = 0
                                finish(result)
                            }
                        } else {
                            result.message = "Data is nil."
                            result.status = 0
                            finish(result)
                            print("API Error - Status Code :-",statusCode)
                        }
                    }else if statusCode == 403 {
                        UserDefaultsManager.shared.isLoggedIn = false
                        UserDefaultsManager.shared.userId = ""
                        UserDefaultsManager.shared.accessToken = ""
                        UserDefaultsManager.shared.userName = ""
                        UserDefaultsManager.shared.userProfileImage = ""
                    } else {
                        print("API --> Bad Request :-",(String(describing: response)))
                        result.message = "No Internet Connection. Please try again"
                        result.status = 0
                        finish(result)
                    }
                }
            }
            task.resume()
        }else{
            result.message = "No Internet Connection"
            result.status = 0
            finish(result)
        }
    }
    
    //MARK: Get API Call
    static func callGet_WithoutPrint(url:URL, finish: @escaping ((status: Int, message:String, data:Data?)) -> Void) {
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 180
        var result:(status:Int, message:String, data:Data?) = (status: 0,message: "Fail", data: nil)
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        let authorizationToken = UserDefaultsManager.shared.accessToken ?? ""
        request.addValue("\(authorizationToken)", forHTTPHeaderField: "Authorization")
        if  NetworkUtils.isNetworkReachable() == true {
            let task = URLSession.shared.dataTask(with: request) { data, response, error in
                if let error = error {
                    result.message = "Error: \(error.localizedDescription)"
                    result.status = 0
                    finish(result)
                    return
                }
                
                if let httpResponse = response as? HTTPURLResponse {
                    
                    let statusCode = httpResponse.statusCode
                    if statusCode == 200 {
                        if let dataVal = data {
                            do {
                                if let json = try JSONSerialization.jsonObject(with: dataVal, options: []) as? [String: Any] {
                                    print(json)
                                    if let jsonData = try? JSONSerialization.data(withJSONObject: json, options: .prettyPrinted),
                                       let jsonString = String(data: jsonData, encoding: .utf8) {
                                    }
                                    let msg = (json["message"] as? String) ?? ""
                                    if let status = json["status"] as? Bool,status == true {
                                        result.message = msg
                                        result.data = data
                                        result.status = 200
                                        finish(result)
                                    }else{
                                        result.message = msg
                                        result.data = data
                                        result.status = 0
                                        finish(result)
                                    }
                                }
                            } catch {
                                result.message = "Messages: \(error.localizedDescription)"
                                result.status = 0
                                finish(result)
                            }
                        } else {
                            result.message = "Data is nil."
                            result.status = 0
                            finish(result)
                        }
                    } else {
                        result.message = "No Internet Connection. Please try again"
                        result.status = 0
                        finish(result)
                    }
                }
            }
            task.resume()
        }else{
            result.message = "No Internet Connection"
            result.status = 0
            finish(result)
        }
    }
    
}

func convertDictionaryToJson(dictionary: [String: Any]) {
    do {
        let jsonData = try JSONSerialization.data(withJSONObject: dictionary, options: [])
        if let json = try JSONSerialization.jsonObject(with: jsonData, options: []) as? [String: Any] {
            if let jsonData = try? JSONSerialization.data(withJSONObject: json, options: .prettyPrinted),
               let jsonString = String(data: jsonData, encoding: .utf8) {
                print("Param",jsonString)
            }
        }
    } catch {
        print("Error converting dictionary to JSON: \(error.localizedDescription)")
    }
}


func convertDate(dateString: String) -> String? {
    let inputFormatter = DateFormatter()
    inputFormatter.dateFormat = "yyyy-MM-dd"

    let outputFormatter = DateFormatter()
    outputFormatter.dateFormat = "MMMM d"

    if let date = inputFormatter.date(from: dateString) {
        return outputFormatter.string(from: date)
    } else {
        return nil
    }
}


class NetworkUtils{
    
    static func isNetworkReachable() -> Bool {
        var zeroAddress = sockaddr_in(sin_len: 0, sin_family: 0, sin_port: 0, sin_addr: in_addr(s_addr: 0), sin_zero: (0, 0, 0, 0, 0, 0, 0, 0))
        zeroAddress.sin_len = UInt8(MemoryLayout.size(ofValue: zeroAddress))
        zeroAddress.sin_family = sa_family_t(AF_INET)
        
        let defaultRouteReachability = withUnsafePointer(to: &zeroAddress) {
            $0.withMemoryRebound(to: sockaddr.self, capacity: 1) {zeroSockAddress in
                SCNetworkReachabilityCreateWithAddress(nil, zeroSockAddress)
            }
        }
        var flags: SCNetworkReachabilityFlags = SCNetworkReachabilityFlags(rawValue: 0)
        if SCNetworkReachabilityGetFlags(defaultRouteReachability!, &flags) == false {
            return false
        }

        let isReachable = (flags.rawValue & UInt32(kSCNetworkFlagsReachable)) != 0
        let needsConnection = (flags.rawValue & UInt32(kSCNetworkFlagsConnectionRequired)) != 0
        let ret = (isReachable && !needsConnection)
        return ret
    }
    
}
