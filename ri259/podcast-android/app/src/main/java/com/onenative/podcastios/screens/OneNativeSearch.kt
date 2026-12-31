// onenative:generated-runtime
package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicText
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.Search
import androidx.compose.material3.Icon
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.input.key.Key
import androidx.compose.ui.input.key.KeyEvent
import androidx.compose.ui.input.key.KeyEventType
import androidx.compose.ui.input.key.key
import androidx.compose.ui.input.key.onPreviewKeyEvent
import androidx.compose.ui.input.key.type
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView

// A search bar whose delegate is the app's own code, the search controller that holds one, and a web view.

enum class UIBarStyle { default, black, blackOpaque, blackTranslucent }

interface UISearchBarDelegate {
    fun searchBarShouldBeginEditing(searchBar: UISearchBar): Boolean = true
    fun searchBarTextDidBeginEditing(searchBar: UISearchBar) {}
    fun searchBarTextDidEndEditing(searchBar: UISearchBar) {}
    fun searchBarTextDidChange(searchBar: UISearchBar, searchText: String) {}
    fun searchBarSearchButtonClicked(searchBar: UISearchBar) {}
    fun searchBarCancelButtonClicked(searchBar: UISearchBar) {}
}

/** `UISearchBar`: its field, a button that empties it, and Cancel while [showsCancelButton] is true. */
open class UISearchBar(frame: CGRect = CGRect()) : UIView(frame), HostedContent {
    val searchTextField = UITextField()
    var text: String?
        get() = searchTextField.text ?: ""
        set(value) { searchTextField.text = value }
    var placeholder: String? by mutableStateOf(null)
    var barStyle: UIBarStyle by mutableStateOf(UIBarStyle.default)
    var barTintColor: UIColor? by mutableStateOf(null)
    var showsCancelButton: Boolean by mutableStateOf(false)
    var delegate: UISearchBarDelegate? = null

    /** The controller the bar belongs to: UIKit shows its Cancel button while it searches. */
    internal var controller: UISearchController? = null

    fun setShowsCancelButton(showsCancelButton: Boolean, animated: Boolean) { this.showsCancelButton = showsCancelButton }

    override val naturalSize: CGSize get() = CGSize(0f, 56f)

    private fun began() { controller?.isActive = true; delegate?.searchBarTextDidBeginEditing(this) }

    private fun changed(to: String) {
        text = to
        delegate?.searchBarTextDidChange(this, to)
        controller?.let { it.searchResultsUpdater?.updateSearchResults(it) }
    }

    private var enterIsDown = false

    /** A hardware Enter searches as it is let go: the search closes the field's focus, and a release that comes after that presses what has the focus next, the bar's Back button (remaining-issues 335).
     *  Answers whether the key was Enter, which Compose then does not see. Only a press that began in the field searches, and not one the system cancelled. */
    private fun handleEnter(event: KeyEvent, search: () -> Unit): Boolean {
        if (event.key != Key.Enter && event.key != Key.NumPadEnter) return false
        when (event.type) {
            KeyEventType.KeyDown -> if (event.nativeKeyEvent.repeatCount == 0) enterIsDown = true
            KeyEventType.KeyUp -> if (enterIsDown) { enterIsDown = false; if (!event.nativeKeyEvent.isCanceled) search() }
        }
        return true
    }

    @Composable
    override fun Content(size: CGSize) {
        val focus = LocalFocusManager.current
        val search = { delegate?.searchBarSearchButtonClicked(this); focus.clearFocus() }
        val wasFocused = remember { BooleanArray(1) }
        val isDark = barStyle != UIBarStyle.default
        val color = (searchTextField.textColor ?: if (isDark) UIColor.white else UIColor.label).toCompose()
        val hint = (if (isDark) UIColor(argb = 0x99EBEBF5L) else UIColor.placeholderText).toCompose()
        val typed = text ?: ""
        Row(Modifier.fillMaxSize().padding(horizontal = 8.dp), verticalAlignment = Alignment.CenterVertically) {
            Row(
                Modifier.weight(1f).height(36.dp).clip(RoundedCornerShape(10.dp)).background((searchTextField.backgroundColor ?: UIColor(argb = 0x1F767680L)).toCompose()).padding(horizontal = 8.dp),
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Icon(Icons.Filled.Search, contentDescription = null, tint = hint, modifier = Modifier.size(20.dp))
                Box(Modifier.weight(1f).padding(horizontal = 6.dp), contentAlignment = Alignment.CenterStart) {
                    if (typed.isEmpty()) BasicText(placeholder ?: "", style = TextStyle(fontSize = 17.sp, color = hint), maxLines = 1)
                    BasicTextField(
                        typed, { changed(it) }, Modifier.fillMaxWidth().onPreviewKeyEvent { handleEnter(it, search) }.semantics { contentDescription = placeholder ?: "Search" }.onFocusChanged {
                            if (it.isFocused != wasFocused[0]) {
                                wasFocused[0] = it.isFocused
                                if (!it.isFocused) enterIsDown = false
                                if (it.isFocused) began() else delegate?.searchBarTextDidEndEditing(this@UISearchBar)
                            }
                        },
                        singleLine = true, textStyle = TextStyle(fontSize = 17.sp, color = color), cursorBrush = SolidColor((tintColor ?: UIColor.systemBlue).toCompose()),
                        keyboardOptions = KeyboardOptions(imeAction = ImeAction.Search),
                        keyboardActions = KeyboardActions(onSearch = { search() }),
                    )
                }
                if (typed.isNotEmpty()) Icon(Icons.Filled.Close, contentDescription = "Clear text", tint = hint, modifier = Modifier.size(20.dp).clickable { changed("") })
            }
            if (showsCancelButton || controller?.isActive == true) TextButton(onClick = {
                focus.clearFocus()
                text = ""
                controller?.isActive = false
                delegate?.searchBarCancelButtonClicked(this@UISearchBar)
            }) { BasicText("Cancel", style = TextStyle(fontSize = 17.sp, color = (tintColor ?: UIColor.systemBlue).toCompose())) }
        }
    }
}

interface UISearchResultsUpdating {
    fun updateSearchResults(`for`: UISearchController)
}

/** `UISearchController`: holds the search bar and whether it searches. A controller for the results is not presented: the results are shown by the app's own table. */
open class UISearchController(val searchResultsController: UIViewController? = null) : UIViewController() {
    val searchBar: UISearchBar = UISearchBar().also { it.controller = this }
    var isActive: Boolean by mutableStateOf(false)
    var searchResultsUpdater: UISearchResultsUpdating? = null
    /** Kept, not used: the bar stays where it is, and nothing is dimmed. */
    var hidesNavigationBarDuringPresentation: Boolean = true
    var obscuresBackgroundDuringPresentation: Boolean = true
    var dimsBackgroundDuringPresentation: Boolean = true
}

/** `WKWebView` and the older `UIWebView`: Android's web view, showing what it was asked to load last. A PDF is not shown: Android's web view has no viewer for one. */
open class UIWebView(frame: CGRect = CGRect()) : UIView(frame), HostedContent {
    private var address: String? by mutableStateOf(null)
    private var page: Pair<String, String?>? by mutableStateOf(null)

    fun loadRequest(request: URLRequest) { page = null; address = request.url.toString() }
    fun loadHTMLString(string: String, baseURL: android.net.Uri?) { address = null; page = string to baseURL?.toString() }

    @Composable
    override fun Content(size: CGSize) {
        val shown = page ?: address
        AndroidView(
            factory = { context -> android.webkit.WebView(context).apply { webViewClient = android.webkit.WebViewClient() } },
            update = { web ->
                if (web.tag == shown) return@AndroidView
                web.tag = shown
                when (shown) {
                    is String -> web.loadUrl(shown)
                    is Pair<*, *> -> web.loadDataWithBaseURL(shown.second as String?, shown.first as String, "text/html", "utf-8", null)
                }
            },
            onRelease = { it.destroy() },
            modifier = Modifier.fillMaxSize(),
        )
    }
}
