//
//  AuthViewModel.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 10/7/25.
//


import SwiftUI
import FirebaseAuth

enum AuthState {
    case undefined, authenticated, notAuthenticated
}

@Observable
class AuthViewModel {
    
    var password = ""
    var email = ""
    
    var authState: AuthState = .undefined
    
    
    func listenToAuthChanges() {
        _ = Auth.auth().addStateDidChangeListener { (auth, user) in
            self.authState = user != nil ? .authenticated : .notAuthenticated
        }
    }
    
    func signUp() async throws {
        _ = try await Auth.auth().createUser(withEmail: email, password: password)
    }
    
    func signIn() async throws {
        _ = try await Auth.auth().signIn(withEmail: email, password: password)
    }
    
    func signOut() throws {
        try Auth.auth().signOut()
    }
    
    
}
