// onenative:generated-runtime
package com.onenative.ri325.screens

import com.onenative.ri325.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import android.content.ClipData
import android.content.Intent
import android.net.Uri
import androidx.core.content.FileProvider
import androidx.core.text.HtmlCompat
import java.io.File
import java.util.UUID

/** How the user left the mail. Android does not say whether it was sent, so it is always [unknown], or [failed] when there is no mail app. */
class MFMailComposeResult private constructor(val rawValue: Int) {
    companion object {
        val cancelled = MFMailComposeResult(0)
        val saved = MFMailComposeResult(1)
        val sent = MFMailComposeResult(2)
        val failed = MFMailComposeResult(3)
        val unknown = MFMailComposeResult(-1)
    }
}

/** As [MFMailComposeResult], for a text message. */
class MessageComposeResult private constructor(val rawValue: Int) {
    companion object {
        val cancelled = MessageComposeResult(0)
        val sent = MessageComposeResult(1)
        val failed = MessageComposeResult(2)
        val unknown = MessageComposeResult(-1)
    }
}

class MFMailComposeError(message: String) : Exception(message)

interface MFMailComposeViewControllerDelegate {
    fun mailComposeControllerDidFinishWith(controller: MFMailComposeViewController, result: MFMailComposeResult, error: Throwable?) {}
}

interface MFMessageComposeViewControllerDelegate {
    fun messageComposeViewControllerDidFinishWith(controller: MFMessageComposeViewController, result: MessageComposeResult)
}

private fun canOpen(uri: String) = Intent(Intent.ACTION_SENDTO, Uri.parse(uri)).resolveActivity(OneNativeActivity.context.packageManager) != null

/**
 * Swift's `MFMailComposeViewController`: the phone's mail app with the mail filled in. A mail with attachments is `ACTION_SEND` (several: `ACTION_SEND_MULTIPLE`) with a `mailto:` selector, so only the mail apps are offered:
 * each attachment is a file in the app's cache, given to the mail app through the app's FileProvider with a read grant.
 */
class MFMailComposeViewController  : OneNativeSystemController() {
    var mailComposeDelegate: MFMailComposeViewControllerDelegate? = null
    private var to: List<String> = emptyList()
    private var cc: List<String> = emptyList()
    private var bcc: List<String> = emptyList()
    private var subject = ""
    private var body: CharSequence = ""
    private val attachments = mutableListOf<Attachment>()

    private class Attachment(val data: ByteArray, val mimeType: String, val fileName: String)

    fun setToRecipients(toRecipients: List<String>?) { to = toRecipients.orEmpty() }
    fun setCcRecipients(ccRecipients: List<String>?) { cc = ccRecipients.orEmpty() }
    fun setBccRecipients(bccRecipients: List<String>?) { bcc = bccRecipients.orEmpty() }
    fun setSubject(subject: String) { this.subject = subject }
    fun setMessageBody(body: String, isHTML: Boolean) { this.body = if (isHTML) HtmlCompat.fromHtml(body, HtmlCompat.FROM_HTML_MODE_COMPACT) else body }
    fun addAttachmentData(attachment: ByteArray, mimeType: String, fileName: String) { attachments += Attachment(attachment, mimeType, fileName) }

    private fun Intent.filled() = apply {
        if (to.isNotEmpty()) putExtra(Intent.EXTRA_EMAIL, to.toTypedArray())
        if (cc.isNotEmpty()) putExtra(Intent.EXTRA_CC, cc.toTypedArray())
        if (bcc.isNotEmpty()) putExtra(Intent.EXTRA_BCC, bcc.toTypedArray())
        if (subject.isNotEmpty()) putExtra(Intent.EXTRA_SUBJECT, subject)
        if (body.isNotEmpty()) putExtra(Intent.EXTRA_TEXT, body)
    }

    internal fun intent(): Intent {
        if (attachments.isEmpty()) return Intent(Intent.ACTION_SENDTO, Uri.parse("mailto:")).filled()
        val context = OneNativeActivity.context
        // a folder of its own for each mail, so two attachments with one name do not overwrite each other
        val folder = File(context.cacheDir, "onenative_mail/" + UUID.randomUUID()).apply { mkdirs() }
        val uris = attachments.mapIndexed { i, attachment ->
            val name = attachment.fileName.substringAfterLast('/').ifEmpty { "attachment" }
            val file = File(File(folder, i.toString()).apply { mkdirs() }, name).apply { writeBytes(attachment.data) }
            FileProvider.getUriForFile(context, context.packageName + ".onenative.fileprovider", file)
        }
        return Intent(if (uris.size == 1) Intent.ACTION_SEND else Intent.ACTION_SEND_MULTIPLE).filled().apply {
            type = attachments.map { it.mimeType }.distinct().singleOrNull() ?: "*/*"
            if (uris.size == 1) putExtra(Intent.EXTRA_STREAM, uris[0]) else putParcelableArrayListExtra(Intent.EXTRA_STREAM, ArrayList(uris))
            clipData = ClipData.newRawUri("", uris[0]).also { clip -> uris.drop(1).forEach { clip.addItem(ClipData.Item(it)) } }
            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            selector = Intent(Intent.ACTION_SENDTO, Uri.parse("mailto:"))
        }
    }

    override fun open() {
        val opened = OneNativeActivity.open(intent()) { finish { mailComposeDelegate?.mailComposeControllerDidFinishWith(this, MFMailComposeResult.unknown, null) } }
        if (!opened) finish { mailComposeDelegate?.mailComposeControllerDidFinishWith(this, MFMailComposeResult.failed, MFMailComposeError("There is no mail app.")) }
    }

    companion object { fun canSendMail() : Boolean = canOpen("mailto:") }
}

/** Swift's `MFMessageComposeViewController`: the phone's messages app with the message filled in. */
class MFMessageComposeViewController  : OneNativeSystemController() {
    var messageComposeDelegate: MFMessageComposeViewControllerDelegate? = null
    var recipients: List<String>? = null
    var body: String? = null

    internal fun intent() = Intent(Intent.ACTION_SENDTO, Uri.parse("smsto:" + recipients.orEmpty().joinToString(";") { Uri.encode(it) })).apply { body?.let { putExtra("sms_body", it) } }

    override fun open() {
        val opened = OneNativeActivity.open(intent()) { finish { messageComposeDelegate?.messageComposeViewControllerDidFinishWith(this, MessageComposeResult.unknown) } }
        if (!opened) finish { messageComposeDelegate?.messageComposeViewControllerDidFinishWith(this, MessageComposeResult.failed) }
    }

    companion object { fun canSendText() : Boolean = canOpen("smsto:") }
}
