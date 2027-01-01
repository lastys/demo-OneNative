import SwiftData
import SwiftUI

struct TripsView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Trip.name) private var trips: [Trip]

    var body: some View {
        List {
            ForEach(trips) { trip in
                Text(trip.name)
            }
            .onDelete { offsets in
                for index in offsets {
                    context.delete(trips[index])
                }
            }
        }
        .toolbar {
            Button("Add") {
                context.insert(Trip(name: "New"))
            }
        }
    }
}
