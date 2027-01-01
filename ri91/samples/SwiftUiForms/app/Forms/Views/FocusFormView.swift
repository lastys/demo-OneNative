import SwiftUI

struct FocusFormView: View {
    enum Field: Hashable {
        case user
        case pass
    }

    @State private var user = ""; @State private var pass = ""
    @FocusState private var focus: Field?

    var body: some View {
        Form {
            TextField("User", text: $user)
                .focused($focus, equals: .user)
                .submitLabel(.next)
                .onSubmit {
                    focus = .pass
                }
            SecureField("Password", text: $pass)
                .focused($focus, equals: .pass)
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") {
                    focus = nil
                }
            }
        }
    }
}
