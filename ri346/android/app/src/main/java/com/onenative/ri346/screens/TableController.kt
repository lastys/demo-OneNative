package com.onenative.ri346.screens

import com.onenative.ri346.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class TableController  : UIViewController() {
    val label = UILabel()
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Table"
        view.backgroundColor = UIColor.white
        label.text = "Nothing selected"
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate(listOf(label.centerXAnchor.constraint(equalTo = view.centerXAnchor), label.centerYAnchor.constraint(equalTo = view.centerYAnchor)))
        val edit = UIBarButtonItem(title = "Edit", style = UIBarButtonItem.Style.plain, target = this, action = { this.editTapped() })
        edit.isEnabled = false
        navigationItem.rightBarButtonItems = listOf(UIBarButtonItem(title = "Select all", style = UIBarButtonItem.Style.plain, target = this, action = { this.selectAll() }), edit)
    }
    fun selectAll() {
        label.text = "All selected"
    }
    fun editTapped() {
        label.text = "Edit tapped"
    }
}

