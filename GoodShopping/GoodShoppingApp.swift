//
//  GoodShoppingApp.swift
//  GoodShopping
//
//  Created by Shoichiro Kita on 2025/02/27.
//

import SwiftUI
import GoogleMobileAds
import SwiftData

class AppDelegate: UIResponder, UIApplicationDelegate {
    
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        MobileAds.shared.start(completionHandler: nil)
        
        return true
    }
}

@main
struct GoodShoppingApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: History.self)
    }
}
