package com.onenative.headerskit.screens

import com.onenative.headerskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class HomeViewController  : UIViewController() {
    val label = UILabel()
    val sender = Sender()
    override fun viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.systemBackground
        label.text = "Headers"
        view.addSubview(label)
        sender.start()
    }
}

