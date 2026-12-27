package com.onenative.ri253before.screens

class Ri253SpeechService {
    val number = Ri253SpeechService.next()
    val synthesizer = AVSpeechSynthesizer()
    val isSpeaking: Boolean
        get() = synthesizer.isSpeaking
    fun say(text: String) {
        val utterance = AVSpeechUtterance(string = text)
        utterance.voice = AVSpeechSynthesisVoice(language = "en-US")
        synthesizer.speak(utterance)
    }
    fun stop() {
        synthesizer.stopSpeaking(at = AVSpeechBoundary.immediate)
    }
    companion object {
        var made = 0
        fun next(): Int {
            made += 1
            return made
        }
    }
}

