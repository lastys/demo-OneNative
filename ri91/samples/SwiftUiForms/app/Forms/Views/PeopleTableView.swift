import SwiftUI

struct PeopleTableView: View {
    struct Person: Identifiable {
        let id = UUID()
        let name: String
        let age: Int
    }

    let people = [Person(name: "Ann", age: 31), Person(name: "Bo", age: 24)]
    @State private var order = [KeyPathComparator(\Person.name)]

    var body: some View {
        Table(people, sortOrder: $order) {
            TableColumn("Name", value: \.name)
            TableColumn("Age") { person in
                Text("\(person.age)")
            }
        }
    }
}
