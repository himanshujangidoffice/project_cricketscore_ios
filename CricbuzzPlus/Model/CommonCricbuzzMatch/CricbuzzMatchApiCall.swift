//
//  CricbuzzMatchApiCall.swift
//  CricbuzzPlus
//
//  Created by Himanshu Jangid on 07/09/24.
//

import Foundation


class CricbuzzMatchApiCall {
    
    static private(set) var live_MatchURL = "\(baseUrl)/matches/live/"
    static private(set) var upcoming_MatchURL = "\(baseUrl)/matches/upcoming/"
    static private(set) var recent_MatchURL = "\(baseUrl)/matches/recent/"
    
    static var upcomingTabListModel_Cricbuzz: UpcomingTabListModel_Cricbuzz?
    static var liveTabListModel_Cricbuzz: LiveTabListModel_Cricbuzz?
    static var recentTabListModel_Cricbuzz: RecentTabListModel_Cricbuzz?
        
    
    static func recentMatchAPI() {
        let urlStr = recent_MatchURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.recentTabListModel_Cricbuzz = try! JSONDecoder().decode(RecentTabListModel_Cricbuzz.self, from: data!)
                }catch{
                    DispatchQueue.main.async {
                        print("\(error)")
                    }
                }
            }
        }
    }
    
    static func upcomingMatchAPI() {
        let urlStr = upcoming_MatchURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.upcomingTabListModel_Cricbuzz = try! JSONDecoder().decode(UpcomingTabListModel_Cricbuzz.self, from: data!)
                }catch{
                    DispatchQueue.main.async {
                        print("\(error)")
                    }
                }
            }
        }
    }
    
    static func liveMatchAPI() {
        let urlStr = live_MatchURL
        guard let url = URL(string: urlStr.replacingOccurrences(of: " ", with: "%20")) else {
            return
        }
        ApiService.callGet(url: url) { (status: Int, message: String, data: Data?) in
            if status == 200 {
                do{
                    self.liveTabListModel_Cricbuzz = try! JSONDecoder().decode(LiveTabListModel_Cricbuzz.self, from: data!)
                }catch{
                    DispatchQueue.main.async {
                        print("\(error)")
                    }
                }
            }
        }
    }
}
