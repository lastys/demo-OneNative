import SwiftUI

struct RecipesViewScreenView: View {
    @State private var navigationPath = NavigationPath()
    @SceneStorage("RecipesViewScreen.navigationPath") private var navigationPathData: Data?
    @State private var recipes = [Recipe(id: 1, title: "Bread", cookedAt: Date(timeIntervalSince1970: 1700000000), price: 3.5), Recipe(id: 2, title: "Apple pie", cookedAt: Date(timeIntervalSince1970: 1710000000), price: 12.0), Recipe(id: 3, title: "Curry", cookedAt: Date(timeIntervalSince1970: 1720000000), price: 8.25)]
    @State private var sort = RecipeSort.byTitle
    @State private var isSorting = false
    @State private var selectedRecipe: Recipe? = nil

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack(alignment: .top) {
                List {
                    Group {
                        VStack(alignment: .leading, spacing: 0) {
                            ForEach(cheapest, id: \.self) { recipe in
                                Button(action: { selectedRecipe = recipe; navigationPath.append(RecipesViewScreenRoute.recipeView) }) {
                                    HStack(alignment: .center, spacing: 0) {
                                        Text(recipe.title)
                                            .foregroundColor(Color.brandGold)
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
                            }
                            Divider()
                                .foregroundColor(Color(.separator))
                            Button(action: { navigationPath.append(RecipesViewScreenRoute.boxesView) }) {
                                HStack(alignment: .center, spacing: 0) {
                                    Text("Boxes")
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
                        }
                            .padding(.horizontal, 18)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.systemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                    }
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                }
                .listStyle(.plain)
                Color.clear.frame(width: 0, height: 0)
                    .actionSheet(isPresented: $isSorting) {
                        ActionSheet.sorts { sort = $0 }
                    }
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .navigationBarTitleDisplayMode(.large)
                .navigationTitle(title)
                .toolbar(content: { ToolbarItem(placement: .topBarTrailing) { Button(action: { UIImpactFeedbackGenerator(style: .soft).impactOccurred(intensity: 0.5)
                isSorting = true }) {
    Text("Sort")
}
    .buttonStyle(.plain)
 } })
        }
        .navigationDestination(for: RecipesViewScreenRoute.self) { route in
            switch route {
            case .recipeView:
                RecipeViewScreenView(recipe: selectedRecipe!)
                    .navigationBarTitleDisplayMode(.inline)
            case .boxesView:
                BoxesViewScreenView()
                    .navigationBarTitleDisplayMode(.inline)
            }
        }
        .onAppear {
            if navigationPath.isEmpty, let saved = navigationPathData, let representation = try? JSONDecoder().decode(NavigationPath.CodableRepresentation.self, from: saved) { navigationPath = NavigationPath(representation) }
        }
        .onChange(of: navigationPath) { _, newValue in
            navigationPathData = newValue.codable.flatMap { try? JSONEncoder().encode($0) }
        }
    }

    private var cheapest: [Recipe] {
        return recipes.sorted { a, b in (sort == RecipeSort.byPrice ? a.price < b.price : a.title < b.title) }
    }

    private var title: String {
        return "\(cheapest.count) recipes"
    }
}

enum RecipesViewScreenRoute: Hashable, Codable {
    case recipeView
    case boxesView
}
