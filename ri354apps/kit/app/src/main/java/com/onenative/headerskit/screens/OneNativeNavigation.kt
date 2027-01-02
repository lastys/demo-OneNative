// onenative:generated-runtime
package com.onenative.headerskit.screens

import com.onenative.headerskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import androidx.activity.compose.BackHandler
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.WindowInsetsSides
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.consumeWindowInsets
import androidx.compose.foundation.layout.displayCutout
import androidx.compose.foundation.layout.only
import androidx.compose.foundation.layout.statusBars
import androidx.compose.foundation.layout.systemBars
import androidx.compose.foundation.layout.union
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.compositionLocalOf
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.Add
import androidx.compose.material.icons.filled.Close
import androidx.compose.material.icons.filled.Create
import androidx.compose.material.icons.filled.Delete
import androidx.compose.material.icons.filled.PlayArrow
import androidx.compose.material.icons.filled.Refresh
import androidx.compose.material.icons.filled.Search
import androidx.compose.material.icons.filled.Share
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LocalContentColor
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.foundation.layout.size
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.unit.dp
import androidx.navigation.NavBackStackEntry
import androidx.navigation.NavGraphBuilder
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController

// The navigation a coordinator does in code: a window with a root controller, navigation controllers with their stacks, and what is presented over them.
// The coordinators change these objects, as they do in Swift; `ControllerNavHost` shows them as the routes of the app's NavHost.

enum class UIModalPresentationStyle { automatic, fullScreen, pageSheet, formSheet, currentContext, custom, overFullScreen, overCurrentContext, popover, none }

open class UIViewController {
    /** The argument of this controller's route. */
    internal val controllerId: String = (nextId++).toString()

    var title: String? by mutableStateOf(null)
    open var modalPresentationStyle: UIModalPresentationStyle = UIModalPresentationStyle.automatic
    private val made: UIView by lazy { UIView(UIWindow.screen()) }

    /** As in UIKit, asking for the view loads the controller; it is as large as the screen until it is laid out. */
    open val view: UIView get() { loadIfNeeded(); return made }
    val navigationItem = UINavigationItem()
    var tabBarItem = UITabBarItem()
    var hidesBottomBarWhenPushed: Boolean = false
    var definesPresentationContext: Boolean = false

    /** Whether the view also lies under a bar that is not translucent. */
    var extendedLayoutIncludesOpaqueBars: Boolean by mutableStateOf(false)
    var additionalSafeAreaInsets: UIEdgeInsets by mutableStateOf(UIEdgeInsets())

    private val held = mutableListOf<UIViewController>()
    val children: List<UIViewController> get() = held.toList()

    fun addChild(child: UIViewController) {
        child.removeFromParent()
        child.willMove(toParent = this)
        child.parent = this
        held += child
    }

    fun removeFromParent() {
        val from = parent ?: return
        from.held -= this
        parent = null
        didMove(toParent = null)
        letGo(listOf(this))
    }

    open fun willMove(toParent: UIViewController?) {}
    open fun didMove(toParent: UIViewController?) {}

    var parent: UIViewController? = null
        internal set
    val navigationController: UINavigationController?
        get() = generateSequence(parent) { it.parent }.firstNotNullOfOrNull { it as? UINavigationController }
    val tabBarController: UITabBarController?
        get() = generateSequence(parent) { it.parent }.firstNotNullOfOrNull { it as? UITabBarController }

    var presentedViewController: UIViewController? by mutableStateOf(null)
        private set
    private var presenter: UIViewController? = null
    val presentingViewController: UIViewController?
        get() = presenter ?: parent?.presentingViewController

    open fun viewDidLoad() {}
    open fun viewWillAppear(animated: Boolean) {}
    open fun viewDidAppear(animated: Boolean) {}
    open fun viewWillDisappear(animated: Boolean) {}
    open fun viewDidDisappear(animated: Boolean) {}
    open fun viewWillLayoutSubviews() {}
    open fun viewDidLayoutSubviews() {}
    open fun viewSafeAreaInsetsDidChange() {}

    /** The four callbacks of this controller and of those inside it. */
    fun appear() { with(tree()) { forEach { it.viewWillAppear(false) }; forEach { it.viewDidAppear(false) } } }
    fun disappear() { with(tree()) { forEach { it.viewWillDisappear(false) }; forEach { it.viewDidDisappear(false) } } }
    internal fun tree(): List<UIViewController> = listOf(this) + children.flatMap { it.tree() }

    /** Every controller this one holds: its children, a navigation controller's stack, a tab bar controller's tabs, and what it presents. */
    internal open fun held(): List<UIViewController> = children + listOfNotNull(presentedViewController)

    /** The support library shows an alert over the whole app, whichever controller presents it. */
    fun present(alert: UIAlertController, animated: Boolean = true, completion: (() -> Unit)? = null) {
        UiAlerts.present(alert)
        completion?.invoke()
    }

    private var isLoaded = false
    val isViewLoaded: Boolean get() = isLoaded

    /** UIKit loads a controller when it is first shown. A `viewDidLoad` that reaches Swift that was not translated (a `TODO`) is logged, and its screen shows what it made up to there. */
    internal fun loadIfNeeded() {
        if (isLoaded) return
        isLoaded = true
        try {
            viewDidLoad()
        } catch (gap: NotImplementedError) {
            android.util.Log.e("OneNative", "Not translated yet: ${this::class.java.simpleName}.viewDidLoad", gap)
        }
    }

    /** As in UIKit, a controller that already presents one presents no second. */
    fun present(viewController: UIViewController, animated: Boolean = true, completion: (() -> Unit)? = null) {
        if (viewController.presentsBySystem()) { completion?.invoke(); return }
        val from = generateSequence(this) { it.parent }.last()
        if (from.presentedViewController != null || viewController.presenter != null) return
        viewController.presenter = from
        viewController.loadIfNeeded()
        from.presentedViewController = viewController
        completion?.invoke()
    }

    /** Closes what this controller presents, or, when it presents nothing, the one it is in. */
    fun dismiss(animated: Boolean = true, completion: (() -> Unit)? = null) {
        val from = generateSequence(this) { it.parent }.last()
        val presenting = if (from.presentedViewController != null) from else from.presenter
        val gone = presenting?.presentedViewController
        gone?.presenter = null
        presenting?.presentedViewController = null
        letGo(listOfNotNull(gone))
        completion?.invoke()
    }

    /** True for a controller whose presentation is a screen of the system's (the photo picker, remaining-issues 261): it opens that screen and is no route of the app. */
    internal open fun presentsBySystem(): Boolean = false

    /** The controllers on the screen from this one up, without what is presented. */
    internal open fun shown(): List<UIViewController> = listOf(this)

    /** A menu beside the app (OneNativeSideMenu.kt): no route of the app's NavHost. */
    internal open val isDrawer: Boolean get() = false

    /** Undoes the last step inside this controller; false when there is none. */
    internal open fun back(): Boolean = false

    /** Whether [back] has a step to undo. */
    internal open val canGoBack: Boolean get() = false

    private companion object { var nextId = 0 }
}

class UINavigationItem {
    var title: String? by mutableStateOf(null)
    var titleView: UIView? by mutableStateOf(null)
    var searchController: UIViewController? by mutableStateOf(null)
    var backBarButtonItem: UIBarButtonItem? by mutableStateOf(null)
    var hidesBackButton: Boolean by mutableStateOf(false)
    var hidesSearchBarWhenScrolling: Boolean = true
    var leftBarButtonItems: List<UIBarButtonItem>? by mutableStateOf(null)
    /** From the trailing edge inwards, as in UIKit. */
    var rightBarButtonItems: List<UIBarButtonItem>? by mutableStateOf(null)
    var leftBarButtonItem: UIBarButtonItem?
        get() = leftBarButtonItems?.firstOrNull()
        set(value) { leftBarButtonItems = value?.let { listOf(it) } }
    var rightBarButtonItem: UIBarButtonItem?
        get() = rightBarButtonItems?.firstOrNull()
        set(value) { rightBarButtonItems = value?.let { listOf(it) } }
}

/** `UIBarButtonItem`: a picture, a title or one of the system's items, and the method a tap calls. */
class UIBarButtonItem(image: UIImage? = null, title: String? = null, style: Style = Style.plain, target: Any? = null, private val action: Any? = null, val barButtonSystemItem: SystemItem? = null) {
    enum class Style { plain, done }
    enum class SystemItem { done, cancel, edit, save, add, compose, reply, action, organize, bookmarks, search, refresh, stop, camera, trash, play, pause, rewind, fastForward, undo, redo, flexibleSpace, fixedSpace, close }

    var image: UIImage? by mutableStateOf(image)
    var title: String? by mutableStateOf(title)
    var isEnabled: Boolean by mutableStateOf(true)
    var accessibilityIdentifier: String? = null
    var accessibilityLabel: String? = null


    @Suppress("UNCHECKED_CAST") internal fun tap() {
        when (action) {
            is Function0<*> -> action()
            is Function1<*, *> -> (action as (UIBarButtonItem) -> Unit)(this)
        }
    }
}

class UINavigationBar {
    var isHidden: Boolean by mutableStateOf(false)
    var isTranslucent: Boolean by mutableStateOf(true)
    var tintColor: UIColor? by mutableStateOf(null)
    var barTintColor: UIColor? by mutableStateOf(null)
    var titleTextAttributes: Map<NSAttributedString.Key, Any>? by mutableStateOf(null)
    var largeTitleTextAttributes: Map<NSAttributedString.Key, Any>? by mutableStateOf(null)
    var prefersLargeTitles: Boolean by mutableStateOf(false)
    var isOpaque: Boolean = true
    var backgroundColor: UIColor? by mutableStateOf(null)
    var shadowImage: UIImage? = null
    internal var backgroundImage: UIImage? by mutableStateOf(null)

    /** An empty image makes the bar clear, as in UIKit. */
    fun setBackgroundImage(image: UIImage?, @Suppress("UNUSED_PARAMETER") `for`: UIBarMetrics) { backgroundImage = image }
}

enum class UIBarMetrics { default, compact }

class UITabBarItem(title: String? = null, image: UIImage? = null, selectedImage: UIImage? = null, var tag: Int = 0) {
    constructor(title: String?, image: UIImage?, tag: Int) : this(title, image, null, tag)

    var title: String? by mutableStateOf(title)
    var image: UIImage? by mutableStateOf(image)
    var selectedImage: UIImage? by mutableStateOf(selectedImage)
    var badgeValue: String? by mutableStateOf(null)
    /** Kept, not used: the bar here centres an item without a title by itself. */
    var imageInsets: UIEdgeInsets = UIEdgeInsets()
}

class UITabBar(private val controller: UITabBarController? = null) : UIView(CGRect(0f, 0f, UIWindow.screen().width, 49f)) {
    var barTintColor: UIColor? by mutableStateOf(null)
    var isTranslucent: Boolean = true
    var unselectedItemTintColor: UIColor? by mutableStateOf(null)
    val items: List<UITabBarItem>? get() = controller?.viewControllers?.map { it.tabBarItem }
}

interface UITabBarControllerDelegate {
    fun tabBarControllerDidSelect(tabBarController: UITabBarController, viewController: UIViewController) {}
    fun tabBarControllerShouldSelect(tabBarController: UITabBarController, viewController: UIViewController): Boolean = true
}

open class UITabBarController  : UIViewController() {
    val tabBar = UITabBar(this)
    var delegate: UITabBarControllerDelegate? = null
    private var tabs: List<UIViewController> by mutableStateOf(emptyList())
    var viewControllers: List<UIViewController>?
        get() = tabs
        set(value) {
            val gone = tabs - value.orEmpty().toSet()
            tabs.forEach { it.parent = null }
            tabs = value.orEmpty()
            tabs.forEach { it.parent = this }
            letGo(gone)
        }
    var selectedIndex: Int by mutableStateOf(0)
    var selectedViewController: UIViewController?
        get() = tabs.getOrNull(selectedIndex)
        set(value) { tabs.indexOf(value).let { if (it >= 0) selectedIndex = it } }

    fun setViewControllers(viewControllers: List<UIViewController>?, animated: Boolean = false) { this.viewControllers = viewControllers }

    /** A tap on a tab. A tap on the one that is shown goes back to the first controller of its navigation, and is told to the delegate too. */
    internal fun tap(index: Int) {
        val tapped = tabs.getOrNull(index) ?: return
        if (delegate?.tabBarControllerShouldSelect(this, tapped) == false) return
        if (index == selectedIndex) (tapped as? UINavigationController)?.popToRootViewController() else selectedIndex = index
        delegate?.tabBarControllerDidSelect(this, tapped)
    }

    override fun held(): List<UIViewController> = super.held() + tabs
    override fun shown(): List<UIViewController> = selectedViewController?.shown().orEmpty()
    override fun back(): Boolean = selectedViewController?.back() == true
    override val canGoBack: Boolean get() = selectedViewController?.canGoBack == true
}

open class UINavigationController(rootViewController: UIViewController? = null) : UIViewController() {
    val navigationBar = UINavigationBar()
    var isNavigationBarHidden: Boolean
        get() = navigationBar.isHidden
        set(value) { navigationBar.isHidden = value }

    private var stack: List<UIViewController> by mutableStateOf(emptyList())
    var viewControllers: List<UIViewController>
        get() = stack
        set(value) = show(value.distinct())

    init { rootViewController?.let { show(listOf(it)) } }

    private fun show(controllers: List<UIViewController>) {
        val gone = stack - controllers.toSet()
        gone.forEach { it.parent = null }
        controllers.forEach { it.parent = this }
        stack = controllers
        letGo(gone)
    }

    override fun held(): List<UIViewController> = super.held() + viewControllers

    fun setViewControllers(viewControllers: List<UIViewController>, animated: Boolean = false) { this.viewControllers = viewControllers }

    val topViewController: UIViewController? get() = viewControllers.lastOrNull()
    val visibleViewController: UIViewController? get() = presentedViewController ?: topViewController

    fun setNavigationBarHidden(hidden: Boolean, animated: Boolean = false) { isNavigationBarHidden = hidden }

    /** Pushing a controller that is on the stack already is an error in UIKit; it is not pushed twice here. */
    open fun pushViewController(viewController: UIViewController, animated: Boolean = true) {
        if (viewController !in viewControllers) show(viewControllers + viewController)
    }

    fun popViewController(animated: Boolean = true): UIViewController? {
        if (viewControllers.size < 2) return null
        return viewControllers.last().also { show(viewControllers.dropLast(1)) }
    }

    fun popToRootViewController(animated: Boolean = true): List<UIViewController>? =
        viewControllers.firstOrNull()?.let { popToViewController(it, animated) }

    fun popToViewController(viewController: UIViewController, animated: Boolean = true): List<UIViewController>? {
        val index = viewControllers.indexOf(viewController)
        if (index < 0) return null
        return viewControllers.drop(index + 1).also { show(viewControllers.take(index + 1)) }
    }

    override fun shown(): List<UIViewController> = viewControllers.flatMap { it.shown() }
    override fun back(): Boolean = viewControllers.lastOrNull()?.back() == true || popViewController() != null
    override val canGoBack: Boolean get() = viewControllers.size > 1 || viewControllers.lastOrNull()?.canGoBack == true
}

class UIWindow(frame: CGRect = CGRect()) {
    private var root: UIViewController? by mutableStateOf(null)
    var rootViewController: UIViewController?
        get() = root
        set(value) {
            val gone = root
            root = value
            value?.loadIfNeeded()
            if (gone != null && gone !== value) letGo(listOf(gone))
        }

    fun makeKeyAndVisible() { key = this }

    /** The NavHost fades from one root to the next by itself, so there is no picture of the old one to lay over the new. */
    fun snapshotView(afterScreenUpdates: Boolean = false): UIView? = UIView()

    companion object {
        /** The screen in points. */
        internal fun screen(): CGRect = OneNativeAppContext.application.resources.displayMetrics.let { CGRect(0f, 0f, it.widthPixels / it.density, it.heightPixels / it.density) }

        /** The window the app shows. */
        var key: UIWindow? by mutableStateOf(null)
            private set

        /** `UIView.animate(withDuration:animations:completion:)` around a change of the root: the change is made at once, and the NavHost fades. */
        fun animate(withDuration: Double, animations: () -> Unit, completion: ((Boolean) -> Unit)? = null) {
            animations()
            completion?.invoke(true)
        }
    }
}

/** What the window shows, bottom to top: its root's stack, then each presented controller's. */
internal fun shownControllers(window: UIWindow?): List<UIViewController> =
    generateSequence(window?.rootViewController) { it.presentedViewController }.filter { !it.isDrawer }.flatMap { it.shown() }.toList()

/** One step back in the app's navigation; false when Back leaves the app. A full-screen presentation has no gesture that closes it, in UIKit either. */
internal fun navigateBack(window: UIWindow?): Boolean {
    val top = generateSequence(window?.rootViewController) { it.presentedViewController }.lastOrNull() ?: return false
    if (top.back()) return true
    if (top === window?.rootViewController || top.modalPresentationStyle == UIModalPresentationStyle.fullScreen) return false
    top.dismiss()
    return true
}

/** Whether `navigateBack` has a step to undo. */
private fun canNavigateBack(window: UIWindow?): Boolean {
    val top = generateSequence(window?.rootViewController) { it.presentedViewController }.lastOrNull() ?: return false
    return top.canGoBack ||
        (top !== window?.rootViewController && top.modalPresentationStyle != UIModalPresentationStyle.fullScreen)
}

/** The route of a controller's screen: its class, with the controller it shows. */
private val UIViewController.route: String get() = "${this::class.java.simpleName}/$controllerId"

/** The app's NavHost, with a route per controller screen (written in AppShell.kt); its back stack follows what the coordinators do to the window's controllers. */

@Composable fun ControllerNavHost(
    modifier: Modifier = Modifier,
    over: @Composable androidx.compose.foundation.layout.BoxScope.() -> Unit = {},
    beside: @Composable (app: @Composable () -> Unit) -> Unit = { it() },
    screens: NavGraphBuilder.() -> Unit,
) {
    Box(modifier) {
        beside {
            Box(Modifier.fillMaxSize()) {
                ControllerStack(shownControllers(UIWindow.key), screens)
                over()
            }
        }
    }
    BackHandler(enabled = canNavigateBack(UIWindow.key)) { navigateBack(UIWindow.key) }
}

/** The screens of [shown], the last on top. */

@Composable internal fun ControllerStack(shown: List<UIViewController>, screens: NavGraphBuilder.() -> Unit) {
    val nav = rememberNavController()
    val routes = shown.map { it.route }
    NavHost(nav, startDestination = "window") {
        composable("window") { Box(Modifier.fillMaxSize()) }
        screens()
    }
    LaunchedEffect(routes) {
        shown.forEach { it.loadIfNeeded() }
        val stack = nav.currentBackStack.value.mapNotNull { entry -> entry.controllerRoute() }
        val kept = routes.zip(stack).takeWhile { (wanted, there) -> wanted == there }.size
        repeat(stack.size - kept) { nav.popBackStack() }
        routes.drop(kept).forEach { nav.navigate(it) }
    }
}

private fun NavBackStackEntry.controllerRoute(): String? =
    arguments?.getString("controller")?.let { id -> destination.route?.substringBefore('/')?.let { "$it/$id" } }

/** The route of the screens of one controller class. The controller is kept while its screen fades out, after the coordinator dropped it. */
inline fun <reified C : UIViewController> NavGraphBuilder.controller(crossinline screen: @Composable (C) -> Unit) {
    composable("${C::class.java.simpleName}/{controller}") { entry ->
        val controller = androidx.compose.runtime.remember(entry) { findController(entry.arguments?.getString("controller")) as? C }
        if (controller != null) ControllerChrome(controller) { screen(controller) }
    }
}

/** The route of a controller whose own code builds its views: they show the bars themselves (OneNativeScreens.kt). */
inline fun <reified C : UIViewController> NavGraphBuilder.builtController(crossinline screen: @Composable (C) -> Unit) {
    composable("${C::class.java.simpleName}/{controller}") { entry ->
        val controller = androidx.compose.runtime.remember(entry) { findController(entry.arguments?.getString("controller")) as? C }
        if (controller != null) {
            androidx.compose.runtime.DisposableEffect(controller) {
                controller.appear()
                onDispose { controller.disappear() }
            }
            screen(controller)
        }
    }
}


@PublishedApi internal fun findController(id: String?): UIViewController? =
    generateSequence(UIWindow.key?.rootViewController) { it.presentedViewController }.flatMap { it.shown() }.firstOrNull { it.controllerId == id }

/** A controller's screen under its navigation controller's bar, when the bar is not hidden. */


@OptIn(ExperimentalMaterial3Api::class) @Composable fun ControllerChrome(controller: UIViewController, content: @Composable () -> Unit) {
    androidx.compose.runtime.DisposableEffect(controller) {
        controller.appear()
        onDispose { controller.disappear() }
    }
    val navigation = androidx.compose.runtime.remember(controller) { controller.navigationController }
    val bar = navigation?.navigationBar
    if (bar == null || bar.isHidden) {
        Box(Modifier.fillMaxSize().controllerView(controller)) { content() }
        return
    }
    Column(Modifier.fillMaxSize()) {
        val titleColor = (bar.titleTextAttributes?.get(NSAttributedString.Key.foregroundColor) as? UIColor)?.toCompose()
        TopAppBar(
            title = { Text(controller.navigationItem.title ?: controller.title ?: "") },
            navigationIcon = {
                val left = controller.navigationItem.leftBarButtonItem
                if (left != null) BarButton(left)
                else if (navigation.viewControllers.indexOf(controller) > 0) IconButton(onClick = { navigation.popViewController() }) { Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back") }
            },
            actions = { controller.navigationItem.rightBarButtonItems?.asReversed()?.forEach { BarButton(it) } },
            colors = TopAppBarDefaults.topAppBarColors(
                containerColor = bar.barTintColor?.toCompose() ?: androidx.compose.material3.MaterialTheme.colorScheme.surface,
                titleContentColor = titleColor ?: androidx.compose.material3.MaterialTheme.colorScheme.onSurface,
                navigationIconContentColor = bar.tintColor?.toCompose() ?: androidx.compose.material3.MaterialTheme.colorScheme.primary,
                actionIconContentColor = bar.tintColor?.toCompose() ?: androidx.compose.material3.MaterialTheme.colorScheme.primary,
            ),
            modifier = Modifier.fillMaxWidth(),
        )
        Box(Modifier.weight(1f).consumeWindowInsets(WindowInsets.statusBars).controllerView(controller)) {
            CompositionLocalProvider(LocalUnderBar provides true) { content() }
        }
    }
}

private val LocalUnderBar = compositionLocalOf { false }

/** What a screen's safe area leaves out: the system bars and the display cutout. Under a navigation bar it starts at the bar, which covers the status bar itself. */

@Composable fun controllerSafeArea(): PaddingValues {
    val insets = WindowInsets.systemBars.union(WindowInsets.displayCutout)
    return (if (LocalUnderBar.current) insets.only(WindowInsetsSides.Horizontal + WindowInsetsSides.Bottom) else insets).asPaddingValues()
}

/** A bar button with a picture or a system item's picture is an icon button; one with a title is a text button as wide as its title, on one line (remaining-issues 346: a 48 dp round icon button wrapped it). A symbol picture (`systemName`) stays an empty icon button: the runtime's `UIImage` holds only the symbol's name. */

@Composable internal fun BarButton(item: UIBarButtonItem) {
    val picture = item.image?.bitmap
    val symbol = if (item.image == null) systemIcon(item.barButtonSystemItem) else null
    val tag = Modifier.testTag(item.accessibilityIdentifier ?: "barButton")
    if (item.image != null || symbol != null) IconButton(onClick = { item.tap() }, enabled = item.isEnabled, modifier = tag) {
        if (picture != null) Icon(picture.asImageBitmap(), contentDescription = item.accessibilityLabel ?: item.accessibilityIdentifier, modifier = Modifier.size(24.dp))
        else if (symbol != null) Icon(symbol, contentDescription = item.accessibilityLabel ?: item.barButtonSystemItem?.name)
    }
    else TextButton(onClick = { item.tap() }, enabled = item.isEnabled, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), modifier = tag) {
        Text(item.title ?: systemTitle(item.barButtonSystemItem), maxLines = 1, softWrap = false)
    }
}

private fun systemIcon(item: UIBarButtonItem.SystemItem?) = when (item) {
    UIBarButtonItem.SystemItem.add -> Icons.Filled.Add
    UIBarButtonItem.SystemItem.compose -> Icons.Filled.Create
    UIBarButtonItem.SystemItem.action -> Icons.Filled.Share
    UIBarButtonItem.SystemItem.search -> Icons.Filled.Search
    UIBarButtonItem.SystemItem.refresh -> Icons.Filled.Refresh
    UIBarButtonItem.SystemItem.stop, UIBarButtonItem.SystemItem.close -> Icons.Filled.Close
    UIBarButtonItem.SystemItem.trash -> Icons.Filled.Delete
    UIBarButtonItem.SystemItem.play -> Icons.Filled.PlayArrow
    else -> null
}

/** The title of a system item that has no picture here (`Done`, `Cancel`). */
private fun systemTitle(item: UIBarButtonItem.SystemItem?): String = when (item) {
    null, UIBarButtonItem.SystemItem.flexibleSpace, UIBarButtonItem.SystemItem.fixedSpace -> ""
    else -> item.name.replace(Regex("([A-Z])"), " $1").replaceFirstChar { it.uppercase() }
}

/** remaining-issues 256: the window lets go of [gone], unless what it shows or keeps still holds one of them. */
internal fun letGo(gone: List<UIViewController>) =
    letGoOf(gone, { it.held() }, generateSequence(UIWindow.key?.rootViewController) { it.presentedViewController }.toList())

// let go: plain Kotlin without Compose (OneNative.Tests runs this part on the JVM)
/**
 * UIKit lets go of a controller nothing holds any more, and each `DisposeBag` it keeps ends its subscriptions then (remaining-issues 256). Here a controller is let go of when the navigation drops it
 * (a pop, a new stack or root, a dismiss, a child removed) and nothing the window still shows or keeps holds it; the controllers it holds go with it. A controller the app keeps elsewhere and shows again
 * later has no subscriptions left from its `viewDidLoad`, and a view model's own bags live on: Kotlin has no deinit that would say when the last reference went.
 */
internal fun <C : Any> letGoOf(gone: Collection<C>, held: (C) -> List<C>, stillKept: Collection<C>) {
    val kept = HashSet<C>()
    val reach = ArrayDeque(stillKept)
    while (reach.isNotEmpty()) reach.removeFirst().let { if (kept.add(it)) reach.addAll(held(it)) }
    val seen = HashSet<C>()
    val dropped = ArrayDeque(gone)
    while (dropped.isNotEmpty()) {
        val controller = dropped.removeFirst()
        if (controller in kept || !seen.add(controller)) continue
        endSubscriptions(controller)
        dropped.addAll(held(controller))
    }
}

/** Ends what each `DisposeBag` property of [owner] holds, as the bag's deinit does on iOS. Found by reflection: the Rx runtime (Rx.kt) is written only for an app that uses RxSwift. */
internal fun endSubscriptions(owner: Any) {
    var type: Class<*>? = owner.javaClass
    while (type != null && type != Any::class.java) {
        for (field in type.declaredFields) {
            if (field.type.simpleName != "DisposeBag") continue
            runCatching {
                field.isAccessible = true
                field.get(owner)?.let { bag -> bag.javaClass.getMethod("dispose").invoke(bag) }
            }
        }
        type = type.superclass
    }
}
// end of let go
