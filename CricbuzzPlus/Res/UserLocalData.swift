//
//  UserLocalData.swift
//  CricbuzzPlus
//
//  Created by Admin on 20/07/24.
//

import Foundation

class UserDefaultsManager {
    static let shared = UserDefaultsManager()
    private let userDefaults = UserDefaults.standard
    
    private init() {}
    
    // MARK: - User Defaults Keys
    
    private enum UserDefaultsKey: String {
        case userProfileImage
        case userName
        case userEmail
        
        case firstPrize
        case secondPrize
        case thirdPrize
        case fourthPrize
        case referAmount
        case whatsappNumber
        case telegram
        
        case accessToken
        case isCreatorStatus
        case userId
        case isLoggedIn
        case isSocialLoggedIn
        case allNotificationCount
        case invitationCount
        case messageCount
        case todayplansCount
        case aboutUs
        case termsCondition
        case privacyPolicy
    }
    
    // MARK: - Accessor Methods
    
    var allNotificationCount: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.allNotificationCount.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.allNotificationCount.rawValue)
        }
    }
    
    var invitationCount: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.invitationCount.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.invitationCount.rawValue)
        }
    }
    
    var messageCount: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.messageCount.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.messageCount.rawValue)
        }
    }
    
    var todayplansCount: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.todayplansCount.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.todayplansCount.rawValue)
        }
    }
    
    var aboutUs: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.aboutUs.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.aboutUs.rawValue)
        }
    }
    
    var termsCondition: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.termsCondition.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.termsCondition.rawValue)
        }
    }
    
    
    var privacyPolicy: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.privacyPolicy.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.privacyPolicy.rawValue)
        }
    }
    
    var userProfileImage: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.userProfileImage.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.userProfileImage.rawValue)
        }
    }
    
    var isCreatorStatus: Int? {
        get {
            return userDefaults.integer(forKey: UserDefaultsKey.isCreatorStatus.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.isCreatorStatus.rawValue)
        }
    }
    
    var userName: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.userName.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.userName.rawValue)
        }
    }
    
    var userEmail: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.userEmail.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.userEmail.rawValue)
        }
    }
    
    var whatsappNumber: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.whatsappNumber.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.whatsappNumber.rawValue)
        }
    }
    
    var telegramId: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.telegram.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.telegram.rawValue)
        }
    }
    
    var firstPrize: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.firstPrize.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.firstPrize.rawValue)
        }
    }
    
    var secondPrize: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.secondPrize.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.secondPrize.rawValue)
        }
    }
    
    var thirdPrize: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.thirdPrize.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.thirdPrize.rawValue)
        }
    }
    
    var fourthPrize: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.fourthPrize.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.fourthPrize.rawValue)
        }
    }
    
    var referAmount: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.referAmount.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.referAmount.rawValue)
        }
    }
    
    var accessToken: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.accessToken.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.accessToken.rawValue)
        }
    }
    
    var isSocialLoggedIn: Bool {
        get {
            return userDefaults.bool(forKey: UserDefaultsKey.isSocialLoggedIn.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.isSocialLoggedIn.rawValue)
        }
    }
    
    
    var userId: String? {
        get {
            return userDefaults.string(forKey: UserDefaultsKey.userId.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.userId.rawValue)
        }
    }
    
    var isLoggedIn: Bool {
        get {
            return userDefaults.bool(forKey: UserDefaultsKey.isLoggedIn.rawValue)
        }
        set {
            userDefaults.set(newValue, forKey: UserDefaultsKey.isLoggedIn.rawValue)
        }
    }
    
    // MARK: - Additional Helper Methods
    func clearUserDefaults() {
        if let appDomain = Bundle.main.bundleIdentifier {
            userDefaults.removePersistentDomain(forName: appDomain)
            userDefaults.synchronize()
        }
    }
}
