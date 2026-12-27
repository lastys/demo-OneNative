package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri261WelcomeController  : UIViewController() {
    val greeting: UILabel = run {
        val label = UILabel()
        label.text = "Welcome"
        label.textAlignment = NSTextAlignment.center
        label
    }
    override fun viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.white
        view.addSubview(greeting)
        greeting.snp.makeConstraints { make ->
            make.center.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(16)
        }
    }
}

