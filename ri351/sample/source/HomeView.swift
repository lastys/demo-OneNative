import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("A switch loading") { SwitchView(phase: .loading) }
                NavigationLink("B switch rows") { SwitchView(phase: .rows) }
                NavigationLink("C switch failed") { SwitchView(phase: .failed) }
                NavigationLink("D if rows") { ChoiceView(hasRows: true) }
                NavigationLink("E if none") { ChoiceView(hasRows: false) }
                NavigationLink("F plain loading") { PlainView(phase: .loading) }
                NavigationLink("G plain rows") { PlainView(phase: .rows) }
                NavigationLink("H plain failed") { PlainView(phase: .failed) }
                NavigationLink("I search rows") { SearchView(phase: .rows) }
                NavigationLink("J search failed") { SearchView(phase: .failed) }
                NavigationLink("K tinted failed") { TintedView(phase: .failed) }
                NavigationLink("L tinted rows") { TintedView(phase: .rows) }
                NavigationLink("M tabs") { TabsView() }
                NavigationLink("N head rows") { HeadView(phase: .rows) }
                NavigationLink("O head failed") { HeadView(phase: .failed) }
            }
            .navigationTitle("Cases")
        }
    }
}
