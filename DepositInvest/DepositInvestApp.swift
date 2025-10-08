//
//  DepositInvestApp.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/16/25.
//

import SwiftUI
import FirebaseCore


@main
struct DepositInvestApp: App {
    // register app delegate for Firebase setup
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    @State private var authViewModel = AuthViewModel()
    
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(authViewModel)
                .onAppear { authViewModel.listenToAuthChanges()
                }
        }
    }
}
