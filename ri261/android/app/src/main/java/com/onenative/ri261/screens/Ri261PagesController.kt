package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri261PagesController(transitionStyle: UIPageViewController.TransitionStyle = UIPageViewController.TransitionStyle.pageCurl, navigationOrientation: UIPageViewController.NavigationOrientation = UIPageViewController.NavigationOrientation.horizontal) : UIPageViewController(transitionStyle = transitionStyle, navigationOrientation = navigationOrientation), UIPageViewControllerDataSource {
    var pages: List<UIViewController> = listOf(Ri261DetailController(name = "1"), Ri261DetailController(name = "2"))
    override fun viewDidLoad() {
        super.viewDidLoad()
        dataSource = this
        setViewControllers(listOf(pages[0]), direction = UIPageViewController.NavigationDirection.forward, animated = false)
    }
    override fun pageViewControllerViewControllerBefore(pageViewController: UIPageViewController, viewController: UIViewController): UIViewController? {
        val index = pages.indexOf(viewController).takeIf { it >= 0 } ?: return null
        if (!(index > 0)) { return null }
                return pages[index - 1]
    }
    override fun pageViewControllerViewControllerAfter(pageViewController: UIPageViewController, viewController: UIViewController): UIViewController? {
        val index = pages.indexOf(viewController).takeIf { it >= 0 } ?: return null
        if (!(index < pages.count() - 1)) { return null }
                return pages[index + 1]
    }
}

