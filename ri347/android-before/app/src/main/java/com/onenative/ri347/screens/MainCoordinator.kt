package com.onenative.ri347.screens

import com.onenative.ri347.support.*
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
        home.title = "Enter"
        home.onGo = { this.showDetail() }
        navigationController.pushViewController(home, animated = false)
    }
    fun showDetail() {
        val detail = DetailViewController.instantiate()
        navigationController.pushViewController(detail, animated = true)
    }
}

