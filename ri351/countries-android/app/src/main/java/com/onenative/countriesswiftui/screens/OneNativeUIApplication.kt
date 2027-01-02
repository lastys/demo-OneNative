// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

/** Swift's `UIApplication` outside UIKit app mode: opening a URL from the application context (remaining-issues 26). */
object UIApplication {
    const val openSettingsURLString = "app-settings:"
    const val keyboardWillShowNotification = "UIKeyboardWillShowNotification"
    const val keyboardWillHideNotification = "UIKeyboardWillHideNotification"
    val shared: UIApplication get() = this

    fun open(url: android.net.Uri, options: Map<String, Any> = emptyMap(), completionHandler: ((Boolean) -> Unit)? = null) {
        val context = OneNativeAppContext.application
        val intent = if (url.toString() == openSettingsURLString)
            android.content.Intent(android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS, android.net.Uri.fromParts("package", context.packageName, null))
        else android.content.Intent(android.content.Intent.ACTION_VIEW, url)
        intent.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK)
        val opened = runCatching { context.startActivity(intent) }.isSuccess
        completionHandler?.invoke(opened)
    }
}
