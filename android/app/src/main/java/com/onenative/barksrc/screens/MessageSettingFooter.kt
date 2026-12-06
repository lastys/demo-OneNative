package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class MessageSettingFooter {
    var openLinkHandler: ((String) -> Unit)? = null
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init() {
    //     super.init(frame: CGRect(x: 0, y: 0, width: 0, height: 80), textContainer: .none)
    //     self.backgroundColor = UIColor.clear
    //     self.isEditable = false
    //     self.delegate = self
    // 
    //     // 版本号
    //     let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? ""
    //     // build号
    //     let buildVersion = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? ""
    // 
    //     let attr = NSMutableAttributedString(string: "\("version".localized) \(appVersion) (\(buildVersion))\n", attributes: [.font: UIFont.preferredFont(ofSize: 12), .foregroundColor: BKColor.grey.darken1])
    //     attr.append(NSAttributedString(string: "privacyPolicy".localized, attributes: [.link: "privacyPolicy"]))
    //     attr.append(NSAttributedString(string: "  ·  "))
    //     attr.append(NSAttributedString(string: "userAgreement".localized, attributes: [.link: "userAgreement"]))
    //     attr.append(NSAttributedString(string: "  ·  "))
    //     attr.append(NSAttributedString(string: "restoreSubscription".localized, attributes: [.link: "restoreSubscription"]))
    // 
    //     let style = NSMutableParagraphStyle()
    //     style.lineSpacing = 6
    //     attr.addAttribute(.paragraphStyle, value: style, range: NSRange(location: 0, length: attr.length))
    // 
    //     self.attributedText = attr
    //     self.linkTextAttributes = [.foregroundColor: BKColor.grey.darken1, .underlineStyle: NSUnderlineStyle.single.rawValue, .font: UIFont.preferredFont(ofSize: 12)]
    //     self.textAlignment = .center
    // }
    // ONENATIVE-REVIEW (confidence: low): not translated — it uses `NSRange`, which has no Android counterpart in this project. Original Kotlin as generated:
    // fun textView(textView: UITextView, shouldInteractWith: android.net.Uri, `in`: NSRange): Boolean {
    // val characterRange = `in`
    // this.openLinkHandler?.invoke(shouldInteractWith.toString())
    // return false
    // }
    fun textView(textView: UITextView, shouldInteractWith: android.net.Uri, `in`: Any?): Boolean {
        TODO("Port from Swift: textView")
    }
}

