package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri261CounterController  : UIViewController() {
    val label = UILabel()
    val button = UIButton(type = UIButton.ButtonType.system)
    var count = 0
    override fun viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.white
        label.text = "Hello"
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        button.setTitle("Tap", `for` = UIControl.State.normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(this, action = { this.tapped() }, `for` = UIControl.Event.touchUpInside)
        view.addSubview(button)
        NSLayoutConstraint.activate(listOf(label.centerXAnchor.constraint(equalTo = view.centerXAnchor), label.centerYAnchor.constraint(equalTo = view.centerYAnchor), button.topAnchor.constraint(equalTo = label.bottomAnchor, constant = 16), button.centerXAnchor.constraint(equalTo = view.centerXAnchor)))
    }
    fun tapped() {
        count += 1
        label.text = "Tapped ${count}"
    }
}

