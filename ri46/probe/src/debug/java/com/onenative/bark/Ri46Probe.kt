package com.onenative.bark

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import com.onenative.bark.support.Hud

/**
 * ri-46 probe (debug builds only, not OneNative output). The converted Bark never reaches its spinner from the UI on Android:
 * the one `SVProgressHUD.show()` of the iOS app is behind the donation rows, which are not shown (in-app purchases are not translated).
 * This receiver calls the converted `Hud` the way the generated code does, so the real HudHost of the app shell can be seen on a device:
 *   adb shell am broadcast -n com.onenative.bark/.Ri46Probe --es hud show|status|dismiss [--es status "text"]
 */
class Ri46Probe : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        when (intent.getStringExtra("hud")) {
            "show" -> Hud.show()
            "status" -> Hud.showWithStatus(intent.getStringExtra("status"))
            "dismiss" -> Hud.dismiss()
        }
    }
}
