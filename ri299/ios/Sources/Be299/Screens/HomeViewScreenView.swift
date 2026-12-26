import SwiftUI

struct HomeViewScreenView: View {
    @State private var navigationPath = NavigationPath()
    @SceneStorage("HomeViewScreen.navigationPath") private var navigationPathData: Data?
    @State private var count = 0
    @State private var level = 0.5

    var body: some View {
        NavigationStack(path: $navigationPath) {
            List {
                Section {
                    Group {
                        ZStack(alignment: .topLeading) {
                            Text("a text")
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack(alignment: .topLeading) {
                            TitleRowScreenView(title: "a view")
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Button(action: { count += 1 }) {
                            Text("a button")
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .buttonStyle(.plain)
                        ZStack(alignment: .topLeading) {
                            ButtonRowScreenView(title: "a button view", action: { count += 1 })
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Button(action: { navigationPath.append(HomeViewScreenRoute.detailView) }) {
                            HStack(alignment: .center, spacing: 0) {
                                Text("a link")
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                Image(systemName: "chevron.right")
                                    .frame(width: 16, height: 16)
                            }
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .buttonStyle(.plain)
                        Button(action: { navigationPath.append(HomeViewScreenRoute.detailView2) }) {
                            HStack(alignment: .center, spacing: 0) {
                                ZStack(alignment: .leading) {
                                    MovieRowScreenView(movie: movies[1])
                                }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                Image(systemName: "chevron.right")
                                    .frame(width: 16, height: 16)
                            }
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .buttonStyle(.plain)
                        ZStack(alignment: .topLeading) {
                            LinkRowScreenView(movie: movies[0])
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .listRowInsets(EdgeInsets())
                } header: {
                    Text("Plain")
                }
                Section {
                    Group {
                        ForEach(movies, id: \.self) { movie in
                            ZStack(alignment: .topLeading) {
                                MovieRowScreenView(movie: movie)
                            }
                                .padding(.horizontal, 18)
                                .padding(.vertical, 14)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        if count > 0 {
                            ZStack(alignment: .topLeading) {
                                TitleRowScreenView(title: "count \(count)")
                            }
                                .padding(.horizontal, 18)
                                .padding(.vertical, 14)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .listRowInsets(EdgeInsets())
                } header: {
                    Text("Movies")
                }
                Section {
                    Group {
                        ZStack(alignment: .topLeading) {
                            FadeRowScreenView(level: level, size: 1, angle: 0.0)
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack(alignment: .topLeading) {
                            Text("own padding")
                                .padding(16)
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack(alignment: .topLeading) {
                            ZStack(alignment: .topLeading) {
                                TitleRowScreenView(title: "padded view")
                            }
                                .padding(16)
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack(alignment: .topLeading) {
                            TitleRowScreenView(title: "no inset")
                        }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        ZStack(alignment: .topLeading) {
                            Text("level")
                                .opacity(Double(level))
                        }
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .listRowInsets(EdgeInsets())
                } header: {
                    Text("Fade")
                }
            }
            .listStyle(.insetGrouped)
                .navigationBarTitleDisplayMode(.large)
                .navigationTitle("Rows")
            .navigationDestination(for: HomeViewScreenRoute.self) { route in
                switch route {
                case .detailView:
                    DetailViewScreenView(movie: movies[0])
                        .navigationBarTitleDisplayMode(.inline)
                case .detailView2:
                    DetailViewScreenView(movie: movies[1])
                        .navigationBarTitleDisplayMode(.inline)
                }
            }
        }
        .onAppear {
            if navigationPath.isEmpty, let saved = navigationPathData, let representation = try? JSONDecoder().decode(NavigationPath.CodableRepresentation.self, from: saved) { navigationPath = NavigationPath(representation) }
        }
        .onChange(of: navigationPath) { _, newValue in
            navigationPathData = newValue.codable.flatMap { try? JSONEncoder().encode($0) }
        }
    }
}

enum HomeViewScreenRoute: Hashable, Codable {
    case detailView
    case detailView2
}
