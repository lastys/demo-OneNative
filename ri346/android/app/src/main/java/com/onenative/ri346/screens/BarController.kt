package com.onenative.ri346.screens

import com.onenative.ri346.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class BarController  : UIViewController() {
    val label = UILabel()
    var adds = 0
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Bar"
        view.backgroundColor = UIColor.white
        label.text = "No taps yet"
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate(listOf(label.centerXAnchor.constraint(equalTo = view.centerXAnchor), label.centerYAnchor.constraint(equalTo = view.centerYAnchor)))
        navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem = UIBarButtonItem.SystemItem.cancel, target = this, action = { this.cancelTapped() })
        navigationItem.rightBarButtonItems = listOf(UIBarButtonItem(title = "Table", style = UIBarButtonItem.Style.plain, target = this, action = { this.openTable() }), UIBarButtonItem(barButtonSystemItem = UIBarButtonItem.SystemItem.add, target = this, action = { this.addTapped() }))
    }
    fun cancelTapped() {
        label.text = "Cancel tapped"
    }
    fun addTapped() {
        adds += 1
        label.text = "Add tapped ${adds}"
    }
    fun openTable() {
        navigationController?.pushViewController(TableController(), animated = true)
    }
}

