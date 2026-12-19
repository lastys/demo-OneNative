import SwiftUI

struct SettingsTabScreenView: View {
    @State private var enabled = true

    var body: some View {
        List {
            Group {
                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        Text("Notifications")
                            .font(.system(size: 15.5))
                        Toggle("", isOn: $enabled)
                    }
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 14)
                    Divider()
                        .foregroundColor(Color(.separator))
                    ZStack(alignment: .topLeading) {
                        Text("Version 1.0")
                    }
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 14)
                }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 18)
                    .background(Color(.systemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 18))
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .listStyle(.plain)
    }
}
