import SwiftUI

struct RecipesViewScreenView: View {
    @State private var navigationPath = NavigationPath()
    @State private var recipes = [Recipe(id: 1, title: "Bread", cookedAt: Date(timeIntervalSince1970: 1700000000), price: 3.5), Recipe(id: 2, title: "Apple pie", cookedAt: Date(timeIntervalSince1970: 1710000000), price: 12.0), Recipe(id: 3, title: "Curry", cookedAt: Date(timeIntervalSince1970: 1720000000), price: 8.25)]
    @State private var sort = RecipeSort.byTitle
    @State private var isSorting = false
    @State private var selectedRecipe: Recipe? = nil

    var body: some View {
        let _ = selectedRecipe   // the screen it opens reads it: SwiftUI passes on only what the body reads
        NavigationStack(path: $navigationPath) {
            ZStack(alignment: .top) {
                List {
                    Group {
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
                        Button(action: { navigationPath.append(RecipesViewScreenRoute.shopView) }) {
                            HStack(alignment: .center, spacing: 0) {
                                Text("Shop")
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
                    .listRowInsets(EdgeInsets())
                }
                .listStyle(.insetGrouped)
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
            .navigationDestination(for: RecipesViewScreenRoute.self) { route in
                switch route {
                case .recipeView:
                    RecipeViewScreenView(recipe: selectedRecipe!)
                        .navigationBarTitleDisplayMode(.inline)
                case .boxesView:
                    BoxesViewScreenView()
                        .navigationBarTitleDisplayMode(.inline)
                case .shopView:
                    ShopViewScreenView()
                        .navigationBarTitleDisplayMode(.inline)
                }
            }
        }
    }

    private var cheapest: [Recipe] {
        return recipes.sorted { a, b in (sort == RecipeSort.byPrice ? a.price < b.price : a.title < b.title) }
    }

    private var title: String {
        return "\(cheapest.count) recipes"
    }
}

enum RecipesViewScreenRoute: Hashable {
    case recipeView
    case boxesView
    case shopView
}
