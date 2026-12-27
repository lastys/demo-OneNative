package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri261DetailController(val name: String) : UIViewController() {
    val label = UILabel()
    val button = UIButton(type = UIButton.ButtonType.system)
    val slider = UISlider()
    val segments = UISegmentedControl(items = listOf("A", "B"))
    val spinner = UIActivityIndicatorView(style = UIFont.Weight.medium)
    init { }
    override fun viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.white
        label.text = name
        button.setTitle("Delete", `for` = UIControl.State.normal)
        button.addTarget(this, action = { this.deleteTapped() }, `for` = UIControl.Event.touchUpInside)
        slider.addTarget(this, action = senderAction() { sender -> this.slid(sender.asSender()) }, `for` = UIControl.Event.valueChanged)
        segments.selectedSegmentIndex = 0
        val stack = UIStackView(arrangedSubviews = listOf(label, slider, segments, spinner, button))
        stack.axis = UIStackView.Axis.vertical
        stack.spacing = 12f
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate(listOf(stack.centerYAnchor.constraint(equalTo = view.centerYAnchor), stack.leadingAnchor.constraint(equalTo = view.leadingAnchor, constant = 16), stack.trailingAnchor.constraint(equalTo = view.trailingAnchor, constant = -16)))
        NotificationCenter.default.addObserver(this, selector = this::reload, name = UIApplication.didBecomeActiveNotification, `object` = null)
    }
    fun reload() {
        spinner.startAnimating()
    }
    fun slid(sender: UISlider) {
        label.text = "${(sender.value * 100).toInt()}%"
    }
    fun deleteTapped() {
        val alert = UIAlertController(title = "Delete?", message = null, preferredStyle = UIAlertControllerStyle.Alert)
        alert.addAction(UIAlertAction(title = "Yes", style = UIAlertActionStyle.Destructive, handler = { this.navigationController?.popViewController(animated = true) }))
        alert.addAction(UIAlertAction(title = "No", style = UIAlertActionStyle.Cancel))
        UiAlerts.present(alert)
    }
}

