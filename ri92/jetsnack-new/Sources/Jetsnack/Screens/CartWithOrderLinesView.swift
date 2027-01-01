import SwiftUI

struct CartWithOrderLinesView: View {
    var orderLines: [OrderLine]
    var removeSnack: (Int64) -> ()
    var increaseItemCount: (Int64) -> ()
    var decreaseItemCount: (Int64) -> ()
    var inspiredByCart: SnackCollection
    var onSnackClick: (Int64, String) -> ()

    var body: some View {
        JetsnackSurface {
            ZStack(alignment: .topLeading) {
                CartContent(orderLines: orderLines, removeSnack: removeSnack, increaseItemCount: increaseItemCount, decreaseItemCount: decreaseItemCount, inspiredByCart: inspiredByCart, onSnackClick: onSnackClick)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                DestinationBarView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                CheckoutBar()
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
