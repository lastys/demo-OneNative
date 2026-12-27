package com.onenative.ri256.screens

import com.onenative.ri256.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class AppDelegate {
    fun showSaved() {
        Ri256Router.saved()
    }
    fun showRefused() {
        Ri256Router.refused()
    }
    fun showFailure() {
        Ri256Router.failed(Ri256Failure.offline)
    }
    fun openHelp() {
        Ri256Router.openHelp()
    }
    fun openTopic() {
        Ri256Router.openTopic("Payments")
    }
    fun closeHelp() {
        Ri256Router.close()
    }
    companion object {
        val shared: AppDelegate = AppDelegate()
    }
}

