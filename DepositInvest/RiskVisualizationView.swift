import SwiftUI
import Charts

struct RiskVisualizationInteractiveView: View {
    @State private var stockAllocation: Double = 50.0 // 50% stocks, 50% risk-free
    
    private let mu_rf = 0.02   // risk-free return (2%)
    private let mu_stock = 0.10 // expected stock return (10%)
    private let sigma_rf = 0.0  // risk-free has no volatility
    private let sigma_stock = 0.20 // stock volatility (20%)
    private let corr = -0.1    // example correlation (for a 2-asset case)
    
    // Compute portfolio parameters based on allocation
    private var mu_p: Double {
        let w_rf = 1 - stockAllocation/100
        let w_stock = stockAllocation/100
        return w_rf * mu_rf + w_stock * mu_stock
    }
    
    private var sigma_p: Double {
        let w_rf = 1 - stockAllocation/100
        let w_stock = stockAllocation/100
        let cov = sigma_rf * sigma_stock * corr
        let var_p = pow(w_rf * sigma_rf, 2) +
                    pow(w_stock * sigma_stock, 2) +
                    2 * w_rf * w_stock * cov
        return sqrt(var_p)
    }
    
    // Normal distribution points for chart
    private var distribution: [(x: Double, y: Double)] {
        let range = stride(from: mu_p - 3*sigma_p,
                           through: mu_p + 3*sigma_p,
                           by: sigma_p/20)
        return range.map { x in
            let y = normalPDF(x: x, mean: mu_p, std: sigma_p)
            return (x, y)
        }
    }
    
    // 95% Value-at-Risk
    private var VaR_95: Double {
        mu_p - 1.96 * sigma_p
    }
    
    var body: some View {
        VStack {
            Text("Portfolio Risk Visualization (VaR)")
                .font(.headline)
                .padding(.top)
            
            // Slider for stock allocation
            VStack {
                Text("Stock Allocation: \(Int(stockAllocation))%")
                    .font(.subheadline)
                Slider(value: $stockAllocation, in: 0...100, step: 1)
                    .padding(.horizontal)
            }
            
            Chart {
                // Normal distribution curve
                ForEach(distribution, id: \.x) { point in
                    LineMark(
                        x: .value("Return", point.x),
                        y: .value("Density", point.y)
                    )
                    .foregroundStyle(.blue)
                }
                
                // Expected return marker
                RuleMark(x: .value("Expected Return", mu_p))
                    .foregroundStyle(.green)
                    .lineStyle(StrokeStyle(dash: [5]))
                    .annotation(position: .top) {
                        Text("Expected\n\(String(format: "%.2f%%", mu_p * 100))")
                            .font(.caption)
                            .foregroundStyle(.green)
                    }
                
                // 95% Worst-case marker
                RuleMark(x: .value("VaR 95%", VaR_95))
                    .foregroundStyle(.red)
                    .lineStyle(StrokeStyle(dash: [5]))
                    .annotation(position: .top) {
                        Text("95% Worst Case\n\(String(format: "%.2f%%", VaR_95 * 100))")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
            }.chartYScale(domain: -0...6)
                .chartXScale(domain: -0.7...0.7)
            .frame(height: 300)
            .padding()
        }
    }
    
    // Normal PDF function
    private func normalPDF(x: Double, mean: Double, std: Double) -> Double {
        guard std > 0 else { return 0 }
        let coeff = 1.0 / (std * sqrt(2 * .pi))
        let exponent = -pow(x - mean, 2) / (2 * pow(std, 2))
        return coeff * exp(exponent)
    }
}

struct RiskVisualizationInteractiveView_Previews: PreviewProvider {
    static var previews: some View {
        RiskVisualizationInteractiveView()
    }
}
