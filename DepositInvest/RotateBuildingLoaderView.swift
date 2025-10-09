//
//  RotateBuildingLoaderView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 10/8/25.
//

import SwiftUI

struct RotateBuildingLoaderView: ProgressViewStyle {
    @State private var animate = false
    func makeBody(configuration: Configuration) -> some View {
        Image(systemName: "building.2.crop.circle.fill")
            .resizable()
            .frame(width: 128, height: 128,  alignment: .center)
            .symbolEffect(.rotate.byLayer, options: .repeat(.periodic(delay: 0.5)), isActive: animate)
            .onAppear {
                animate.toggle()
            }
    }
}
