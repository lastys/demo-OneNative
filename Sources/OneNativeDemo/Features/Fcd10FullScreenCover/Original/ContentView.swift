import SwiftUI

enum Demo: String, Identifiable, CaseIterable {
    case stack = "Your Account"
    case back = "Track Your Order"
    case legacy = "About OneNative"
    case byValue = "Browse the Catalog"
    case tabs = "Discover"
    case split = "Messages"
    case deepLinkSwift = "Shareable Links"
    case router = "Order Alerts"

    var id: String { rawValue }

    var subtitle: String {
        switch self {
        case .stack: return "Profile, preferences, and settings"
        case .back: return "Follow an order from confirmed to delivered"
        case .legacy: return "Our story, and how we can help"
        case .byValue: return "New arrivals, staff picks, and more"
        case .tabs: return "Browse featured picks or search the shelves"
        case .split: return "Order updates and notes from our team"
        case .deepLinkSwift: return "Open a book or order from a shared link"
        case .router: return "Tap a notification and we'll bring you right here"
        }
    }

}

struct ContentView: View {
    @State private var selectedDemo: Demo?

    var body: some View {
        NavigationStack {
            List {
                Section("Shop") {
                    row(Demo.byValue)
                    row(Demo.back)
                }

                Section("Explore") {
                    row(Demo.tabs)
                    row(Demo.split)
                }

                Section("You") {
                    row(Demo.stack)
                }

                Section("Stay Connected") {
                    row(Demo.deepLinkSwift)
                    row(Demo.router)
                }

                Section("Support") {
                    row(Demo.legacy)
                }
            }
            .navigationTitle("OneNative")
        }
        .fullScreenCover(item: $selectedDemo) { demo in
            demoView(for: demo)
        }
    }

    @ViewBuilder
    private func row(_ demo: Demo) -> some View {
        Button {
            selectedDemo = demo
        } label: {
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(demo.rawValue)
                        .font(.body)
                    Text(demo.subtitle)
                        .font(.footnote)
                        .foregroundStyle(Color.inkSoft)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(Color.inkFaint)
                    .font(.footnote)
            }
            .padding()
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private func demoView(for demo: Demo) -> some View {
        switch demo {
        case .stack:
            StackView()
        case .back:
            DeepBackHomeView()
        case .legacy:
            LegacyLinkView()
        case .byValue:
            CatalogView()
        case .tabs:
            TabsView()
        case .split:
            MailView()
        case .deepLinkSwift:
            ShopView()
        case .router:
            RouterView()
        }
    }
}
