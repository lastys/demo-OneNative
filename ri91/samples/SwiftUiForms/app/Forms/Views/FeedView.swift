import SwiftUI

struct FeedView: View {
    struct Token: Identifiable {
        let id: String
    }

    @StateObject private var viewModel = FeedModel()

    var body: some View {
        List(viewModel.rows, id: \.self) {
            Text($0)
        }
        .searchable(text: $viewModel.query, tokens: .constant([Token]())) { token in
            Text(token.id)
        }
        .refreshable {
            await viewModel.load()
        }
        .task(id: viewModel.query) {
            await viewModel.load()
        }
        .alert("Error", isPresented: $viewModel.failed, presenting: viewModel.message) { _ in
            Button("OK") {}
        } message: { message in
            Text(message)
        }
    }
}
