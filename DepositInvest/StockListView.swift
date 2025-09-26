//
//  StockListView.swift
//  DepositInvest
//
//  Created by Santiago Jaramillo Franzoni on 9/23/25.
//

import Charts
import SwiftUI


let ETFs = [
    "VOO": ETF(
        name: "VOO",
        securities: [
            Stock.init(security: "APPL", price: 150.00): 250.0,
            Stock.init(security: "MSFT", price: 200.0): 120
        ],
        bond: ["U.S. Treasury bond": 235.0],
        other: ["Real Estate Investment Trust": 235.0]
    ),
    "QQQ": ETF(
        name: "QQQ",
        securities: [
            Stock(security: "AAPL", price: 150.0): 300.0,
            Stock(security: "AMZN", price: 130.0): 180.0,
            Stock(security: "GOOGL", price: 125.0): 220.0
        ],
        bond: ["Corporate Bond Index": 100.0],
        other: ["Tech Growth Fund": 150.0]
    ),
    "SPY": ETF(
        name: "SPY",
        securities: [
            Stock(security: "TSLA", price: 220.0): 200.0,
            Stock(security: "META", price: 280.0): 140.0,
            Stock(security: "JPM", price: 150.0): 160.0
        ],
        bond: ["U.S. Treasury bond": 180.0, "Municipal Bond": 90.0],
        other: ["Commodity Index": 120.0]
    )
]


struct StockListView: View {
    @Environment(\.dismiss) var dismiss
    
    @StateObject
    var viewModel = StockListViewModel()
    
    @State private var selectedETF = "VOO"

    var chartData: ETF {
        ETFs[selectedETF] ??
        ETF(
            name: "VOO",
            securities: [
                Stock.init(security: "APPL", price: 150.00): 250.0,
                Stock.init(security: "MSFT", price: 200.0): 120
            ],
            bond: ["U.S. Treasury bond": 235.0],
            other: ["Real Estate Investment Trust": 235.0]
        )
    }
    
    var body: some View {
        NavigationStack {
            Picker("ETF", selection: $selectedETF.animation(.interpolatingSpring)) {
                Text("VOO").tag("VOO")
                Text("QQQ").tag("QQQ")
                Text("SPY").tag("SPY")
            }
            .pickerStyle(.segmented)
            Chart{
                
                ForEach(Array(chartData.securities.keys), id: \.self) { stock in
                    BarMark(
                        x: .value("Security", stock.security),
                        y: .value("Weight", chartData.securities[stock] ?? 0)
                    )
                }

            }.chartYScale(domain: 0...350)
            .padding()
            List($viewModel.stocks) { $stock in
                HStack {
                    Image(systemName: stock.isClicked
                          ? "checkmark.circle.fill"
                          : "circle")
                        .imageScale(.large)
                        .tint(.black)
                        .onTapGesture {
                            stock.isClicked.toggle()
                        }
                    Text(stock.security).font(.title2)
                    Spacer()
                    Text("$\(stock.price, specifier: "%.2f")").font(Font.title.bold())
                }
            }.toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done", systemImage: "checkmark") {
                        dismiss()
                    }
                }
            }
        }
        
    }
}

#Preview {
    StockListView()
}
