import SwiftUI

struct SearchView: View {
    var onSnackClick: (Int64, String) -> ()
    var state: SearchState

    var body: some View {
        JetsnackSurfaceView {
            VStack(alignment: .leading, spacing: 0) {
                Spacer()
                SearchBar(query: state.query, onQueryChange: { state.query = $0 }, searchFocused: state.focused, onSearchFocusChange: { state.focused = $0 }, onClearQuery: { state.query = TextFieldValue("") }, searching: state.searching)
                JetsnackDividerView()
                if state.searchDisplay == SearchDisplay.Categories {
                    SearchCategoriesView(categories: state.categories)
                }
                else {
                    if state.searchDisplay == SearchDisplay.Suggestions {
                        SearchSuggestionsView(suggestions: state.suggestions, onSuggestionSelect: { suggestion in
                        state.query = TextFieldValue(suggestion)
                    })
                    }
                    else {
                        if state.searchDisplay == SearchDisplay.Results {
                            SearchResultsView(searchResults: state.searchResults, onSnackClick: onSnackClick)
                        }
                        else {
                            if state.searchDisplay == SearchDisplay.NoResults {
                                NoResults(query: state.query.text)
                            }
                        }
                    }
                }
            }
                .onChange(of: state.query.text) {
                    state.searching = true
                state.searchResults = SearchRepo.search(state.query.text)
                state.searching = false
                }
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
