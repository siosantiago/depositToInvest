//
//  SignInUIView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 10/7/25.
//

import SwiftUI

enum TargetSignInUIPage: Identifiable, View {
    case signUpView
    var id: Self { self }
    var body: some View {
        switch self {
        case .signUpView:
            SignUpView()
        }
    
    }
}

struct SignInUIView: View {
    @Environment(\.dismiss) var dismiss
    @State private var targetPage: TargetSignInUIPage?
    @Environment(AuthViewModel.self) private var authModel
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .center, spacing: 10) {
                Text("Welcome to Rascacielos").frame(alignment: .center).font(.largeTitle).padding(100)
                Spacer()
                Button {
                    targetPage = .signUpView
                } label: {
                    Text("Sign Up")
                        .font(.headline.bold())
                        .frame(width: 300,height: 100)
                }.buttonBorderShape(.roundedRectangle(radius: 10))
                    .buttonStyle(.borderedProminent)
                    .tint(.cyan)
                
                Button {
                    
                } label: {
                    Text("Log In")
                        .font(.headline.bold())
                        
                        .frame(width: 300,height: 100)
                }.buttonBorderShape(.roundedRectangle(radius: 10))
                    .buttonStyle(.bordered)
                    .tint(.cyan)
                Spacer()
                    .frame(height: 20)
            }.fullScreenCover(item: $targetPage) {
                presentedView in presentedView
            }
        }
    }
}




#Preview {
    SignInUIView()
}
