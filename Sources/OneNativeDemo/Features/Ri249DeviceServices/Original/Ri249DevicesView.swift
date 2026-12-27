import MessageUI
import SwiftUI

/// ri-249: one screen with each check of ticket 249's phone run.
struct Ri249DevicesView: View {
    @StateObject private var book = Ri249ContactBook()
    @StateObject private var agenda = Ri249Agenda()
    @State private var pickingContact = false
    @State private var pickingNumber = false
    @State private var mailing = false
    @State private var picked = "No contact picked"
    @State private var number = "No number picked"

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text(book.message)
                Button("Ask for the contacts") { book.ask() }
                Button("Save a test contact") { book.add() }
                Button("Count the test contacts") { book.countTests() }
                Button("Rename the test contact") { book.rename() }
                Button("Delete the test contacts") { book.removeAll() }
                Text(agenda.message)
                Button("Ask for the calendar") { agenda.ask() }
                Button("Count today's events") { agenda.countToday() }
                Text(picked)
                Button("Pick a contact") { pickingContact = true }
                Text(number)
                Button("Pick a number") { pickingNumber = true }
                Button("Mail a report") { mailing = true }
                    .disabled(!MFMailComposeViewController.canSendMail())
            }
            .padding()
        }
        .sheet(isPresented: $pickingContact) { Ri249ContactPicker(name: $picked) }
        .sheet(isPresented: $pickingNumber) { Ri249NumberPicker(number: $number) }
        .sheet(isPresented: $mailing) { Ri249AttachedMail(data: Data("name,count\nri249,1\n".utf8)) }
    }
}
