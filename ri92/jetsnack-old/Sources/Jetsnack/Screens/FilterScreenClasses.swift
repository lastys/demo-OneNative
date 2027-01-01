import Foundation

import SwiftUI

struct FilterChipSection: View {
    var title: String
    var filters: [Filter]

    var body: some View {
        VStack {
            FilterTitle(text: title)
            EmptyView()
        }
    }
}

import SwiftUI

struct MaxCalories: View {
    var sliderPosition: Float
    var onValueChanged: (Float) -> ()

    var body: some View {
        VStack {
            EmptyView()
            Slider(value: $sliderPosition, in: 0...300)
                .frame(maxWidth: .infinity)
        }
    }
}

import SwiftUI

struct SortFiltersSection: View {
    var sortState: String
    var onFilterChange: (Filter) -> ()

    var body: some View {
        VStack {
            FilterTitle(text: OneNativeStrings.string("sort"))
            VStack(alignment: .leading, spacing: 0) {
                SortFilters(sortState: sortState, onChanged: onFilterChange)
            }
                .padding(.bottom, 24)
        }
    }
}

import SwiftUI

struct FilterTitle: View {
    var text: String

    var body: some View {
        Text(text)
            .font(.title3)
            .foregroundColor(JetsnackTheme.colors.brand)
            .padding(.bottom, 8)
    }
}

import SwiftUI

struct SortFilters: View {
    var sortFilters: [Filter] = SnackRepo.getSortFilters()
    var sortState: String
    var onChanged: (Filter) -> ()

    var body: some View {
        ForEach(sortFilters, id: \.self) { filter in
            SortOption(text: filter.name, icon: filter.icon, onClickOption: {
                onChanged(filter)
            }, selected: sortState == filter.name)
        }
    }
}

import SwiftUI

struct SortOption: View {
    var text: String
    var icon: Int?
    var onClickOption: () -> ()
    var selected: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            if let icon = icon {
                Image(systemName: "questionmark.circle")
            }
            Text(text)
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading, 10)
            if selected {
                Image(snackId: "ic_check")
                    .renderingMode(.template)
            }
        }
            .padding(.top, 14)
            .selectable(selected, { onClickOption()  })
    }
}

