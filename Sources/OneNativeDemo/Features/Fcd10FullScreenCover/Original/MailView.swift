import SwiftUI

struct Mail: Identifiable, Hashable {
    let id: Int
    let subject: String
    let preview: String
}

struct MailView: View {
    private let mails: [Mail] = [
        Mail(id: 1, subject: "Your order has shipped", preview: "Order #A-1042 is on its way and should arrive in 2-3 days."),
        Mail(id: 2, subject: "New arrivals: Science Fiction", preview: "Three titles just landed on our shelves this week."),
        Mail(id: 3, subject: "Your membership renews soon", preview: "Your Gold membership renews on June 1st.")
    ]

    @State private var selected: Mail.ID? = 1

    var body: some View {
        NavigationSplitView {
            List(mails, selection: $selected) { mail in
                VStack(spacing: 2) {
                    HStack {
                        Text(mail.subject)
                            .font(.body)
                        Spacer()
                    }
                    HStack {
                        Text(mail.preview)
                            .font(.footnote)
                            .foregroundColor(Color.inkSoft)
                            .lineLimit(1)
                        Spacer()
                    }
                }
                .padding()
            }
            .navigationTitle("Messages")
            .withCloseButton()
        } detail: {
            if let id = selected, let mail = mails.first(where: { $0.id == id }) {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text(mail.subject)
                            .font(.display(21, weight: .bold))
                        Spacer()
                    }
                    HStack {
                        Text(mail.preview)
                            .font(.body)
                            .foregroundStyle(Color.inkSoft)
                        Spacer()
                    }
                    Spacer()
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .background(Color.surfaceCard)
            } else {
                VStack(spacing: 8) {
                    Image(systemName: "envelope.fill")
                        .font(.system(size: 40))
                        .foregroundStyle(Color.inkFaint)
                    Text("Select a message")
                        .foregroundStyle(Color.inkSoft)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.surfaceCard)
            }
        }
    }
}
