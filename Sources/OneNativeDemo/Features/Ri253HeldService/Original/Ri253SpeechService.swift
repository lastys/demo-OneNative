import AVFoundation

/// ri-253: a class of the app that owns the device's speech engine, as the services probe of ticket 233 has. `made` counts the services made since the app started.
final class Ri253SpeechService {
    static var made = 0
    let number = Ri253SpeechService.next()
    private let synthesizer = AVSpeechSynthesizer()

    static func next() -> Int {
        made += 1
        return made
    }

    func say(_ text: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synthesizer.speak(utterance)
    }

    func stop() {
        synthesizer.stopSpeaking(at: .immediate)
    }

    var isSpeaking: Bool { synthesizer.isSpeaking }
}
