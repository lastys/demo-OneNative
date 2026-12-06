package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class BarkTabBarController                          : StateRestoringTabBarContr() {
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`); also not translatable as an expression tree: `super` - `super.viewDidLoad()`. Original Swift:
    // func viewDidLoad() {
    //     super.viewDidLoad()
    //     self.tabBar.tintColor = BKColor.grey.darken4
    // 
    //     self.viewControllers = [
    //         BarkNavigationController(rootViewController: HomeViewController(viewModel: HomeViewModel())),
    //         BarkNavigationController(rootViewController: MessageListViewController(viewModel: MessageListViewModel())),
    //         BarkNavigationController(rootViewController: MessageSettingsViewController(viewModel: MessageSettingsViewModel()))
    //     ]
    // 
    //     let tabBarItems = [UITabBarItem(title: "service".localized, image: UIImage(named: "baseline_gite_black_24pt"), tag: 0),
    //                        UITabBarItem(title: "historyMessage".localized, image: Icon.history, tag: 1),
    //                        UITabBarItem(title: "settings".localized, image: UIImage(named: "baseline_manage_accounts_black_24pt"), tag: 2)]
    //     for (index, viewController) in self.viewControllers!.enumerated() {
    //         viewController.tabBarItem = tabBarItems[index]
    //     }
    // }
    fun viewDidLoad() {
        TODO("Port from Swift: viewDidLoad")
    }
}

