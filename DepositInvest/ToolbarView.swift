//
//  ToolbarView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/16/25.
//

import SwiftUI

struct ToolbarView: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationStack {
            Text("Here show how the money is going")
                .navigationTitle("Granular View")
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Done", systemImage: "checkmark") {
                            dismiss()
                        }
                    }
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel", systemImage: "xmark") {
                            dismiss()
                        }
                    }
                }
        }
    }
}

#Preview {
    ToolbarView()
}
