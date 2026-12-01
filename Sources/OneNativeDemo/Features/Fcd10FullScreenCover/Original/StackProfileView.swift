import SwiftUI

struct StackProfileView: View {
    let userId: String

    var body: some View {
        List {
            Section {
                HStack {
                    Spacer()
                    VStack(spacing: 12) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 64))
                            .foregroundStyle(Color.accentColor)

                        VStack(spacing: 2) {
                            Text("Jordan Diaz")
                                .font(.display(19))
                            Text("Account ID: \(userId)")
                                .font(.footnote)
                                .foregroundStyle(Color.inkSoft)
                        }
                    }
                    Spacer()
                }
                .padding()
                .listRowSeparator(.hidden)
            }

            Section("Details") {
                LabeledContent("Email", value: "jordan.diaz@example.com")
                LabeledContent("Member since", value: "March 2022")
                LabeledContent("Loyalty tier", value: "Gold")
            }
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}
