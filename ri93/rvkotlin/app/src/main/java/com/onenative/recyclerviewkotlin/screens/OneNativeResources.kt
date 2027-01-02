// onenative:generated-runtime
package com.onenative.recyclerviewkotlin.screens

import com.onenative.recyclerviewkotlin.R
/** The app's strings, found by their name (`"app_name"` is `R.string.app_name`); a name without a string is given back. */
class Resources private constructor() {
    fun getString(name: String): String {
        val context = OneNativeAppContext.application
        val id = context.resources.getIdentifier(name, "string", context.packageName)
        return if (id == 0) name else context.getString(id)
    }

    companion object {
        val main = Resources()
    }
}
