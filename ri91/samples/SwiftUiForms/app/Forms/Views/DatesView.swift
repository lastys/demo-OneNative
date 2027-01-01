import SwiftUI

struct DatesView: View {
    @State private var dates: Set<DateComponents> = []

    var body: some View {
        MultiDatePicker("Days", selection: $dates)
    }
}
