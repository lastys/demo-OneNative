import SwiftUI

struct SearchSuggestionsView: View {
    var suggestions: [SearchSuggestionGroup]
    var onSuggestionSelect: (String) -> ()

    var body: some View {
        List {
            Group {
                // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
                // .forEach { suggestionGroup ->
                //             item {
                //                 SuggestionHeader(suggestionGroup.name)
                //             }
                //             items(suggestionGroup.suggestions) { suggestion ->
                //                 Suggestion(
                //                     suggestion = suggestion,
                //                     onSuggestionSelect = onSuggestionSelect,
                //                     modifier = Modifier.fillParentMaxWidth(),
                //                 )
                //             }
                //             item {
                //                 Spacer(Modifier.height(4.dp))
                //             }
                //         }
                EmptyView()
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .listStyle(.plain)
    }
}
