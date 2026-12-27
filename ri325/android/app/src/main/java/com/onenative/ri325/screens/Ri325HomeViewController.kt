package com.onenative.ri325.screens

import com.onenative.ri325.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri325HomeViewController  : UIViewController() {
    val composeButton = UIButton(type = UIButton.ButtonType.system)
    val calendarButton = UIButton(type = UIButton.ButtonType.system)
    val scanButton = UIButton(type = UIButton.ButtonType.system)
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "ri-325"
        view.backgroundColor = UIColor.white
        composeButton.setTitle("Mail, messages and contacts", UIControl.State.normal)
        calendarButton.setTitle("Calendar and contacts", UIControl.State.normal)
        scanButton.setTitle("Bluetooth", UIControl.State.normal)
        composeButton.addTarget(this, action = { this.openCompose() }, UIControl.Event.touchUpInside)
        calendarButton.addTarget(this, action = { this.openCalendar() }, UIControl.Event.touchUpInside)
        scanButton.addTarget(this, action = { this.openScan() }, UIControl.Event.touchUpInside)
        composeButton.frame = CGRect(x = 20, y = 140, width = 320, height = 44)
        calendarButton.frame = CGRect(x = 20, y = 200, width = 320, height = 44)
        scanButton.frame = CGRect(x = 20, y = 260, width = 320, height = 44)
        view.addSubview(composeButton)
        view.addSubview(calendarButton)
        view.addSubview(scanButton)
    }
    fun openCompose() {
        navigationController?.pushViewController(Ri325ComposeViewController(), animated = true)
    }
    fun openCalendar() {
        navigationController?.pushViewController(Ri325CalendarViewController(), animated = true)
    }
    fun openScan() {
        navigationController?.pushViewController(Ri325ScanViewController(), animated = true)
    }
}

