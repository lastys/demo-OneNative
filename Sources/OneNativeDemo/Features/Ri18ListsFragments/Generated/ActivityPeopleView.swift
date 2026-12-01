import SwiftUI

struct ActivityPeopleView: View {
    @State private var status: String = "Tap a row"
    @State private var personItems: [Person] = [Person(name: "Ann Lee", phone: "555-0100"), Person(name: "Bo Chan", phone: nil), Person(name: "Cy Wong", phone: "555-0102")]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(status)
                .font(.system(size: 18))
            PersonListView(items: personItems, columns: 1, onSelect: onPersonSelect)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
            .padding(8)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func onPersonSelect(_ item: Person) {
        status = item.name
    }
}
