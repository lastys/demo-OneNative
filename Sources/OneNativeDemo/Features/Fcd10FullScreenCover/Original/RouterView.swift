import SwiftUI

class ShopRouter: ObservableObject {
    @Published var lastHandledURL: String = ""

    func handle(_ url: URL) {
        lastHandledURL = url.absoluteString
    }
}

struct RouterView: View {
    @StateObject private var router = ShopRouter()

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text("Order Alerts")
                                .font(.display(20, weight: .bold))
                            Spacer()
                        }
                        HStack {
                            Text("Whenever an order-update link is opened, we'll show it here.")
                                .font(.subheadline)
                                .foregroundStyle(Color.inkSoft)
                            Spacer()
                        }
                    }
                    Spacer()
                }

                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 6) {
                            Image(systemName: "bell.badge")
                            Text("Last alert received")
                            Spacer()
                        }
                        .font(.footnote)
                        .foregroundStyle(Color.inkSoft)

                        HStack {
                            Text(router.lastHandledURL.isEmpty ? "No alerts yet" : router.lastHandledURL)
                                .font(.system(.body, design: .monospaced))
                                .foregroundStyle(router.lastHandledURL.isEmpty ? Color.inkSoft : Color.dangerRed)
                            Spacer()
                        }
                    }
                    Spacer()
                }
                .padding()
                .background(Color.surfaceCard, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .shadow(color: .black.opacity(0.06), radius: 10, y: 3)

                Button("Simulate opening shop://order/42") {
                    if let url = URL(string: "shop://order/42") {
                        router.handle(url)
                    }
                }
                .buttonStyle(FilledButtonStyle())

                Spacer()
            }
            .padding()
            .background(Color.paper)
            .navigationTitle("Alerts")
            .navigationBarTitleDisplayMode(.inline)
            .withCloseButton()
        }
        .onOpenURL { url in
            router.handle(url)
        }
    }
}
