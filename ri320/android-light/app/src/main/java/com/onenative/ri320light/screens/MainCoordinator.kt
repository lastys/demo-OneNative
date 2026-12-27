package com.onenative.ri320light.screens

import com.onenative.ri320light.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

interface Coordinator {
    var childCoordinators: List<Coordinator>
    val navigationController: UINavigationController
    fun start()
}

class MainCoordinator(override val navigationController: UINavigationController) : Coordinator {
    override var childCoordinators: List<Coordinator> = emptyList()
    override fun start() {
        val home = HomeViewController.instantiate()
        home.title = "Home"
        home.onBuy = { count -> this.showDetail(count = count) }
        home.onHelp = { this.showHelp() }
        home.onFixed = { this.showFixed() }
        navigationController.pushViewController(home, animated = false)
    }
    fun showDetail(count: Int) {
        val detail = DetailViewController.instantiate()
        detail.count = count
        detail.onDone = { this.navigationController.popViewController(animated = true) }
        navigationController.pushViewController(detail, animated = true)
    }
    fun showFixed() {
        val fixed = FixedViewController.instantiate()
        fixed.onBack = { this.navigationController.popViewController(animated = true) }
        navigationController.pushViewController(fixed, animated = true)
    }
    fun showHelp() {
        val help = HelpViewController.instantiate()
        help.onClose = { this.navigationController.dismiss(animated = true) }
        navigationController.present(help, animated = true)
    }
}

