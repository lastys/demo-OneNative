import SwiftUI

struct LegacyLinkView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Text("About OneNative")
                                    .font(.display(20, weight: .bold))
                                Spacer()
                            }
                            HStack {
                                Text("A small bookstore, run by people who love books.")
                                    .font(.subheadline)
                                    .foregroundStyle(Color.inkSoft)
                                Spacer()
                            }
                        }
                        Spacer()
                    }
                    .padding()
                    .listRowSeparator(.hidden)
                }

                Section {
                    NavigationLink(destination: LegacyDetailView()) {
                        HStack(spacing: 8) {
                            Image(systemName: "star.fill")
                            Text("Our story")
                        }
                        .foregroundStyle(Color.accentColor)
                    }
                }
            }
            .navigationTitle("About")
            .withCloseButton()
        }
    }
}
