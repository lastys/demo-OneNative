package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class BarkNavigationController {
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'navigationBar'. Original Kotlin as generated:
    // fun viewDidLoad() {
    // this.navigationBar.prefersLargeTitles = true
    // }
    fun viewDidLoad() {
        TODO("Port from Swift: viewDidLoad")
    }
}

open class BarkSnackbarController {
    /** The alert host shows one alert at a time and replaces it: nothing is presented that has to be dismissed first. */
    val presentedViewController: UIAlertController? get() = null

    /** Shows the alert through the app shell's alert host. */
    fun present(controller: UIAlertController, animated: Boolean = true, completion: (() -> Unit)? = null) {
        UiAlerts.present(controller)
        completion?.invoke()
    }

    companion object {
        val shared = BarkSnackbarController()
    }
}

enum class TabPage(val rawValue: Int) {
    unknown(-1),
    service(0),
    messageHistory(1),
    settings(2)
}

open class StateRestoringTabBarContr {
    /** The tab shown; setting it selects that tab (the app shell's bottom navigation). */
    var currentSelectedIndex: Int
        get() = TabBarState.selectedIndex
        set(value) { if (value in 0 until TabBarState.count && value != TabBarState.selectedIndex) TabBarState.select(value) }
    val selectedIndex: Int get() = TabBarState.selectedIndex
    /** A tap on the item of the tab that is shown (scroll to the top, refresh). */
    val tabBarItemDidClick: PublishRelay<TabPage> = PublishRelay()
    init {
        TabBarState.itemClicks.asObservable().onEach { index -> tabBarItemDidClick.accept(TabPage.values().firstOrNull { page -> page.rawValue == index } ?: TabPage.unknown) }.launchIn(kotlinx.coroutines.MainScope())
    }
    companion object {
        val shared = StateRestoringTabBarContr()
    }
}

