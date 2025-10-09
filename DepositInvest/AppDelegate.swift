//
//  AppDelegate.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 10/7/25.
//

/// Add this if the FirebaseApp.configure or anything else in
/// the AppDelegate become to slow
/// https://holyswift.app/animated-launch-screen-in-swiftui/

import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}
