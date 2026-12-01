import SwiftUI

enum HomeRoute: Hashable {
    case detail
}

enum SearchRoute: Hashable {
    case result
}

struct TabsView: View {
    var body: some View {
        TabView {
            NavigationStack {
                List {
                    Section("Featured") {
                        NavigationLink(value: HomeRoute.detail) {
                            HStack(alignment: .top, spacing: 12) {
                                Image(systemName: "sparkles")
                                    .foregroundStyle(Color.accentColor)
                                VStack(alignment: .leading, spacing: 2) {
                                    HStack {
                                        Text("Staff pick of the week")
                                            .font(.body.weight(.medium))
                                        Spacer()
                                    }
                                    HStack {
                                        Text("A short story collection we can't put down")
                                            .font(.footnote)
                                            .foregroundStyle(Color.inkSoft)
                                        Spacer()
                                    }
                                }
                            }
                        }
                    }
                }
                .navigationTitle("Home")
                .withCloseButton()
            }
            .navigationDestination(for: HomeRoute.self) { r in
                switch r {
                case .detail:
                    VStack(spacing: 8) {
                        HStack {
                            Text("Staff pick of the week")
                                .font(.display(20, weight: .bold))
                            Spacer()
                        }
                        HStack {
                            Text("Hand-picked by our team, restocked every Monday.")
                                .font(.subheadline)
                                .foregroundColor(Color.inkSoft)
                            Spacer()
                        }
                        Spacer()
                    }
                    .padding()
                    .background(Color.paper)
                    .navigationTitle("Featured")
                    .navigationBarTitleDisplayMode(.inline)
                }
            }
            .tabItem { Label("Home", systemImage: "house.fill") }

            NavigationStack {
                VStack(spacing: 16) {
                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                        Text("Search the shelves")
                            .font(.headline)
                        Spacer()
                    }

                    NavigationLink(value: SearchRoute.result) {
                        Text("Try: \"science fiction\"")
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(Color.accentColor)
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.surfaceCard, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .shadow(color: .black.opacity(0.06), radius: 10, y: 3)

                    Spacer()
                }
                .padding()
                .background(Color.paper)
                .navigationTitle("Search")
                .withCloseButton()
            }
            .navigationDestination(for: SearchRoute.self) { r in
                switch r {
                case .result:
                    VStack(spacing: 8) {
                        HStack {
                            Text("3 results for \"science fiction\"")
                                .font(.display(20, weight: .bold))
                            Spacer()
                        }
                        HStack {
                            Text("Dune, Neuromancer, and 1 more title.")
                                .font(.subheadline)
                                .foregroundColor(Color.inkSoft)
                            Spacer()
                        }
                        Spacer()
                    }
                    .padding()
                    .background(Color.paper)
                    .navigationTitle("Results")
                    .navigationBarTitleDisplayMode(.inline)
                }
            }
            .tabItem { Label("Search", systemImage: "magnifyingglass") }
        }
    }
}
