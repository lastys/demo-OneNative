package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun String.urlEncoded(): String {
    val encodeUrlString = this.addingPercentEncoding(withAllowedCharacters = CharacterSet.urlQueryAllowed)
    return encodeUrlString ?: ""
}
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `removingPercentEncoding`, which has no Android counterpart in this project. Original Kotlin as generated:
// fun String.urlDecoded(): String {
// return this.removingPercentEncoding ?: ""
// }
fun String.urlDecoded(): String {
    TODO("Port from Swift: urlDecoded")
}

val String.bold: NSAttributedString
    get() = NSMutableAttributedString(string = this, attributes = mapOf(NSAttributedString.Key.font to UIFont.boldSystemFont(ofSize = UIFont.systemFontSize)))
val String.underline: NSAttributedString
    get() = NSAttributedString(string = this, attributes = mapOf(NSAttributedString.Key.underlineStyle to NSUnderlineStyle.single.rawValue))
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `NSNumber`, which has no Android counterpart in this project. Original Kotlin as generated:
// val String.strikethrough: NSAttributedString
// get() = NSAttributedString(string = this, attributes = mapOf(NSAttributedString.Key.strikethroughStyle to NSNumber(value = NSUnderlineStyle.single.rawValue as Int)))
val String.strikethrough: NSAttributedString
    get() = TODO("Port from Swift: strikethrough")
// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Cannot infer type for this parameter. Please specify it explicitly. Original Kotlin as generated:
// val String.italic: NSAttributedString
// get() = NSMutableAttributedString(string = this, attributes = mapOf(NSAttributedString.Key.font to UIFont.italicSystemFont(ofSize = UIFont.systemFontSize)))
val String.italic: NSAttributedString
    get() = TODO("Port from Swift: italic")
fun String.colored(with: UIColor): NSAttributedString {
    return NSMutableAttributedString(string = this, attributes = mapOf(NSAttributedString.Key.foregroundColor to with))
}

// ONENATIVE-REVIEW (confidence: low): not translated — its signature uses parameter `_ arguments: any CVarArg...`. Original Swift:
// func format(_ arguments: any CVarArg...) -> String {
//     return String(format: self, arguments)
// }
// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'CVarArg'. Original Kotlin as generated:
// fun String.format(arguments: List<CVarArg>): String {
// TODO("Port from Swift: format")
// }
// (no replacement emitted: it clashed with another declaration)

// ONENATIVE-REVIEW (confidence: low): not translated — it uses `NSLocalizedString`, which has no Android counterpart in this project. Original Kotlin as generated:
// val String.localized: String
// get() = NSLocalizedString(this, comment = "")
// ONENATIVE-REVIEW (confidence: low): not translated — its signature uses parameter `with arguments: CVarArg...`. Original Swift:
// func localized(with arguments: CVarArg...) -> String {
//     return String(format: NSLocalizedString(self, comment: ""), arguments: arguments)
// }
// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'CVarArg'. Original Kotlin as generated:
// fun String.localized(with: List<CVarArg>): String {
// TODO("Port from Swift: localized")
// }
// (no replacement emitted: it clashed with another declaration)

