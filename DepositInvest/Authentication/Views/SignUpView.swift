//
//  SignUpView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 10/7/25.
//

import SwiftUI

enum TargetSignUpPage: Identifiable, View {
    case emailSignUpView
    var id: Self { self }
    var body: some View {
        switch self {
        case .emailSignUpView:
            EmailSignUpView()
        }
    
    }
}

struct SignUpView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedPage: TargetSignUpPage?
    @Environment(AuthViewModel.self) private var authViewModel
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Sign Up").font(Font.largeTitle)
                Spacer().frame(height: 300)
                Button {
                    
                } label:{
                    Text("Google Sign Up")
                        .frame(width: 300, height: 100)
                }
                .buttonBorderShape(.roundedRectangle)
                .buttonStyle(.borderedProminent)
                .tint(.green)
                Button {
                    selectedPage = .emailSignUpView
                } label:{
                  Text("Sign up with Email")
                        .frame(width: 300, height: 100)
                }
                .buttonBorderShape(.roundedRectangle)
                .buttonStyle(.borderedProminent)
            }.toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", systemImage: "chevron.backward") {
                        dismiss()
                    }
                }
            }
        }.fullScreenCover(item: $selectedPage) {
            presentedView in presentedView
        }
        
    }
}


struct EmailSignUpView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(AuthViewModel.self) private var authViewModel
    
    @State private var isSignUp = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Button {
                    signOut()
                    if authViewModel.authState == .notAuthenticated {
                            dismiss()
                    }
                } label: {
                    Text("Sign out")
                }
                TextField("Email", text: Bindable(authViewModel).email)
                
                SecureField("Password", text: Bindable(authViewModel).password)
                Button {
                    authenticate()
                } label:{
                    Text("Google Sign Up")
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
    
    func signOut() {
        do {
            try authViewModel.signOut()
        }catch {
            print(error.localizedDescription)
        }
    }
    
    func authenticate() {
        Task {
            do {
                try await authViewModel.signUp()
                print("Finish running sign up for model")
            }catch {
                print(error.localizedDescription)
            }
        }
    }
}

#Preview {
    SignUpView()
}
