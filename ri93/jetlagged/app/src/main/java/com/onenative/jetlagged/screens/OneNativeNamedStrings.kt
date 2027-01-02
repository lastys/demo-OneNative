// onenative:generated-runtime
package com.onenative.jetlagged.screens

import com.onenative.jetlagged.R
/** The app's string with this [name] (`"app_name"` is `R.string.app_name`); the name when there is none. */
fun namedString(name: String): String {
    val context = OneNativeAppContext.application
    val id = context.resources.getIdentifier(name, "string", context.packageName)
    return if (id == 0) name else context.getString(id)
}
