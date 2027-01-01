import Charts
import SwiftUI

struct SalesChartView: View {
    let sales = [3, 5, 2]

    var body: some View {
        Chart {
            ForEach(sales.indices, id: \.self) { index in
                BarMark(x: .value("Day", index), y: .value("Sales", sales[index]))
            }
        }
        .frame(height: 200)
    }
}
