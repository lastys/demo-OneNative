package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class TabBarController  : UITabBarController(), UITabBarControllerDelegate {
    lateinit var homeViewController: HomeViewController
    lateinit var homeNavController: NavigationController
    lateinit var discoverViewController: DiscoverTopicsViewController
    lateinit var discoverNavController: NavigationController
    var previousViewController: UIViewController? = null
    val tabBarIcons = listOf(listOf(UIImage(named = "home_tab_bar_unselected")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal), UIImage(named = "home_tab_bar_selected")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)), listOf(UIImage(named = "search_tab_bar_unselected")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal), UIImage(named = "search_tab_bar_selected")?.withRenderingMode(UIImage.RenderingMode.alwaysOriginal)))
    override fun viewDidLoad() {
        super.viewDidLoad()
        delegate = this
        tabBar.barTintColor = UIColor.black
        selectedIndex = 0
        setUpTabs()
        val items = tabBar.items
        if (items == null) {
            return
        }
        for ((index, tabBarItem) in items.withIndex()) {
            tabBarItem.title = ""
            tabBarItem.image = tabBarIcons[index][0]
            tabBarItem.selectedImage = tabBarIcons[index][1]
            tabBarItem.imageInsets = UIEdgeInsets(top = 6, left = 0, bottom = -6, right = 0)
        }
    }
    fun setUpTabs() {
        homeViewController = HomeViewController()
        homeNavController = NavigationController(rootViewController = homeViewController)
        discoverViewController = DiscoverTopicsViewController()
        discoverNavController = NavigationController(rootViewController = discoverViewController)
        val navControllers: List<NavigationController> = listOf(homeNavController, discoverNavController)
        setViewControllers(navControllers, animated = true)
        previousViewController = navControllers[selectedIndex].viewControllers.firstOrNull()
    }
    override fun tabBarControllerDidSelect(tabBarController: UITabBarController, viewController: UIViewController) {
        run {
            val navigationController = viewController as? UINavigationController
            val visibleViewController = if (navigationController != null) navigationController.topViewController as? ViewController else null
            val scrollView = if (navigationController != null && visibleViewController != null) visibleViewController.mainScrollView else null
            if (navigationController != null && visibleViewController != null && scrollView != null && visibleViewController == previousViewController) {
                val newOffset = CGPoint(x = 0, y = if (visibleViewController.navBarType == NavBarType.default) -140 else -scrollView.adjustedContentInset.top)
                scrollView.setContentOffset(newOffset, animated = true)
                previousViewController = visibleViewController
            } else {
                previousViewController = (viewController as? UINavigationController)?.topViewController
            }
        }
    }
}

