import SwiftUI

struct InterestsScreenView: View {
    @State private var tabContent: [TabContent]
    @State private var currentSection: Sections
    @ObservedObject var interestsViewModel: InterestsViewModel
    var isExpandedScreen: Bool
    var openDrawer: () -> ()
    @StateObject private var snackbarHostState = SnackbarHostState()

    init(interestsViewModel: InterestsViewModel, isExpandedScreen: Bool, openDrawer: @escaping () -> ()) {
        self._interestsViewModel = ObservedObject(wrappedValue: interestsViewModel)
        self.isExpandedScreen = isExpandedScreen
        self.openDrawer = openDrawer
        _tabContent = State(initialValue: rememberTabContent(interestsViewModel))
        _currentSection = State(initialValue: (rememberTabContent(interestsViewModel)).first!.section)
    }

    var body: some View {
        InterestsScreenWithTabContentView(tabContent: tabContent, currentSection: currentSection, isExpandedScreen: isExpandedScreen, onTabChange: { currentSection = $0 }, openDrawer: openDrawer, snackbarHostState: snackbarHostState)
    }
}
