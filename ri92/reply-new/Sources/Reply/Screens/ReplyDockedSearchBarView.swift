import SwiftUI

struct ReplyDockedSearchBarView: View {
    @State private var query = ""
    @State private var expanded = false
    @State private var searchResults: [Email] = []
    // ONENATIVE-REVIEW (confidence: low): Local value `val onExpandedChange: (Boolean) -> Unit = {
    //         expanded = it
    //     }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `onExpandedChange` are at least declared; replace its type and add the real logic manually.
    var onExpandedChange: ((Bool) -> ())!
    var emails: [Email]
    var onSearchItemSelected: (Email) -> ()

    var body: some View {
        VStack {
            DockedSearchBar(inputField: {
            SearchBarDefaults.InputField(
                query: query,
                onQueryChange: {
                    query = $0
                },
                onSearch: { expanded = false },
                expanded: expanded,
                onExpandedChange: onExpandedChange, placeholder: { Text(text: OneNativeStrings.string("search_emails")) },
                leadingIcon: {
                    if (expanded) {
                        Icon(
                            painter: painterResource(id: "ic_arrow_back"),
                            contentDescription: OneNativeStrings.string("back_button"),
                            modifier: Modifier
                                .padding(start: 16)
                                .clickable {
                                    expanded = false
                                    query = ""
                                },
                        )
                    } else {
                        Icon(
                            painter: painterResource(id: "ic_search"),
                            contentDescription: OneNativeStrings.string("search")).padding(.leading, 16)
                    }
                },
                trailingIcon: {
                    ReplyProfileImageView(
                        drawableResource: "avatar_6",
                        description: OneNativeStrings.string("profile"),
                        modifier: Modifier
                            .padding(12)
                            .size(32),
                    )
                },
            ).frame(maxWidth: .infinity)
        }, expanded: expanded, onExpandedChange: onExpandedChange, content: {
                    if !searchResults.isEmpty {
                        List {
                            Group {
                                ForEach(items, id: \.id) { email in
                                    HStack(alignment: .center, spacing: 12) {
                                        ReplyProfileImageView(drawableResource: email.sender.avatar, description: OneNativeStrings.string("profile"))
                                            .frame(width: 32, height: 32)
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(email.subject)
                                            Text(email.sender.fullName)
                                        }
                                        Spacer()
                                    }
                                        .onTapGesture { onSearchItemSelected.invoke(email)
                                query = ""
                                expanded = false
                             }
                                }
                            }
                            .listRowInsets(EdgeInsets())
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                        }
                        .listStyle(.plain)
                            .frame(maxWidth: .infinity)
                    }
                    else {
                        if !query.isEmpty {
                            Text(OneNativeStrings.string("no_item_found"))
                                .padding(16)
                        }
                        else {
                            Text(OneNativeStrings.string("no_search_history"))
                                .padding(16)
                        }
                    }
                })
        }
            .onChange(of: query) {
                searchResults.clear()
        if (!query.isEmpty) {
            searchResults.addAll(
                emails.filter {
                    $0.subject.startsWith(
                        prefix: query,
                        ignoreCase: true,
                    ) ||
                        $0.sender.fullName.startsWith(
                            prefix:
                            query,
                            ignoreCase: true,
                        )
                },
            )
        }
            }
    }
}
