package com.onenative.ri256.screens

import com.onenative.ri256.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri256Router {
    companion object {
        fun saved() {
            ShellMessages.showMessage(message = "ri-256: saved, from a helper")
        }
        fun refused() {
            ShellMessages.showError(message = "ri-256: refused, from a helper")
        }
        fun failed(error: Throwable) {
            ShellMessages.showError(error = error)
        }
        fun openHelp() {

            ShellNavigation.push("Ri256HelpViewController")
        }
        // ONENATIVE-REVIEW (confidence: low): not translated — it opens `Ri256HelpViewController` from outside a screen and gives the controller values before it is shown (`vc.topic`): the navigation host opens a screen of the storyboard by its route alone (remaining-issues 331). Original Kotlin as generated:
        // fun openTopic(topic: String) {
        // val vc = AppDelegate.shared.mainViewController?.storyboard?.instantiateViewController(identifier = "help_vc") as Ri256HelpViewController
        // vc.topic = topic
        // AppDelegate.shared.mainNavigationController?.pushViewController(vc, animated = true)
        // }
        fun openTopic(topic: String) {
            TODO("Port from Swift: openTopic")
        }
        fun close() {
            ShellNavigation.pop()
        }
    }
}

