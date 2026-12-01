import SwiftUI

struct StackSettingsView: View {
    @State private var notificationsEnabled = true
    @State private var orderUpdatesEnabled = true

    var body: some View {
        List {
            Section("Notifications") {
                Toggle("Push notifications", isOn: $notificationsEnabled)
                Toggle("Order updates", isOn: $orderUpdatesEnabled)
            }

            Section("Preferences") {
                HStack(spacing: 8) {
                    Image(systemName: "creditcard")
                    Text("Payment methods")
                }
                HStack(spacing: 8) {
                    Image(systemName: "location.fill")
                    Text("Shipping addresses")
                }
                HStack(spacing: 8) {
                    Image(systemName: "lock")
                    Text("Privacy")
                }
            }

            Section {
                HStack {
                    Spacer()
                    Text("Sign out")
                        .foregroundStyle(Color.dangerRed)
                    Spacer()
                }
            }
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}
