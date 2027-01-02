import SwiftUI

struct FieldsScreenView: View {
    @State private var query = ""
    @State private var email = ""
    @State private var code = ""
    @State private var result = "nothing yet"

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 12) {
                Image(systemName: "magnifyingglass")
                TextField(OneNativeStrings.string("search_posts"), text: $query)
                    .submitLabel(.search)
                    .onSubmit({ result = "searched \(query)" })
                Button(action: { query = "" }) {
                    Image(systemName: "xmark")
                        .accessibilityLabel("Clear search")
                }
                    .frame(width: 48, height: 48)
                    .contentShape(Rectangle())
            }
                .frame(maxWidth: .infinity, alignment: .leading)
            TextField("Email", text: $email)
                .frame(maxWidth: .infinity)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.done)
                .onSubmit({ result = "email \(email)" })
            TextField("Code", text: $code)
                .disabled(!(!email.isEmpty))
                .frame(maxWidth: .infinity)
                .keyboardType(.numberPad)
            Text(result)
        }
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
