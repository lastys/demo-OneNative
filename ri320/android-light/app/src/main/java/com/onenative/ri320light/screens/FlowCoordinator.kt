package com.onenative.ri320light.screens

import com.onenative.ri320light.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class FlowCoordinator(override val navigationController: UINavigationController) : Coordinator {
    override var childCoordinators: List<Coordinator> = emptyList()
    override fun start() {

    }
    fun add(child: Coordinator) {
        this.childCoordinators = this.childCoordinators + listOf(child)
        child.start()
    }
    fun childDidFinish(child: Coordinator?) {
        for ((index, coordinator) in childCoordinators.withIndex()) {
            if (coordinator === child) {
                this.childCoordinators = this.childCoordinators.toMutableList().also { it.removeAt(index) }
                break
            }
        }
    }
}

