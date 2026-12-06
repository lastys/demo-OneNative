package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class CryptoSettingManager {
    val defaults = UserDefaults(suiteName = "group.bark")
    init {
        
    }
    var fields: CryptoSettingFields?
        get() {
            val data = defaults?.value(forKey = "cryptoSettingFields") as? Data
            if (data == null) {
                return null
            }
            val fields = runCatching { JSONDecoder().decode(CryptoSettingFields::class, data) }.getOrNull()
            if (fields == null) {
                return null
            }
            return fields
        }
        set(value) {
            val value = value
            if (value == null) {
                defaults?.removeObject(forKey = "cryptoSettingFields")
                return
            }
            val encoded = runCatching { JSONEncoder().encode(value) }.getOrNull()
            if (encoded == null) {
                return
            }
            defaults?.set(encoded, forKey = "cryptoSettingFields")
        }
    companion object {
        val shared = CryptoSettingManager()
    }
}

