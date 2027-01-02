package com.onenative.formatskit.screens

import com.onenative.formatskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class HomeViewController  : UIViewController() {
    val label = UILabel()
    var level = 2.5
    override fun viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.white
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate(listOf(label.centerXAnchor.constraint(equalTo = view.centerXAnchor), label.centerYAnchor.constraint(equalTo = view.centerYAnchor)))
        for (line in Report().lines()) {
            print("ri356 ${line}\n")
        }
        label.text = swiftFormat("%.2f", level) + " " + swiftFormat(java.util.Locale.getDefault(), "%.2f", level) + " " + swiftFormat(java.util.Locale.getDefault(), "%.1f", level)
    }
}

