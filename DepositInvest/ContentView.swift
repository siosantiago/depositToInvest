//
//  ContentView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/16/25.
//

// TODO: Every view that opens should try to follow this
// https://developer.apple.com/videos/play/wwdc2024/10145/
// TODO: Categories by sections and subviews, and get the subviews from other areas so you dont have to much of an haszle, things moved to Rascacielos Main view should follow this too
// https://developer.apple.com/videos/play/wwdc2024/10146/



import SwiftUI
import FirebaseCore

struct ContentView: View {
    @Environment(AuthViewModel.self) private var authViewModel
    
    var body: some View {
        Group {
            switch authViewModel.authState {
            case .undefined:
                ProgressView().progressViewStyle(RotateBuildingLoaderView()).transition(AnyTransition.opacity.animation(.easeIn))
            case .authenticated:
                RascacielosMainUIView()
            case .notAuthenticated:
                AuthenticationView()
            }
        }
    }
}

#Preview {
    ContentView()
}
