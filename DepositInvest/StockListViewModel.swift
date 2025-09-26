//
//  StockListViewModel.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/24/25.
//

import Foundation
internal import Combine

class StockListViewModel: ObservableObject {
    
    @Published
    var stocks = Stock.stocks

    
    
    init() {
    }
    
    func addStocks(_ security: String,_ price: Double) {
        stocks.append(Stock(security: security, price: price))
    }

    
}
