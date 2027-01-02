package com.onenative.textskit.screens

import com.onenative.textskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class HomeViewController  : UIViewController() {
    val label = UILabel()
    override fun viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.white
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate(listOf(label.centerXAnchor.constraint(equalTo = view.centerXAnchor), label.centerYAnchor.constraint(equalTo = view.centerYAnchor)))
        for (line in Texts().report()) {
            print("ri355 ${line}\n")
        }
        label.text = "done"
    }
}

