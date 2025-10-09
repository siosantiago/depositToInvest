//
//  RascacielosMainUIView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 10/8/25.
//

import SwiftUI

struct RascacielosMainUIView: View {
    
    enum Page: Identifiable {
            case toolbar, sheet, view, signInUIView, settings
            var id: Self { self }
    }
    
    @State private var selectedPage: Page?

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
                                selectedPage = .toolbar
                            }
                            Button("Profile", systemImage: "person") {
                                selectedPage = .sheet
                            }
                            Button("Stocks", systemImage: "chart.line.uptrend.xyaxis") {
                                selectedPage = .view
                            }
                            Button("Settings", systemImage: "gear") {
                                selectedPage = .settings
                            }
                            Button("Sign in", systemImage: "key") {
                                selectedPage = .signInUIView
                            }
                        
                    } label: {
                        Image(systemName: "line.3.horizontal")
                    }
                    
                }
            }
            .navigationDestination(item: $selectedPage) {
                page in
                switch page {
                case .toolbar:
                    ToolbarView()
                case .sheet:
                    QuestionaireListView()
                case .view:
                    StockListView()
                case .signInUIView:
                    AuthenticationView()
                case .settings:
                    SettingsView()
                }
            }
        }
    }
}

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "gearshape.fill")
                .font(.system(size: 80))
                .symbolRenderingMode(.palette)
                .foregroundStyle(.white, .gray)
                .padding()

            Text("Settings")
                .font(.largeTitle.bold())

            Button("Done") {
                dismiss()
            }
            .buttonStyle(.borderedProminent)
            .tint(.green)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGray6))
        .ignoresSafeArea()
    }
}

#Preview {
    RascacielosMainUIView()
}
