// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

/** Swift's `URL(string:)`: a `Uri`, or null for text that is no URL (Android's `Uri.parse` takes anything) (remaining-issues 26). */
fun swiftUrl(string: String): android.net.Uri? = if (runCatching { java.net.URI(string) }.isSuccess) android.net.Uri.parse(string) else null
