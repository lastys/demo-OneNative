package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class CryptoSettingRelay {
    lateinit var fields: BehaviorRelay<CryptoSettingFields?>
    init {
        this.fields = BehaviorRelay<CryptoSettingFields?>(value = CryptoSettingManager.shared.fields)
        this.fields.asObservable().onEach { `val` -> CryptoSettingManager.shared.fields = `val` }.launchIn(AppScope)
    }
    companion object {
        val shared = CryptoSettingRelay()
    }
}

