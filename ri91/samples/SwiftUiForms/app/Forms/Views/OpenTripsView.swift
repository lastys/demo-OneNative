import SwiftData
import SwiftUI

struct OpenTripsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<Trip> { !$0.done }, sort: \Trip.name) private var trips: [Trip]

    var body: some View {
        List {
            ForEach(trips) { trip in
                Text(trip.name)
            }
            .onDelete(perform: deleteTrips)
        }
        .toolbar {
            Button("Add", action: addTrip)
        }
    }

    private func addTrip() {
        withAnimation {
            let trip = Trip(name: "New")
            modelContext.insert(trip)
        }
    }

    private func deleteTrips(offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(trips[index])
        }
    }
}
