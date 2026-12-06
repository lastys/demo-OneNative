package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class GroupMuteSettingManager {
    val defaults = UserDefaults(suiteName = "group.bark")
    var settings: Map<String, java.util.Date> = emptyMap()
        set(value) {
            field = value
            settingsDidSet()
        }
    private fun settingsDidSet() {
        defaults?.set(settings, forKey = kGroupMuteSettingKey)
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'dictionary'. Original Kotlin as generated:
    // init {
    // run {
    // val settings = defaults?.dictionary(forKey = kGroupMuteSettingKey) as? Map<String, Date>
    // if (settings != null) {
    // this.settings = settings
    // }
    // }
    // for (setting in settings) {
    // if (setting.value < Date()) {
    // this.settings.removeValue(forKey = setting.key)
    // }
    // }
    // }
    init { }
}

val kGroupMuteSettingKey = "groupMuteSettings"

