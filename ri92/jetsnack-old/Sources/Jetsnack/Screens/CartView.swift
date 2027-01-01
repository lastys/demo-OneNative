import SwiftUI

struct CartView: View {
    // ONENATIVE-REVIEW (confidence: low): Local delegate `val orderLines by viewModel.orderLines.collectAsStateWithLifecycle()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `orderLines` are at least declared; replace its type and add the real delegate logic manually.
    var orderLines: Any?
    var onSnackClick: (Int64, String) -> ()
    // ONENATIVE-REVIEW (confidence: low): Parameter `viewModel: CartViewModel = viewModel(factory = CartViewModel.provideFactory())` was not translated as a real binding — `viewModel()` is a DI-resolved ViewModel reference, not a bindable value; a placeholder property was declared below so this screen's existing references to `viewModel` are at least declared — replace its type with the real ViewModel class and model it manually as @StateObject (if this screen owns its lifecycle) or @EnvironmentObject (if injected from an ancestor) instead.
    var viewModel: Any?

    var body: some View {
        let inspiredByCart = SnackRepo.getInspiredByCart()
        CartWithOrderLinesView(orderLines: orderLines, removeSnack: viewModel.removeSnack, increaseItemCount: viewModel.increaseSnackCount, decreaseItemCount: viewModel.decreaseSnackCount, inspiredByCart: inspiredByCart, onSnackClick: onSnackClick)
    }
}
