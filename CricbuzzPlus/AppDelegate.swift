//
//  AppDelegate.swift
//  CricbuzzPlus
//
//  Created by Admin on 15/07/24.
//

import UIKit
import IQKeyboardManager

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        CricbuzzMatchApiCall.recentMatchAPI()
        CricbuzzMatchApiCall.upcomingMatchAPI()
        CricbuzzMatchApiCall.liveMatchAPI()
        IQKeyboardManager.shared().isEnabled = true
        
        for family in UIFont.familyNames {
            print("Font family: \(family)")
            for font in UIFont.fontNames(forFamilyName: family) {
                print("    Font name: \(font)")
            }
        }
        print("Font End-----")
        return true
    }

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
    }

}

