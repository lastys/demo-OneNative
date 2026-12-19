package com.example.ratios

import android.app.Activity
import android.util.Log
import android.view.ViewGroup
import android.widget.TextView

/**
 * ri-47, ri-48, ri-49: logs every child of the screen's ConstraintLayout with its frame in dp (tag OneNativeFrames), so a capture also has the views that
 * end up off the screen, which `uiautomator dump` leaves out. Not part of the sample's layout or behaviour.
 */
fun Activity.logFrames(screen: String) {
    val root = (findViewById<ViewGroup>(android.R.id.content)).getChildAt(0) as ViewGroup
    root.post {
        val density = resources.displayMetrics.density
        Log.i("OneNativeFrames", "$screen root ${root.width / density} ${root.layoutDirection}")
        for (i in 0 until root.childCount) {
            val v = root.getChildAt(i)
            val label = (v as? TextView)?.text?.toString() ?: v.contentDescription?.toString() ?: continue
            Log.i("OneNativeFrames", "$screen $label ${v.left / density} ${v.top / density} ${v.width / density} ${v.height / density}")
        }
    }
}
