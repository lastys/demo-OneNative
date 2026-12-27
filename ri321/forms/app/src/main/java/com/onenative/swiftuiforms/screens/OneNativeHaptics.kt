// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import android.content.Context
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager

/** UIKit's feedback generators: a short vibration, stronger for a stronger style. */
object OneNativeHaptics {
    private fun play(millis: Long, amplitude: Int) {
        val context = OneNativeAppContext.application
        val vibrator = (if (Build.VERSION.SDK_INT >= 31) (context.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as? VibratorManager)?.defaultVibrator
            else @Suppress("DEPRECATION") (context.getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator)) ?: return
        if (!vibrator.hasVibrator()) return
        if (Build.VERSION.SDK_INT >= 26) vibrator.vibrate(VibrationEffect.createOneShot(millis, amplitude))
        else @Suppress("DEPRECATION") vibrator.vibrate(millis)
    }

    fun selection() = play(5, 40)

    fun impact(style: String, intensity: Number = 1) {
        val (millis, amplitude) = when (style) {
            "light" -> 10L to 60
            "heavy" -> 30L to 255
            "soft" -> 10L to 40
            "rigid" -> 15L to 200
            else -> 20L to 120
        }
        play(millis, (amplitude * intensity.toDouble()).toInt().coerceIn(1, 255))
    }

    fun notification(type: String) = when (type) {
        "error" -> play(60, 255)
        "warning" -> play(40, 180)
        else -> play(25, 140)
    }
}
