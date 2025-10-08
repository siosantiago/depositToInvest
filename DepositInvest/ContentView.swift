//
//  ContentView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/16/25.
//

// TODO: Every view that opens should try to follow this
// https://developer.apple.com/videos/play/wwdc2024/10145/


import SwiftUI
import FirebaseCore

struct ContentView: View {
    @Environment(AuthViewModel.self) private var authViewModel
    
    var body: some View {
        Group {
            switch authViewModel.authState {
            case .undefined:
                ProgressView()
            case .authenticated:
                RascacielosMainUIView()
            case .notAuthenticated:
                SignInUIView()
            }
        }
    }
}

#Preview {
    ContentView()
}
