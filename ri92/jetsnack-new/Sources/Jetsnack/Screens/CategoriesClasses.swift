import Foundation

import SwiftUI

struct SearchCategoryCollectionView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val gradient = when (index % 2) {
    //                 0 -> JetsnackTheme.colors.gradient2_2
    //                 else -> JetsnackTheme.colors.gradient2_3
    //             }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `gradient` are at least declared; replace its type and add the real logic manually.
    var gradient: Any?
    var collection: SearchCategoryCollection
    var index: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(collection.name)
                .font(.title3)
                .foregroundColor(JetsnackTheme.colors.textPrimary)
                .padding(.horizontal, 24)
                .padding(.vertical, 4)
                .frame(minHeight: 56, alignment: .top)
                .frame(maxHeight: .infinity, alignment: .center)
            VerticalGridView {
                ForEach(collection.categories, id: \.self) { category in
                    SearchCategoryView(category: category, gradient: gradient)
                        .padding(8)
                }
            }
                .padding(.horizontal, 16)
            Spacer()
                .frame(height: 4)
        }
    }
}

import SwiftUI

struct SearchCategoryView: View {
    var category: SearchCategory
    var gradient: [Color]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(category.name)
                .font(.headline)
                .foregroundColor(JetsnackTheme.colors.textSecondary)
                .padding(.leading, 8)
                .padding(4)
            SnackImage(imageRes: category.imageRes, contentDescription: nil)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
            .aspectRatio(1.45, contentMode: .fit)
            .onTapGesture {  }
            .background(Brush.horizontalGradient(gradient))
            /* declined (no iOS form): .clip(CategoryShape) */
            .shadow(radius: 3)
    }
}

