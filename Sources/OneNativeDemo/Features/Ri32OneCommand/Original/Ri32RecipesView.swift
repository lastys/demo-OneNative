import SwiftUI

// ri-32: a recipes list written for this run as a project OUTSIDE OneNative's acceptance set (the same project as OneNative's
// VerifyCommandTests, with its types renamed for this app, whose type names are shared by every feature: Recipe is Ri32Recipe,
// RecipesView is Ri32RecipesView, RecipeDetailView is Ri32RecipeDetailView). `OneNative convert Ri32Recipes --verify` converted
// exactly this file; the Android demo app shows what it wrote. Nothing else is changed.

struct Ri32Recipe: Identifiable, Hashable {
    let id: Int
    var title: String
    var minutes: Int
}

struct Ri32RecipesView: View {
    @State private var vegetarianOnly = false
    let recipes = [Ri32Recipe(id: 1, title: "Soup", minutes: 20), Ri32Recipe(id: 2, title: "Salad", minutes: 10)]

    var body: some View {
        NavigationStack {
            List {
                Toggle("Vegetarian only", isOn: $vegetarianOnly)
                ForEach(recipes) { recipe in
                    NavigationLink(recipe.title, value: recipe)
                }
            }
            .navigationTitle("Recipes")
            .navigationDestination(for: Ri32Recipe.self) { recipe in
                Ri32RecipeDetailView(recipe: recipe)
            }
        }
    }
}

struct Ri32RecipeDetailView: View {
    let recipe: Ri32Recipe
    var body: some View {
        VStack {
            Text(recipe.title)
            Text("\(recipe.minutes) minutes")
        }
    }
}