package com.onenative.ri325.screens

import com.onenative.ri325.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri325ComposeViewController  : UIViewController(), MFMailComposeViewControllerDelegate, MFMessageComposeViewControllerDelegate, CNContactPickerDelegate {
    val statusLabel = UILabel()
    val mailButton = UIButton(type = UIButton.ButtonType.system)
    val messageButton = UIButton(type = UIButton.ButtonType.system)
    val pickButton = UIButton(type = UIButton.ButtonType.system)
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Compose"
        view.backgroundColor = UIColor.white
        statusLabel.text = "Nothing yet"
        mailButton.setTitle("Send mail", UIControl.State.normal)
        messageButton.setTitle("Send message", UIControl.State.normal)
        pickButton.setTitle("Pick a contact", UIControl.State.normal)
        mailButton.addTarget(this, action = { this.sendMail() }, UIControl.Event.touchUpInside)
        messageButton.addTarget(this, action = { this.sendMessage() }, UIControl.Event.touchUpInside)
        pickButton.addTarget(this, action = { this.pickContact() }, UIControl.Event.touchUpInside)
        statusLabel.frame = CGRect(x = 20, y = 120, width = 320, height = 44)
        mailButton.frame = CGRect(x = 20, y = 180, width = 320, height = 44)
        messageButton.frame = CGRect(x = 20, y = 240, width = 320, height = 44)
        pickButton.frame = CGRect(x = 20, y = 300, width = 320, height = 44)
        view.addSubview(statusLabel)
        view.addSubview(mailButton)
        view.addSubview(messageButton)
        view.addSubview(pickButton)
    }
    fun sendMail() {
        if (!(MFMailComposeViewController.canSendMail())) { statusLabel.text = "No mail app"
            return }
        val composer = MFMailComposeViewController()
        composer.mailComposeDelegate = this
        composer.setToRecipients(listOf("ri325@example.com"))
        composer.setSubject("ri-325")
        composer.setMessageBody("Sent from a UIKit screen", isHTML = false)
        present(composer, animated = true)
    }
    fun sendMessage() {
        if (!(MFMessageComposeViewController.canSendText())) { statusLabel.text = "No messages app"
            return }
        val composer = MFMessageComposeViewController()
        composer.messageComposeDelegate = this
        composer.recipients = listOf("5550325")
        composer.body = "Hello from ri-325"
        present(composer, animated = true)
    }
    fun pickContact() {
        val picker = CNContactPickerViewController()
        picker.delegate = this
        present(picker, animated = true)
    }
    override fun mailComposeControllerDidFinishWith(controller: MFMailComposeViewController, result: MFMailComposeResult, error: Throwable?) {
        statusLabel.text = "Mail finished: ${result.rawValue}"
        controller.dismiss(animated = true)
    }
    override fun messageComposeViewControllerDidFinishWith(controller: MFMessageComposeViewController, result: MessageComposeResult) {
        statusLabel.text = "Message finished: ${result.rawValue}"
        controller.dismiss(animated = true)
    }
    override fun contactPickerDidSelect(picker: CNContactPickerViewController, contact: CNContact) {
        statusLabel.text = "Picked ${contact.givenName} ${contact.familyName}"
    }
    override fun contactPickerDidCancel(picker: CNContactPickerViewController) {
        statusLabel.text = "Picker cancelled"
    }
}

