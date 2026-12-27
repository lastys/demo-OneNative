// onenative:generated-runtime
package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.calculateEndPadding
import androidx.compose.foundation.layout.calculateStartPadding
import androidx.compose.foundation.layout.displayCutout
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.systemBars
import androidx.compose.foundation.layout.union
import androidx.compose.foundation.text.BasicText
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LocalContentColor
import androidx.compose.material3.LocalTextStyle
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.SideEffect
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.graphics.ColorFilter
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.role
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

// The screen of a controller that builds its views in code: its view, laid out by its constraints, under the bars of the controllers it is in, as UIKit lays them out: the view reaches under a bar that is
// translucent (or when `extendedLayoutIncludesOpaqueBars` says so), and its safe area is what the bars leave.

private const val barHeight = 44f
private const val largeTitleHeight = 52f
private const val tabBarHeight = 49f
private const val searchBarHeight = 56f

private data class SystemInsets(val top: Float, val left: Float, val bottom: Float, val right: Float)


@Composable private fun systemInsets(): SystemInsets {
    val insets = WindowInsets.systemBars.union(WindowInsets.displayCutout).asPaddingValues()
    val direction = LocalLayoutDirection.current
    val start = insets.calculateStartPadding(direction).value
    val end = insets.calculateEndPadding(direction).value
    val rightToLeft = direction == androidx.compose.ui.unit.LayoutDirection.Rtl
    return SystemInsets(insets.calculateTopPadding().value, if (rightToLeft) end else start, insets.calculateBottomPadding().value, if (rightToLeft) start else end)
}

/** What a tab bar covers of a controller's screen. */
private fun hasTabBar(controller: UIViewController): Boolean {
    val tabs = controller.tabBarController ?: return false
    if (tabs.tabBar.isHidden) return false
    val stack = controller.navigationController?.viewControllers.orEmpty()
    return stack.take(stack.indexOf(controller) + 1).drop(1).none { it.hidesBottomBarWhenPushed }
}

/** Shows [controller]'s view with its navigation controller's bar over it. */

@Composable fun ControllerView(controller: UIViewController) {
    val system = systemInsets()
    // kept while the screen fades out, when the controller is no longer in the stack
    val navigation = remember(controller) { controller.navigationController }
    val withTabs = remember(controller) { hasTabBar(controller) }
    val bar = navigation?.navigationBar?.takeIf { !it.isHidden }
    val isLarge = bar?.prefersLargeTitles == true && controller.navigationItem.titleView == null && !titleOf(controller).isNullOrEmpty()
    // remaining-issues 261: the search bar of `navigationItem.searchController`, under the navigation bar
    val search = if (bar == null) null else (controller.navigationItem.searchController as? UISearchController)?.searchBar
    val top = if (bar == null) system.top else system.top + barHeight + (if (isLarge) largeTitleHeight else 0f) + if (search != null) searchBarHeight else 0f
    val bottom = system.bottom + if (withTabs) tabBarHeight else 0f
    val isUnderBar = bar == null || bar.isTranslucent || controller.extendedLayoutIncludesOpaqueBars
    val more = controller.additionalSafeAreaInsets
    val safe = UIEdgeInsets((if (isUnderBar) top else 0f) + more.top, system.left + more.left, bottom + more.bottom, system.right + more.right)
    val view = controller.view
    SideEffect { untilNotTranslated {
        if (view.ownSafeArea != safe) {
            view.ownSafeArea = safe
            controller.tree().forEach { it.viewSafeAreaInsetsDidChange() }
        }
    } }
    ImagePickerHost()
    Box(Modifier.fillMaxSize()) {
        UIViewHost(view, Modifier.fillMaxSize().padding(top = if (isUnderBar) 0.dp else top.dp).controllerView(controller)) {
            controller.tree().forEach { it.viewWillLayoutSubviews() }
            controller.tree().forEach { it.viewDidLayoutSubviews() }
        }
        if (bar != null) NavigationBar(controller, navigation, bar, system.top, isLarge, search)
    }
}

private fun titleOf(controller: UIViewController): String? = controller.navigationItem.title ?: controller.title

/** The scroll view a large title goes with: the first one that reaches the top of the controller's view. */
private fun mainScrollView(view: UIView): UIScrollView? =
    view.subviews.firstNotNullOfOrNull { each -> (each as? UIScrollView)?.takeIf { !it.isHidden && !it.scrollsAcross && it.frame.y <= 0f } }


@Composable private fun NavigationBar(controller: UIViewController, navigation: UINavigationController, bar: UINavigationBar, statusBar: Float, isLarge: Boolean, search: UISearchBar?) {
    val item = controller.navigationItem
    val isClear = bar.isTranslucent && bar.backgroundImage.let { it != null && it.bitmap == null }
    val color = if (isClear) UIColor.clear else bar.barTintColor ?: UIColor.systemBackground
    val tint = (bar.tintColor ?: UIColor.systemBlue).toCompose()
    val titleColor = ((bar.titleTextAttributes?.get(NSAttributedString.Key.foregroundColor) as? UIColor) ?: UIColor.label).toCompose()
    // How much of the large title is left: it goes up with the content, and the small one takes its place.
    val left = if (!isLarge) 0f else mainScrollView(controller.view)?.let { (-it.contentOffset.y - statusBar - barHeight).coerceIn(0f, largeTitleHeight) } ?: largeTitleHeight
    Column(Modifier.fillMaxWidth().background(color.toCompose()).padding(top = statusBar.dp)) {
        Box(Modifier.fillMaxWidth().height(barHeight.dp)) {
            CompositionLocalProvider(LocalContentColor provides tint, LocalTextStyle provides TextStyle(fontSize = 17.sp, color = tint)) {
                val lefts = item.leftBarButtonItems.orEmpty()
                val rights = item.rightBarButtonItems.orEmpty()
                val hasBack = lefts.isEmpty() && !item.hidesBackButton && navigation.viewControllers.indexOf(controller) > 0
                Row(Modifier.fillMaxSize(), verticalAlignment = Alignment.CenterVertically) {
                    lefts.forEach { BarButton(it) }
                    if (hasBack) IconButton(onClick = { untilNotTranslated { navigation.popViewController() } }) { Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back") }
                    val titleView = item.titleView
                    Box(Modifier.weight(1f).fillMaxHeight(), contentAlignment = Alignment.Center) {
                        if (titleView != null) UIViewHost(titleView, Modifier.fillMaxWidth().height(barHeight.dp).padding(end = if (rights.isEmpty()) 8.dp else 0.dp))
                    }
                    rights.asReversed().forEach { BarButton(it) }
                }
                if (item.titleView == null)
                    BasicText(titleOf(controller) ?: "", Modifier.align(Alignment.Center).padding(horizontal = 56.dp).alpha(if (isLarge) 1f - left / largeTitleHeight else 1f),
                        style = TextStyle(fontSize = 17.sp, fontWeight = FontWeight.SemiBold, color = titleColor), overflow = TextOverflow.Ellipsis, maxLines = 1)
            }
        }
        if (left > 0f) {
            val large = ((bar.largeTitleTextAttributes?.get(NSAttributedString.Key.foregroundColor) as? UIColor) ?: UIColor.label).toCompose()
            Box(Modifier.fillMaxWidth().height(left.dp), contentAlignment = Alignment.BottomStart) {
                BasicText(titleOf(controller) ?: "", Modifier.padding(start = 16.dp, bottom = 8.dp).alpha(left / largeTitleHeight),
                    style = TextStyle(fontSize = 34.sp, fontWeight = FontWeight.Bold, color = large), overflow = TextOverflow.Clip, maxLines = 1)
            }
        }
        if (search != null) UIViewHost(search, Modifier.fillMaxWidth().height(searchBarHeight.dp))
    }
}

/** The tab bar of the controllers on the screen, over the bottom of the app's NavHost; none when what is on top has none. */

@Composable fun androidx.compose.foundation.layout.BoxScope.WindowTabBar() {
    val top = shownControllers(UIWindow.key).lastOrNull() ?: return
    val tabs = top.tabBarController ?: return
    if (!hasTabBar(top)) return
    val bar = tabs.tabBar
    val system = systemInsets()
    val chosen = (bar.tintColor ?: UIColor.systemBlue).toCompose()
    val other = (bar.unselectedItemTintColor ?: UIColor.systemGray).toCompose()
    Row(Modifier.align(Alignment.BottomCenter).fillMaxWidth().background((bar.barTintColor ?: UIColor.systemBackground).toCompose()).padding(bottom = system.bottom.dp).height(tabBarHeight.dp)) {
        tabs.viewControllers.orEmpty().forEachIndexed { index, controller ->
            val item = controller.tabBarItem
            val isSelected = index == tabs.selectedIndex
            val image = (if (isSelected) item.selectedImage else null) ?: item.image
            val name = item.title?.takeIf { it.isNotEmpty() } ?: controller.title ?: "Tab ${index + 1}"
            Column(
                Modifier.weight(1f).fillMaxHeight().clickable(interactionSource = remember { MutableInteractionSource() }, indication = null) { tabs.tap(index) }
                    .semantics { role = Role.Tab; selected = isSelected; contentDescription = name },
                horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center,
            ) {
                image?.bitmap?.let {
                    Image(it.asImageBitmap(), contentDescription = null, modifier = Modifier.size(image.size.width.dp, image.size.height.dp),
                        colorFilter = if (image.renderingMode == UIImage.RenderingMode.alwaysOriginal) null else ColorFilter.tint(if (isSelected) chosen else other))
                }
                item.title?.takeIf { it.isNotEmpty() }?.let { BasicText(it, style = TextStyle(fontSize = 10.sp, color = if (isSelected) chosen else other), maxLines = 1) }
            }
        }
    }
}
