//
//  RascacielosMainUIView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 10/8/25.
//

import SwiftUI

enum TargetPage: Identifiable, View {
    case toolbar, sheet, view, signInUIView
    var id: Self { self }
    var body: some View {
        switch self {
        case .toolbar:
            ToolbarView()
        case .sheet:
            QuestionaireListView()
        case .view:
            StockListView()
        case .signInUIView:
            SignInUIView()
        }
    
        
    
    }
}


struct RascacielosMainUIView: View {
    @State private var selectedPage: TargetPage?

    var body: some View {
        NavigationStack {
            ScrollView(.vertical) {
                VStack(spacing: 25) {
                    RoundedRectangle(cornerRadius: 30)
                        .fill(Color.blue.opacity(0.15))
                        .frame(height: 220)
                    
                }
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Transaction history")
                            .font(.title3)
                            .fontWeight(.medium)
                        Text("Sept 11, 2025 - October 10, 2025")
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }.frame(maxWidth: .infinity, alignment: .leading)
                    
                    CustomMenuView(style: .glass) {
                        Image(systemName: "line.3.horizontal")
                            .font(.title3)
                            .frame(width: 40, height: 30)
                    }content: {
                        Button("Menu") {
                            selectedPage = .toolbar
                        }
                        Text("Settings")
                    }
                    
                }
            }.padding(.horizontal)
            VStack {
                Button("Presentation") {
                    selectedPage = .toolbar
                }
                .tint(.green)
                Button("Add deposit") {
                    selectedPage = .sheet
                }
                .tint(.purple)
            }
            .buttonStyle(.borderedProminent)
            .toolbar {
                ToolbarItem(placement: .title) {
                    Text("Rascacielos")
                        .font(.title)
                        .bold()
                }
                ToolbarItem(placement: .confirmationAction) {
                    Menu {
                        Button("Home", systemImage: "house") {
                            // Rename action.
                            selectedPage = .toolbar
                        }
                        Button("Profile", systemImage: "person") {
                            selectedPage = .sheet
                        }
                        Button("Stocks", systemImage: "chart.line.uptrend.xyaxis") {
                            selectedPage = .view
                        }
                        Button("Settings", systemImage: "gear") {
                            // Delete action.
                            
                        }
                        Button("Sign in", systemImage: "key") {
                            selectedPage = .signInUIView
                        }
                        
                    } label: {
                        Image(systemName: "line.3.horizontal")
                    }
                    
                }
            }
            .fullScreenCover(item: $selectedPage) {
                presentedView in presentedView
            }
        }
    }
}

#Preview {
    RascacielosMainUIView()
}
