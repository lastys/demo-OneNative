package com.onenative.ri249.screens

// onenative:compiler-checked
import androidx.compose.runtime.Composable

private class Ri249AttachedMail(val data: ByteArray) {
    fun makeUIViewController(): MFMailComposeViewController {
        val composer = MFMailComposeViewController()
        composer.setToRecipients(listOf("ri249@example.com"))
        composer.setSubject("ri-249 report")
        composer.setMessageBody("The report is attached.", false)
        composer.addAttachmentData(data, "text/csv", "ri249-report.csv")
        return composer
    }
}

/** `Ri249AttachedMail` (Ri249Mail.swift): it opens the other app, and calls [onDismissRequest] when the user is back. */
@Composable
fun Ri249AttachedMailScreen(data: ByteArray, onDismissRequest: (() -> Unit)? = null) {
    OneNativeSystemScreen(onDismissRequest ?: {}) {
        Ri249AttachedMail(data).makeUIViewController()
    }
}
