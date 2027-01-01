import Foundation

final class SearchState: Hashable {
    static func == (lhs: SearchState, rhs: SearchState) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(query: TextFieldValue, focused: Bool, searching: Bool, categories: [SearchCategoryCollection], suggestions: [SearchSuggestionGroup], filters: [Filter], searchResults: [Snack]) {
    }

    init(_ query: TextFieldValue, _ focused: Bool, _ searching: Bool, _ categories: [SearchCategoryCollection], _ suggestions: [SearchSuggestionGroup], _ filters: [Filter], _ searchResults: [Snack]) {
    }

    // from SearchState.searchDisplay
    // ONENATIVE-REVIEW (confidence: low): not translated — the expression uses a `when` expression. Original Kotlin:
    // when {
    //             !focused && query.text.isEmpty() -> SearchDisplay.Categories
    //             focused && query.text.isEmpty() -> SearchDisplay.Suggestions
    //             searchResults.isEmpty() -> SearchDisplay.NoResults
    //             else -> SearchDisplay.Results
    //         }
    var searchDisplay: SearchDisplay {
        fatalError("TODO: port from Kotlin")
    }
}

import SwiftUI

struct SearchBar: View {
    var query: TextFieldValue
    var onQueryChange: (TextFieldValue) -> ()
    var searchFocused: Bool
    var onSearchFocusChange: (Bool) -> ()
    var onClearQuery: () -> ()
    var searching: Bool

    var body: some View {
        JetsnackSurfaceView(shape: MaterialTheme.shapes.small, color: JetsnackTheme.colors.uiFloated, contentColor: JetsnackTheme.colors.textSecondary) {
            ZStack(alignment: .topLeading) {
                if query.text.isEmpty {
                    SearchHint()
                }
                HStack(alignment: .center, spacing: 0) {
                    if searchFocused {
                        Button(action: onClearQuery) {
                            Image(snackId: "ic_arrow_back")
                                .renderingMode(.template)
                                .accessibilityLabel(OneNativeStrings.string("label_back"))
                        }
                            .frame(width: 48, height: 48)
                            .contentShape(Rectangle())
                    }
                    TextField("", text: $query) /* declined: the text style and decoration of the Compose text field */
                        .frame(maxWidth: .infinity)
                        /* declined (no iOS form): .onFocusChanged({ onSearchFocusChange(it.isFocused) }) */
                    if searching {
                        ProgressView()
                            .foregroundColor(JetsnackTheme.colors.iconPrimary)
                            .frame(width: 36, height: 36)
                            .padding(.horizontal, 6)
                    }
                    else {
                        Spacer()
                            .frame(width: IconSize)
                    }
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
            .padding(.horizontal, 24)
            .padding(.vertical, 8)
            .frame(height: 56)
            .frame(maxWidth: .infinity)
    }
}

import SwiftUI

struct SearchHint: View {
    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            Image(snackId: "ic_search")
                .renderingMode(.template)
                .accessibilityLabel(OneNativeStrings.string("label_search"))
            Spacer()
                .frame(width: 8)
            Text(OneNativeStrings.string("search_jetsnack"))
                .foregroundColor(JetsnackTheme.colors.textHelp)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

let IconSize: CGFloat = 48

