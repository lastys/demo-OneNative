import SwiftUI

struct Book: Hashable {
    let title: String
    let author: String
    var pages: Int = 0
}

struct CatalogView: View {
    let books: [Book] = [
        Book(title: "Dune", author: "Frank Herbert", pages: 412),
        Book(title: "Neuromancer", author: "William Gibson", pages: 271),
        Book(title: "The Left Hand of Darkness", author: "Ursula K. Le Guin", pages: 304)
    ]

    var body: some View {
        NavigationStack {
            List {
                Section("New arrivals") {
                    ForEach(books, id: \.title) { book in
                        NavigationLink(value: book) {
                            HStack(alignment: .top, spacing: 12) {
                                Image(systemName: "book.closed")
                                    .foregroundColor(Color.accentColor)
                                    .font(.title3)

                                VStack(alignment: .leading, spacing: 2) {
                                    HStack {
                                        Text(book.title)
                                            .font(.body.weight(.medium))
                                        Spacer()
                                    }
                                    HStack {
                                        Text(book.author)
                                            .font(.footnote)
                                            .foregroundStyle(Color.inkSoft)
                                        Spacer()
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                }

                Section("Browse by genre") {
                    NavigationLink(value: "fiction") {
                        HStack(spacing: 8) {
                            Image(systemName: "sparkles")
                            Text("Fiction")
                        }
                        .foregroundStyle(Color.accentColor)
                    }
                }
            }
            .navigationTitle("Catalog")
            .withCloseButton()
            .navigationDestination(for: Book.self) { book in
                VStack(spacing: 12) {
                    HStack {
                        Text(book.title)
                            .font(.display(23, weight: .bold))
                        Spacer()
                    }
                    HStack {
                        Text("by \(book.author)")
                            .font(.subheadline)
                            .foregroundColor(Color.inkSoft)
                        Spacer()
                    }
                    HStack {
                        Text("\(book.pages) pages")
                            .font(.footnote)
                            .foregroundColor(Color.inkSoft)
                        Spacer()
                    }
                    Spacer()
                }
                .padding()
                .background(Color.paper)
                .navigationTitle("Details")
                .navigationBarTitleDisplayMode(.inline)
            }
            .navigationDestination(for: String.self) { genre in
                VStack(spacing: 8) {
                    HStack {
                        Text("Fiction")
                            .font(.display(23, weight: .bold))
                        Spacer()
                    }
                    HStack {
                        Text("A curated shelf of our favorite \(genre) titles.")
                            .font(.subheadline)
                            .foregroundColor(Color.inkSoft)
                        Spacer()
                    }
                    Spacer()
                }
                .padding()
                .background(Color.paper)
                .navigationTitle("Fiction")
                .navigationBarTitleDisplayMode(.inline)
            }
        }
    }
}
