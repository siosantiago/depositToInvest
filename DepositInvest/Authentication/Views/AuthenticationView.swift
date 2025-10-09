//
//  SignInUIView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 10/7/25.
//

/// TODO: The views should be presentend in a way that
/// it provides information about the app, can seamleasly go from
/// one to the other create the most simple onboarding
/// https://decode.agency/article/app-screens-design/

import SwiftUI

enum TargetSignInUIPage: Identifiable, View {
    case signUpView, signInView
    var id: Self { self }
    var body: some View {
        switch self {
        case .signUpView:
            SignUpView()
        case .signInView:
            SignInView()
        }
    
    }
}

struct AuthenticationView: View {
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
                    targetPage = .signInView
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

struct SignInView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(AuthViewModel.self) private var authModel
    
    var body: some View {
        NavigationStack {
            VStack {
                TextField("Email", text: Bindable(authModel).email).padding()
                
                SecureField("Password", text: Bindable(authModel).password).padding()
                Button {
                    authenticate()
                } label:{
                    Text("Log In")
                        .frame(width: 300, height: 100)
                        
                }
                .buttonBorderShape(.roundedRectangle)
                .buttonStyle(.borderedProminent)
                .tint(.green)
            }.padding()
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel", systemImage: "chevron.backward", action: {
                            dismiss()
                        })
                    }
                }.toolbarVisibility(.visible, for: .navigationBar)
        }
    }
    
    func authenticate() {
        Task {
            do {
                try await authModel.signIn()
                print("Finish running sign in for model")
            } catch {
                print(error.localizedDescription)
            }
        }
    }
}




#Preview {
    AuthenticationView()
}
