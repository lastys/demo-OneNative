import SwiftUI

enum StackViewRoute: Hashable {
    case profile(userId: String)
    case settings
}

struct StackView: View {
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            List {
                Section {
                    HStack(alignment: .top, spacing: 14) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 44))
                            .foregroundStyle(Color.accentColor)

                        VStack(alignment: .leading, spacing: 2) {
                            HStack {
                                Text("Jordan Diaz")
                                    .font(.display(16))
                                Spacer()
                            }
                            HStack {
                                Text("Member since 2022 · Gold tier")
                                    .font(.footnote)
                                    .foregroundStyle(Color.inkSoft)
                                Spacer()
                            }
                        }
                    }
                    .padding()
                }

                Section("Account") {
                    Button {
                        path.append(StackViewRoute.profile(userId: "jordan-42"))
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "pencil")
                            Text("View profile")
                        }
                        .foregroundStyle(Color.accentColor)
                    }

                    NavigationLink(value: StackViewRoute.settings) {
                        HStack(spacing: 8) {
                            Image(systemName: "gearshape.fill")
                            Text("Settings")
                        }
                        .foregroundStyle(Color.accentColor)
                    }
                }
            }
            .navigationTitle("Your Account")
            .withCloseButton()
        }
        .navigationDestination(for: StackViewRoute.self) { route in
            switch route {
            case .profile(let userId):
                StackProfileView(userId: userId)
            case .settings:
                StackSettingsView()
            }
        }
    }
}
