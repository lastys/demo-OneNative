package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

open class ViewController  : UIViewController(), UIScrollViewDelegate {
    var customNavBar: CustomNavigationBar? = null
    var navBarType: NavBarType = NavBarType.default
        set(value) {
            field = value
            navBarTypeDidSet()
        }
    private fun navBarTypeDidSet() {
        setNavBar(navBarType)
    }
    var mainScrollView: UIScrollView? = null
        set(value) {
            field = value
            mainScrollViewDidSet()
        }
    private fun mainScrollViewDidSet() {
        if (navBarType == NavBarType.custom) {
            mainScrollView?.delegate = this
            mainScrollView?.contentInsetAdjustmentBehavior = UIScrollView.ContentInsetAdjustmentBehavior.never
            mainScrollView?.contentInset = this.additionalSafeAreaInsets
        }
    }
    override fun viewDidLoad() {
        super.viewDidLoad()
        setNavBar(navBarType)
    }
    override fun viewWillAppear(animated: Boolean) {
        super.viewWillAppear(animated)
        setNavBar(navBarType)
    }
    open fun setNavBar(type: NavBarType) {
        when (type) {
            NavBarType.default -> {
                setDefaultNavBar()
            }
            NavBarType.custom -> {
                removeNavBar()
                if (customNavBar != null) {
                val navBar = customNavBar!!
                navBar.isHidden = false
                } else {
                addCustomNavBar()
                }
            }
            NavBarType.hidden -> {
                removeNavBar()
            }
        }
    }
    open fun setDefaultNavBar() {
        navigationController?.navigationBar?.prefersLargeTitles = true
        extendedLayoutIncludesOpaqueBars = true
        navigationController?.navigationBar?.barTintColor = UIColor.black
        navigationController?.navigationBar?.tintColor = UIColor.white
        navigationController?.navigationBar?.isOpaque = true
        navigationController?.navigationBar?.isTranslucent = false
    }
    open fun removeNavBar() {
        navigationController?.navigationBar?.prefersLargeTitles = false
        navigationController?.navigationBar?.backgroundColor = UIColor.clear
        navigationController?.navigationBar?.setBackgroundImage(UIImage(), `for` = UIBarMetrics.default)
        navigationController?.navigationBar?.shadowImage = UIImage()
        navigationController?.navigationBar?.isTranslucent = true
        extendedLayoutIncludesOpaqueBars = true
    }
    open fun addCustomNavBar() {
        customNavBar = CustomNavigationBar()
        customNavBar?.title = navigationItem.title
        navigationItem.title = null
        view.addSubview(customNavBar!!)
        customNavBar?.snp?.makeConstraints { make ->
            make.top.leading.trailing.equalToSuperview()
            make.height.equalTo(CustomNavigationBar.height).priority(999)
            make.height.greaterThanOrEqualTo(CustomNavigationBar.smallHeight)
        }
        // `mainScrollView` insets for when using custom navigation bar
        var newSafeArea = view.safeAreaInsets
        newSafeArea = newSafeArea.with(top = CustomNavigationBar.height)
        newSafeArea = newSafeArea.with(bottom = AppDelegate.appDelegate.tabBarController.tabBar.frame.height)
        this.additionalSafeAreaInsets = newSafeArea
        viewSafeAreaInsetsDidChange()
    }
    override fun scrollViewDidScroll(scrollView: UIScrollView) {
        customNavBar?.snp?.updateConstraints { update ->
            update.height.equalTo(-scrollView.contentOffset.y).priority(999)
        }
    }
    override fun viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        // keep navigation bar on top
        customNavBar?.let { navBar ->
            view.bringSubviewToFront(navBar)
        }
    }
}

enum class NavBarType {
    default,
    custom,
    hidden
}

