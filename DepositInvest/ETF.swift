//
//  ETF.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/25/25.
//

import Foundation

struct ETF {
    let id = UUID()
    var name: String
    var securities: [Stock: Double]
    var bond: [String: Double]
    var other: [String: Double]
}
