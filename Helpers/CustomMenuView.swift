//
//  CustomMenuView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/23/25.
//

import SwiftUI

struct CustomMenuView<Label: View, Content: View>: View {
    var style: CustomMenuStyle = .glass
    var isHapticsEnabled: Bool = true
    @ViewBuilder var label: Label
    @ViewBuilder var content: Content
    @State private var haptics: Bool = false
    @State private var isExpanded: Bool = false
    /// For zoom transistion
    @Namespace private var namespace
    var body: some View {
        Button {
            if isHapticsEnabled {
                haptics.toggle()
            }
            isExpanded.toggle()

        }label: {
            label
                .matchedTransitionSource(id: "MENUCONTENT", in: namespace)
        }
        .applyStyle(style)
        .popover(isPresented: $isExpanded) {
            content
                .presentationCompactAdaptation(.popover)
                .navigationTransition(.zoom(sourceID: "MENUCONTENT", in: namespace))
        }
        .sensoryFeedback(.selection, trigger: haptics)
    }
}

// Menu Style
enum CustomMenuStyle: String, CaseIterable {
    case glass = "Glass"
    case glassProminent = "Glass Prominent"
}


fileprivate extension View {
    @ViewBuilder
    func applyStyle(_ style: CustomMenuStyle) -> some View {
        switch style {
        case .glass:
            self.buttonStyle(.glass)
        case .glassProminent:
            self.buttonStyle(.glassProminent)
        }
    }
}

#Preview {
    ContentView()
}
