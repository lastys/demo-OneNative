import Foundation

/// Kotlin's `data object InterestsKey`: one value, equal to every other `InterestsKey()`.
struct InterestsKey: Hashable {}

extension EntryProviderScope where Key == NavKey {
    func interestsEntry(interestsRepository: InterestsRepository, isExpandedScreen: @escaping () -> Bool, openDrawer: @escaping () -> Void) {
        entry(InterestsKey.self) { key in InterestsEntryContent(it: key, interestsRepository: interestsRepository, isExpandedScreen: isExpandedScreen, openDrawer: openDrawer) }
    }
}

import SwiftUI

struct InterestsEntryContent: View {
    @StateObject private var interestsViewModel: InterestsViewModel
    var it: InterestsKey
    var interestsRepository: InterestsRepository
    var isExpandedScreen: () -> Bool
    var openDrawer: () -> ()

    init(it: InterestsKey, interestsRepository: InterestsRepository, isExpandedScreen: @escaping () -> Bool, openDrawer: @escaping () -> ()) {
        self.it = it
        self.interestsRepository = interestsRepository
        self.isExpandedScreen = isExpandedScreen
        self.openDrawer = openDrawer
        _interestsViewModel = StateObject(wrappedValue: InterestsViewModel(interestsRepository: interestsRepository))
    }

    var body: some View {
        InterestsScreenView(interestsViewModel: interestsViewModel, isExpandedScreen: isExpandedScreen(), openDrawer: openDrawer)
    }
}

final class TabContent: Hashable {
    static func == (lhs: TabContent, rhs: TabContent) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var section: Sections
    var content: () -> AnyView

    init(section: Sections, content: @escaping () -> AnyView) {
        self.section = section
        self.content = content
    }

    init(_ section: Sections, _ content: @escaping () -> AnyView) {
        self.section = section
        self.content = content
    }
}

// from global.rememberTabContent
func rememberTabContent(_ interestsViewModel: InterestsViewModel) -> [TabContent] {
    let uiState = interestsViewModel.uiState
    // Describe the screen sections here since each section needs 2 states and 1 event.
    // Pass them to the stateless InterestsScreen using a tabContent.
    let topicsSection = TabContent(Sections.Topics, { AnyView(Group {
        let selectedTopics = interestsViewModel.selectedTopics
        TabWithSections(sections: uiState.topics, selectedTopics: selectedTopics, onTopicSelect: { interestsViewModel.toggleTopicSelection($0) })
}) })
    let peopleSection = TabContent(Sections.People, { AnyView(Group {
        let selectedPeople = interestsViewModel.selectedPeople
        TabWithTopics(topics: uiState.people, selectedTopics: selectedPeople, onTopicSelect: { interestsViewModel.togglePersonSelected($0) })
}) })
    let publicationSection = TabContent(Sections.Publications, { AnyView(Group {
        let selectedPublications = interestsViewModel.selectedPublications
        TabWithTopics(topics: uiState.publications, selectedTopics: selectedPublications, onTopicSelect: { interestsViewModel.togglePublicationSelected($0) })
}) })
    return [topicsSection, peopleSection, publicationSection]
}

import SwiftUI

struct InterestScreenContent: View {
    var currentSection: Sections
    var isExpandedScreen: Bool
    var updateSection: (Sections) -> ()
    var tabContent: [TabContent]

    var body: some View {
        let selectedTabIndex: Int = tabContent.firstIndex(where: { $0.section == currentSection }) ?? -1
        VStack(alignment: .leading, spacing: 0) {
            InterestsTabRow(selectedTabIndex: selectedTabIndex, updateSection: updateSection, tabContent: tabContent, isExpandedScreen: isExpandedScreen)
            Divider()
                .foregroundColor(Color.primary.opacity(0.1))
            ZStack(alignment: .topLeading) {
                tabContent[selectedTabIndex].content()
            }
                .frame(maxHeight: .infinity, alignment: .top)
        }
    }
}

import SwiftUI

struct InterestsTabRow: View {
    var selectedTabIndex: Int
    var updateSection: (Sections) -> ()
    var tabContent: [TabContent]
    var isExpandedScreen: Bool

    var body: some View {
        if isExpandedScreen == false {
            HStack(alignment: .top, spacing: 0) {
                InterestsTabRowContent(selectedTabIndex: selectedTabIndex, updateSection: updateSection, tabContent: tabContent)
            }
                .frame(maxWidth: .infinity)
        }
        else {
            if isExpandedScreen == true {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(alignment: .top, spacing: 0) {
                        InterestsTabRowContent(selectedTabIndex: selectedTabIndex, updateSection: updateSection, tabContent: tabContent)
                            .padding(.horizontal, 8)
                    }
                }
            }
        }
    }
}

import SwiftUI

struct TabWithSections: View {
    var sections: [InterestSection]
    var selectedTopics: Set<TopicSelection>
    var onTopicSelect: (TopicSelection) -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(sections, id: \.self) { element in
                let section = element.title
                let topics = element.interests
                Text(section)
                    .padding(16)
                    .accessibilityAddTraits(.isHeader)
                    .font(.headline)
                InterestsAdaptiveContentLayout {
                    ForEach(topics, id: \.self) { topic in
                        TopicItem(itemTitle: topic, selected: selectedTopics.contains(TopicSelection(section: section, topic: topic)), onToggle: { onTopicSelect(TopicSelection(section: section, topic: topic)) })
                    }
                }
            }
        }
    }
}

import SwiftUI

struct TabWithTopics: View {
    var topics: [String]
    var selectedTopics: Set<String>
    var onTopicSelect: (String) -> ()

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            InterestsAdaptiveContentLayout(topPadding: 16) {
                ForEach(topics, id: \.self) { topic in
                    TopicItem(itemTitle: topic, selected: selectedTopics.contains(topic), onToggle: { onTopicSelect(topic) })
                }
            }
        }
    }
}

import SwiftUI

struct InterestsAdaptiveContentLayout<Content: View>: View {
    var topPadding: CGFloat = 0
    var itemSpacing: CGFloat = 4
    var itemMaxWidth: CGFloat = 450
    var multipleColumnsBreakPoint: CGFloat = 600
    @ViewBuilder var content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            content()
        }
    }
}

import SwiftUI

struct InterestsTabRowContent: View {
    var selectedTabIndex: Int
    var updateSection: (Sections) -> ()
    var tabContent: [TabContent]

    var body: some View {
        ForEach(Array(tabContent.enumerated()), id: \.offset) { (index, content) in
            let colorText = selectedTabIndex == index ? Color.accentColor : Color.primary.opacity(0.8)
            Button(action: { updateSection(content.section) }) {
                Text(OneNativeStrings.string(content.section.titleResId))
                    .foregroundColor(colorText)
                    .font(.headline)
                    .padding(.top, 20)
            }
                .frame(minHeight: 48)
                .frame(maxWidth: .infinity)
                .overlay(alignment: .bottom, content: { if selectedTabIndex == index { Rectangle().fill(Color.accentColor).frame(height: 2) } })
                .buttonStyle(.plain)
        }
    }
}

import SwiftUI

struct TopicItem: View {
    var itemTitle: String
    var selected: Bool
    var onToggle: () -> ()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .center, spacing: 0) {
                let image = "placeholder_1_1"
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 56, height: 56)
                    .cornerRadius(4)
                Text(itemTitle)
                    .padding(16)
                    .frame(maxWidth: .infinity)
                    .font(.headline)
                Spacer()
                    .frame(width: 16)
                SelectTopicButtonView(selected: selected)
            }
                .onTapGesture(perform: { onToggle() })
                .accessibilityAddTraits(.isButton)
            Divider()
                .padding(.leading, 72)
                .padding(.top, 8)
                .padding(.bottom, 8)
                .foregroundColor(Color.primary.opacity(0.1))
        }
            .padding(.horizontal, 16)
    }
}

