import Foundation

import SwiftUI

struct FilterChipSection: View {
    var title: String
    var filters: [Filter]

    var body: some View {
        VStack {
            FilterTitle(text: title)
            FlowStack(line: .row) {
                ForEach(filters, id: \.self) { filter in
                    FilterChip(filter: filter)
                        .padding(.trailing, 4)
                        .padding(.bottom, 8)
                }
            }
                .padding(.horizontal, 4)
                .padding(.top, 12)
                .padding(.bottom, 16)
                .frame(maxWidth: .infinity)
        }
    }
}

import SwiftUI

struct MaxCalories: View {
    var sliderPosition: Float
    var onValueChanged: (Float) -> ()

    var body: some View {
        VStack {
            FlowStack(line: .row) {
                FilterTitle(text: OneNativeStrings.string("max_calories"))
                Text(OneNativeStrings.string("per_serving"))
                    .font(.callout)
                    .foregroundColor(JetsnackTheme.colors.brand)
                    .padding(.top, 5)
                    .padding(.leading, 10)
            }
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
    var icon: String?
    var onClickOption: () -> ()
    var selected: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            if let icon = icon {
                Image(snackId: icon)
                    .renderingMode(.template)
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

