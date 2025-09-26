//
//  Stock.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/23/25.
//

import Foundation

struct Stock: Identifiable, Hashable {
    let id = UUID()
    var security: String
    var price: Double
    var isClicked = false
}

extension Stock {
    static let stocks = [
        Stock(security: "AAPL", price: 150.00),
        Stock(security: "MSFT", price: 250.00),
        Stock(security: "FB", price: 300.00),
        Stock(security: "AMZN", price: 400.00)
    ]
}
