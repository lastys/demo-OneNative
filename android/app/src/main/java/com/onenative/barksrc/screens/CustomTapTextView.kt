package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class CustomTapTextView {
    var tapGesture = UITapGestureRecognizer(target = this, action = { this.tap() })
    val doubleTapGesture = UITapGestureRecognizer()
    var linkTapGesture: UIGestureRecognizer? = null
    var customTapAction: (() -> Unit)? = null
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init() {
    //     super.init(frame: .zero, textContainer: nil)
    // 
    //     self.backgroundColor = UIColor.clear
    //     self.isEditable = false
    //     self.dataDetectorTypes = [.phoneNumber, .link]
    //     self.isScrollEnabled = false
    //     self.textContainerInset = .zero
    //     self.textContainer.lineFragmentPadding = 0
    // 
    //     tapGesture.delegate = self
    //     self.addGestureRecognizer(tapGesture)
    // 
    //     self.linkTapGesture = self.gestureRecognizers?.first { $0 is UITapGestureRecognizer && $0.name == "UITextInteractionNameLinkTap" }
    // 
    //     doubleTapGesture.numberOfTapsRequired = 2
    //     doubleTapGesture.delegate = self
    //     self.addGestureRecognizer(doubleTapGesture)
    // }
    fun tap() {
        this.customTapAction?.invoke()
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Conflicting overloads:. Original Kotlin as generated:
    // fun gestureRecognizer(gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith: UIGestureRecognizer): Boolean {
    // if (gestureRecognizer == doubleTapGesture) {
    // return true
    // }
    // return false
    // }
    // (no replacement emitted: it clashed with another declaration)
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses a `super` call; also not translatable as an expression tree: `super` - `return super.gestureRecognizerShouldBegin(gestureRecognizer)`. Original Swift:
    // func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
    //     if gestureRecognizer == tapGesture {
    //         if self.selectedRange.length > 0 {
    //             return false
    //         }
    //     }
    //     return super.gestureRecognizerShouldBegin(gestureRecognizer)
    // }
    fun gestureRecognizerShouldBegin(gestureRecognizer: UIGestureRecognizer): Boolean {
        TODO("Port from Swift: gestureRecognizerShouldBegin")
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Conflicting overloads:. Original Kotlin as generated:
    // @JvmName("gestureRecognizer_2") fun gestureRecognizer(gestureRecognizer: UIGestureRecognizer, shouldRequireFailureOf: UIGestureRecognizer): Boolean {
    // if (gestureRecognizer == tapGesture) {
    // if (shouldRequireFailureOf == doubleTapGesture) {
    // return true
    // }
    // if (shouldRequireFailureOf == linkTapGesture) {
    // return true
    // }
    // }
    // return false
    // }
    // (no replacement emitted: it clashed with another declaration)
}

