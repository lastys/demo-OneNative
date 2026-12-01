import SwiftUI

enum ShopViewRoute: Hashable {
    case order(orderId: String)
    case item(id: String)
}

struct ShopView: View {
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 16) {
                HStack {
                    Text("Featured today")
                        .font(.display(19))
                    Spacer()
                }

                HStack {
                    Text("Share a link to any book or order — opening it brings you straight here.")
                        .font(.subheadline)
                        .foregroundStyle(Color.inkSoft)
                    Spacer()
                }

                Button {
                    path.append(ShopViewRoute.item(id: "5"))
                } label: {
                    HStack {
                        Image(systemName: "book.closed")
                            .foregroundStyle(Color.dangerRed)
                        Text("The Left Hand of Darkness")
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundStyle(Color.inkFaint)
                    }
                    .padding()
                    .background(Color.surfaceCard, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .shadow(color: .black.opacity(0.06), radius: 10, y: 3)
                }
                .buttonStyle(.plain)

                Button {
                    path.append(ShopViewRoute.order(orderId: "42"))
                } label: {
                    HStack(spacing: 10) {
                        Image(systemName: "link")
                            .font(.footnote.weight(.semibold))
                        Text("Simulate opening shop://order/42")
                            .font(.system(size: 13.5, design: .monospaced))
                        Spacer()
                    }
                    .foregroundStyle(Color.accentColor)
                    .padding(13)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(Color.inkFaint, style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
                    )
                }
                .buttonStyle(.plain)

                Spacer()
            }
            .padding()
            .background(Color.paper)
            .navigationTitle("Shop")
            .navigationBarTitleDisplayMode(.inline)
            .withCloseButton()
        }
        .navigationDestination(for: ShopViewRoute.self) { route in
            switch route {
            case .order(let orderId):
                VStack(spacing: 8) {
                    HStack {
                        Text("Order \(orderId)")
                            .font(.display(20, weight: .bold))
                        Spacer()
                    }
                    HStack {
                        Text("Opened from a shared link.")
                            .font(.subheadline)
                            .foregroundColor(Color.inkSoft)
                        Spacer()
                    }
                    Spacer()
                }
                .padding()
                .background(Color.paper)
                .navigationTitle("Order")
                .navigationBarTitleDisplayMode(.inline)
            case .item(let id):
                VStack(spacing: 8) {
                    HStack {
                        Text("Item #\(id)")
                            .font(.display(20, weight: .bold))
                        Spacer()
                    }
                    HStack {
                        Text("The Left Hand of Darkness — $14.99")
                            .font(.subheadline)
                            .foregroundColor(Color.inkSoft)
                        Spacer()
                    }
                    Spacer()
                }
                .padding()
                .background(Color.paper)
                .navigationTitle("Item")
                .navigationBarTitleDisplayMode(.inline)
            }
        }
        .onOpenURL { url in
            if url.scheme == "shop", url.host == "order",
               let id = url.pathComponents.last {
                path.append(ShopViewRoute.order(orderId: id))
            }
            if url.scheme == "shop", url.host == "item",
               let id = URLComponents(url: url, resolvingAgainstBaseURL: false)?
                   .queryItems?.first(where: { $0.name == "id" })?.value {
                path.append(ShopViewRoute.item(id: id))
            }
        }
    }
}
