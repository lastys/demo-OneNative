// onenative:generated-runtime
package com.onenative.ri253before.screens

import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import java.util.Locale

// AVFoundation's speech synthesizer on Android's TextToSpeech (remaining-issues 233), with Apple's names.

const val AVSpeechUtteranceMinimumSpeechRate = 0f
const val AVSpeechUtteranceDefaultSpeechRate = 0.5f
const val AVSpeechUtteranceMaximumSpeechRate = 1f

enum class AVSpeechBoundary { immediate, word }

enum class AVSpeechSynthesisVoiceQuality { default, enhanced, premium }

/** A voice: a language (`en-US`), or one of the voices the device has. */
class AVSpeechSynthesisVoice private constructor(val identifier: String, val language: String, val name: String, val quality: AVSpeechSynthesisVoiceQuality) {
    constructor(language: String?) : this("", language ?: currentLanguageCode(), language ?: currentLanguageCode(), AVSpeechSynthesisVoiceQuality.default)

    companion object {
        fun currentLanguageCode(): String = Locale.getDefault().toLanguageTag()

        /** The voices installed on the device; empty until Android's speech engine has started. */
        fun speechVoices(): List<AVSpeechSynthesisVoice> = OneNativeSpeechEngine.voices().map {
            AVSpeechSynthesisVoice(it.name, it.locale.toLanguageTag(), it.name, if (it.quality >= android.speech.tts.Voice.QUALITY_HIGH) AVSpeechSynthesisVoiceQuality.enhanced else AVSpeechSynthesisVoiceQuality.default)
        }
    }
}

class AVSpeechUtterance(string: String) {
    val speechString: String = string
    var voice: AVSpeechSynthesisVoice? = null
    var rate: Float = AVSpeechUtteranceDefaultSpeechRate
    var pitchMultiplier: Float = 1f
    var volume: Float = 1f
    var preUtteranceDelay: Double = 0.0
    var postUtteranceDelay: Double = 0.0
}

/** iOS speaks from 0 to 1 and normally at 0.5; Android's normal speed is 1. */
internal object OneNativeSpeechRate {
    fun toAndroid(rate: Float): Float = (rate.coerceIn(AVSpeechUtteranceMinimumSpeechRate, AVSpeechUtteranceMaximumSpeechRate) / AVSpeechUtteranceDefaultSpeechRate).coerceAtLeast(0.1f)
}

interface AVSpeechSynthesizerDelegate {
    fun speechSynthesizerDidStart(synthesizer: AVSpeechSynthesizer, utterance: AVSpeechUtterance) {}
    fun speechSynthesizerDidFinish(synthesizer: AVSpeechSynthesizer, utterance: AVSpeechUtterance) {}
    fun speechSynthesizerDidPause(synthesizer: AVSpeechSynthesizer, utterance: AVSpeechUtterance) {}
    fun speechSynthesizerDidContinue(synthesizer: AVSpeechSynthesizer, utterance: AVSpeechUtterance) {}
    fun speechSynthesizerDidCancel(synthesizer: AVSpeechSynthesizer, utterance: AVSpeechUtterance) {}
}

/** The app's one speech engine: it starts when something is first spoken, and what is asked of it before it has started waits. */
internal object OneNativeSpeechEngine {
    private val main = Handler(Looper.getMainLooper())
    private val waiting = mutableListOf<(TextToSpeech?) -> Unit>()
    private var ready = false
    private var failed = false
    private var number = 0
    private var speaking: Pair<String, AVSpeechSynthesizer>? = null
    private var engine: TextToSpeech? = null

    private fun start() {
        if (engine != null) return
        engine = TextToSpeech(OneNativeAppContext.application) { status -> main.post { started(status == TextToSpeech.SUCCESS) } }
    }

    private fun started(success: Boolean) {
        ready = success
        failed = !success
        if (success) engine?.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
            override fun onStart(utteranceId: String) = tell(utteranceId) { it.started() }
            override fun onDone(utteranceId: String) = tell(utteranceId) { it.ended() }
            @Deprecated("Deprecated in Java") override fun onError(utteranceId: String) = tell(utteranceId) { it.ended() }
            override fun onError(utteranceId: String, errorCode: Int) = tell(utteranceId) { it.ended() }
            override fun onRangeStart(utteranceId: String, start: Int, end: Int, frame: Int) = tell(utteranceId) { it.reached(start) }
        })
        val calls = waiting.toList()
        waiting.clear()
        calls.forEach { it(if (success) engine else null) }
    }

    /** What the engine reports, on the main thread, and only of what is still being spoken. */
    private fun tell(utteranceId: String, what: (AVSpeechSynthesizer) -> Unit) {
        main.post { speaking?.let { (id, synthesizer) -> if (id == utteranceId) what(synthesizer) } }
    }

    fun voices(): List<android.speech.tts.Voice> {
        start()
        return if (ready) engine?.voices?.toList().orEmpty() else emptyList()
    }

    /** Speaks [text], a part of [utterance], for [synthesizer]. */
    fun speak(synthesizer: AVSpeechSynthesizer, utterance: AVSpeechUtterance, text: String, first: Boolean) {
        val id = "onenative-${number++}"
        speaking = id to synthesizer
        val call = fun(started: TextToSpeech?) {
            if (speaking?.first != id) return   // stopped while the engine was starting
            if (started == null) { synthesizer.ended(); return }
            val voice = utterance.voice
            val named = voice?.identifier?.takeIf { it.isNotEmpty() }?.let { wanted -> started.voices?.firstOrNull { it.name == wanted } }
            if (named != null) started.voice = named else started.language = Locale.forLanguageTag(voice?.language ?: AVSpeechSynthesisVoice.currentLanguageCode())
            started.setSpeechRate(OneNativeSpeechRate.toAndroid(utterance.rate))
            started.setPitch(utterance.pitchMultiplier.coerceIn(0.5f, 2f))
            var queue = TextToSpeech.QUEUE_FLUSH
            if (first && utterance.preUtteranceDelay > 0) {
                started.playSilentUtterance((utterance.preUtteranceDelay * 1000).toLong(), queue, "$id-before")
                queue = TextToSpeech.QUEUE_ADD
            }
            val volume = Bundle().apply { putFloat(TextToSpeech.Engine.KEY_PARAM_VOLUME, utterance.volume.coerceIn(0f, 1f)) }
            if (started.speak(text, queue, volume, id) != TextToSpeech.SUCCESS) main.post { if (speaking?.first == id) synthesizer.ended() }
        }
        start()
        if (ready) call(engine) else if (failed) main.post { call(null) } else waiting.add(call)
    }

    fun silence(synthesizer: AVSpeechSynthesizer) {
        if (speaking?.second !== synthesizer) return
        speaking = null
        if (ready) engine?.stop()
    }
}

/** `AVSpeechSynthesizer`: what it is given to speak is spoken in order. Call it on the main thread, as on iOS. */
class AVSpeechSynthesizer {
    var delegate: AVSpeechSynthesizerDelegate? = null
    private val main = Handler(Looper.getMainLooper())
    private val queue = ArrayDeque<AVSpeechUtterance>()
    private var current: AVSpeechUtterance? = null
    private var from = 0       // where in the text the part being spoken begins
    private var position = 0   // where in the text the voice is
    private var told = false

    val isSpeaking: Boolean get() = current != null
    var isPaused = false
        private set

    fun speak(utterance: AVSpeechUtterance) {
        queue.add(utterance)
        if (current == null) next()
    }

    private fun next() {
        val utterance = queue.removeFirstOrNull() ?: return
        current = utterance
        from = 0
        position = 0
        told = false
        if (!isPaused) say()
    }

    private fun say() {
        val utterance = current ?: return
        from = position
        OneNativeSpeechEngine.speak(this, utterance, utterance.speechString.substring(from), first = !told)
    }

    internal fun started() {
        val utterance = current ?: return
        if (told) return
        told = true
        delegate?.speechSynthesizerDidStart(this, utterance)
    }

    /** The voice has reached the character [start] of the part being spoken. */
    internal fun reached(start: Int) { position = from + start }

    internal fun ended() {
        val utterance = current ?: return
        val finish = Runnable {
            if (current !== utterance) return@Runnable
            current = null
            delegate?.speechSynthesizerDidFinish(this, utterance)
            if (current == null) next()
        }
        OneNativeSpeechEngine.silence(this)
        if (utterance.postUtteranceDelay > 0) main.postDelayed(finish, (utterance.postUtteranceDelay * 1000).toLong()) else finish.run()
    }

    /** Android's engine cannot pause: it is stopped, and [continueSpeaking] speaks on from the word it had reached (from the beginning before Android 8). */
    @Suppress("UNUSED_PARAMETER")
    fun pauseSpeaking(at: AVSpeechBoundary): Boolean {
        val utterance = current ?: return false
        if (isPaused) return false
        isPaused = true
        OneNativeSpeechEngine.silence(this)
        delegate?.speechSynthesizerDidPause(this, utterance)
        return true
    }

    fun continueSpeaking(): Boolean {
        if (!isPaused) return false
        isPaused = false
        val utterance = current ?: return true
        delegate?.speechSynthesizerDidContinue(this, utterance)
        say()
        return true
    }

    /** Stops, and forgets what was waiting. */
    @Suppress("UNUSED_PARAMETER")
    fun stopSpeaking(at: AVSpeechBoundary): Boolean {
        queue.clear()
        isPaused = false
        val utterance = current ?: return false
        current = null
        OneNativeSpeechEngine.silence(this)
        delegate?.speechSynthesizerDidCancel(this, utterance)
        return true
    }
}
