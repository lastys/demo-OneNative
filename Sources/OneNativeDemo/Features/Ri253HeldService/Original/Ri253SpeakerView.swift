import SwiftUI

/// ri-253: a view that holds the speech service in a plain constant. Redraw changes the view's state, so the screen is drawn again; Stop has to stop what Say started.
struct Ri253SpeakerView: View {
    private let service = Ri253SpeechService()
    @State private var redraws = 0
    @State private var status = "Not checked"

    var body: some View {
        VStack(spacing: 16) {
            Text("Redraws: \(redraws)")
            Text(status)
            Button("Say") {
                service.say("One, two, three, four, five, six, seven, eight, nine, ten, eleven, twelve, thirteen, fourteen, fifteen, sixteen, seventeen, eighteen, nineteen, twenty.")
            }
            Button("Redraw") {
                redraws += 1
            }
            Button("Stop") {
                service.stop()
            }
            Button("Check") {
                status = "Service \(service.number) of \(Ri253SpeechService.made), speaking: \(service.isSpeaking ? "yes" : "no")"
            }
        }
        .padding()
    }
}
