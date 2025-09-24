//
//  ContentView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/16/25.
//

import SwiftUI

enum TargetPage: Identifiable, View {
    case toolbar, sheet
    var id: Self { self }
    var body: some View {
        switch self {
        case .toolbar:
            ToolbarView()
        case .sheet:
            Text("Sheet")
        }
    }
}

struct ContentView: View {
    @State private var selectedPage: TargetPage?
    var body: some View {
        NavigationStack {
            ScrollView(.vertical) {
                VStack(spacing: 25) {
                    RoundedRectangle(cornerRadius: 30)
                        .fill(Color.blue.opacity(0.15))
                        .f0rame(height: 220)
                        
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
                    Text("Investing")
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
                                // Duplicate action.
                        }
                        Button("Settings", systemImage: "gear") {
                            // Delete action.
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
    ContentView()
}
