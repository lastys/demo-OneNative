package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class BarkProgressHUD {
    companion object {
        fun displayDuration(`for`: String?): TimeInterval {
            val string = `for`
            return min(((string ?: "").utf8.count()).toDouble() * 0.06 + 0.5, 5.0)
        }
    }
}

class ProgressHUD {
    companion object {
        fun show() {
            Hud.show()
        }
        fun showWithClearMask() {
            Hud.show()
        }
        fun dismiss() {
            Hud.dismiss()
        }
        fun showWithStatus(status: String?) {
            Hud.showWithStatus(status)
        }
        fun success(status: String?) {
            Hud.success(status)
        }
        fun error(status: String?) {
            Hud.error(status)
        }
        fun inform(status: String?) {
            Hud.info(status)
        }
    }
}

fun HUDSuccess(status: String?) {
    ProgressHUD.success(status ?: "")
}
fun HUDError(status: String?) {
    ProgressHUD.error(status ?: "")
}
fun HUDInform(status: String?) {
    ProgressHUD.inform(status ?: "")
}
fun HUDShow() {
    ProgressHUD.show()
}
fun HUDShowWithStatus(status: String?) {
    ProgressHUD.showWithStatus(status)
}
fun HUDDismiss() {
    ProgressHUD.dismiss()
}

