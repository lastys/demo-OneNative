package com.onenative.bark.screens

import com.onenative.bark.support.*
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
fun String.urlDecoded(): String {
    return this.removingPercentEncoding ?: ""
}

val String.bold: NSAttributedString
    get() = NSMutableAttributedString(string = this, attributes = mapOf(NSAttributedString.Key.font to UIFont.boldSystemFont(ofSize = UIFont.systemFontSize)))
val String.underline: NSAttributedString
    get() = NSAttributedString(string = this, attributes = mapOf(NSAttributedString.Key.underlineStyle to NSUnderlineStyle.single.rawValue))
val String.strikethrough: NSAttributedString
    get() = NSAttributedString(string = this, attributes = mapOf(NSAttributedString.Key.strikethroughStyle to NSNumber(value = NSUnderlineStyle.single.rawValue as Int)))
val String.italic: NSAttributedString
    get() = NSMutableAttributedString(string = this, attributes = mapOf(NSAttributedString.Key.font to UIFont.italicSystemFont(ofSize = UIFont.systemFontSize)))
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

// `String.localized` (NSLocalizedString(self, comment:)) is the support library's, which reads the app's string catalog
// ONENATIVE-REVIEW (confidence: low): not translated — its signature uses parameter `with arguments: CVarArg...`. Original Swift:
// func localized(with arguments: CVarArg...) -> String {
//     return String(format: NSLocalizedString(self, comment: ""), arguments: arguments)
// }
// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'CVarArg'. Original Kotlin as generated:
// fun String.localized(with: List<CVarArg>): String {
// TODO("Port from Swift: localized")
// }
// (no replacement emitted: it clashed with another declaration)

