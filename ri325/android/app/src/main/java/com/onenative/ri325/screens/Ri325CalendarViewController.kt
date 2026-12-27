package com.onenative.ri325.screens

import com.onenative.ri325.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri325CalendarViewController  : UIViewController(), EKEventEditViewDelegate, CNContactViewControllerDelegate {
    val store = EKEventStore()
    val contacts = CNContactStore()
    var saved: EKEvent? = null
    val statusLabel = UILabel()
    val loadButton = UIButton(type = UIButton.ButtonType.system)
    val weeklyButton = UIButton(type = UIButton.ButtonType.system)
    val laterButton = UIButton(type = UIButton.ButtonType.system)
    val editButton = UIButton(type = UIButton.ButtonType.system)
    val countButton = UIButton(type = UIButton.ButtonType.system)
    val newContactButton = UIButton(type = UIButton.ButtonType.system)
    val showContactButton = UIButton(type = UIButton.ButtonType.system)
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Calendar"
        view.backgroundColor = UIColor.white
        statusLabel.text = "Not loaded"
        statusLabel.numberOfLines = 0
        loadButton.setTitle("Count this week's events", UIControl.State.normal)
        weeklyButton.setTitle("Save a weekly event", UIControl.State.normal)
        laterButton.setTitle("Move it and the later ones an hour", UIControl.State.normal)
        editButton.setTitle("New event in the calendar app", UIControl.State.normal)
        countButton.setTitle("Count the contacts", UIControl.State.normal)
        newContactButton.setTitle("New contact in the contacts app", UIControl.State.normal)
        showContactButton.setTitle("Show a contact in the contacts app", UIControl.State.normal)
        loadButton.addTarget(this, action = { this.loadEvents() }, UIControl.Event.touchUpInside)
        weeklyButton.addTarget(this, action = { this.saveWeekly() }, UIControl.Event.touchUpInside)
        laterButton.addTarget(this, action = { this.moveLater() }, UIControl.Event.touchUpInside)
        editButton.addTarget(this, action = { this.editEvent() }, UIControl.Event.touchUpInside)
        countButton.addTarget(this, action = { this.countContacts() }, UIControl.Event.touchUpInside)
        newContactButton.addTarget(this, action = { this.newContact() }, UIControl.Event.touchUpInside)
        showContactButton.addTarget(this, action = { this.showContact() }, UIControl.Event.touchUpInside)
        statusLabel.frame = CGRect(x = 20, y = 110, width = 320, height = 66)
        loadButton.frame = CGRect(x = 20, y = 190, width = 320, height = 44)
        weeklyButton.frame = CGRect(x = 20, y = 240, width = 320, height = 44)
        laterButton.frame = CGRect(x = 20, y = 290, width = 320, height = 44)
        editButton.frame = CGRect(x = 20, y = 340, width = 320, height = 44)
        countButton.frame = CGRect(x = 20, y = 390, width = 320, height = 44)
        newContactButton.frame = CGRect(x = 20, y = 440, width = 320, height = 44)
        showContactButton.frame = CGRect(x = 20, y = 490, width = 320, height = 44)
        view.addSubview(statusLabel)
        view.addSubview(loadButton)
        view.addSubview(weeklyButton)
        view.addSubview(laterButton)
        view.addSubview(editButton)
        view.addSubview(countButton)
        view.addSubview(newContactButton)
        view.addSubview(showContactButton)
    }
    fun loadEvents() {
        store.requestFullAccessToEvents() { granted, _ ->
            if (!(granted)) {
                DispatchQueue.main.async() { this.statusLabel.text = "No calendar access" }
                return@requestFullAccessToEvents
            }
            val start = Date()
            val end = start.addingTimeInterval(7 * 24 * 3600)
            val predicate = this.store.predicateForEvents(withStart = start, end = end, calendars = null)
            val events = this.store.events(matching = predicate)
            val repeating = events.filter { it.hasRecurrenceRules }.count
            DispatchQueue.main.async() { this.statusLabel.text = "${events.count} events this week, ${repeating} repeating" }
        }
    }
    fun saveWeekly() {
        store.requestFullAccessToEvents() { granted, _ ->
            val self = this
            if (self == null) {
                return@requestFullAccessToEvents
            }
            if (!(granted)) {
                return@requestFullAccessToEvents
            }
            val event = EKEvent(eventStore = this.store)
            event.title = "ri-325 weekly"
            event.startDate = Date().addingTimeInterval(3600)
            event.endDate = event.startDate!!.addingTimeInterval(1800)
            event.calendar = this.store.defaultCalendarForNewEvents
            event.addRecurrenceRule(EKRecurrenceRule(recurrenceWith = EKRecurrenceFrequency.weekly, interval = 1, end = EKRecurrenceEnd(occurrenceCount = 4)))
            try {
                this.store.save(event, span = EKSpan.thisEvent)
                this.saved = event
                DispatchQueue.main.async() { this.statusLabel.text = "Saved, repeats: ${event.hasRecurrenceRules}" }
            } catch (error: Exception) {
                DispatchQueue.main.async() { this.statusLabel.text = error.localizedDescription }
            }
        }
    }
    fun moveLater() {
        val first = saved ?: run { statusLabel.text = "Save the weekly event first"; return }
        val predicate = store.predicateForEvents(withStart = first.startDate!!.addingTimeInterval(6 * 24 * 3600), end = first.startDate!!.addingTimeInterval(8 * 24 * 3600), calendars = null)
        val second = store.events(matching = predicate).firstOrNull { it.title == "ri-325 weekly" } ?: run { statusLabel.text = "No second week found"; return }
        second.startDate = second.startDate!!.addingTimeInterval(3600)
        second.endDate = second.endDate.addingTimeInterval(3600)
        try {
            store.save(second, span = EKSpan.futureEvents)
            statusLabel.text = "Moved from the second week on"
        } catch (error: Exception) {
            statusLabel.text = error.localizedDescription
        }
    }
    fun editEvent() {
        val event = EKEvent(eventStore = store)
        event.title = "ri-325 from the edit screen"
        event.startDate = Date().addingTimeInterval(7200)
        event.endDate = event.startDate!!.addingTimeInterval(3600)
        val controller = EKEventEditViewController()
        controller.eventStore = store
        controller.event = event
        controller.editViewDelegate = this
        present(controller, animated = true)
    }
    fun countContacts() {
        contacts.requestAccess(`for` = CNEntityType.contacts) { granted, _ ->
            val self = this
            if (self == null) {
                return@requestAccess
            }
            if (!(granted)) {
                return@requestAccess
            }
            val request = CNContactFetchRequest(keysToFetch = listOf(CNContactGivenNameKey))
            var count = 0
            runCatching { this.contacts.enumerateContacts(with = request) { _, _ -> count += 1 } }.getOrNull()
            DispatchQueue.main.async() { this.statusLabel.text = "${count} contacts" }
        }
    }
    fun newContact() {
        val contact = CNMutableContact()
        contact.givenName = "Ri"
        contact.familyName = "Threetwofive"
        contact.phoneNumbers = listOf(CNLabeledPhoneNumber(label = CNLabelPhoneNumberMobile, value = CNPhoneNumber(stringValue = "5550325")))
        val controller = CNContactViewController.forNewContact(contact)
        controller.delegate = this
        navigationController?.pushViewController(controller, animated = true)
    }
    fun showContact() {
        contacts.requestAccess(`for` = CNEntityType.contacts) { granted, _ ->
            val self = this
            if (self == null) {
                return@requestAccess
            }
            if (!(granted)) {
                return@requestAccess
            }
            val request = CNContactFetchRequest(keysToFetch = listOf(CNContactViewController.descriptorForRequiredKeys()))
            var first: CNContact? = null
            runCatching { this.contacts.enumerateContacts(with = request) { contact, stop ->
                first = contact
                stop.pointee = true
            } }.getOrNull()
            DispatchQueue.main.async() {
                val contact = first
                if (contact == null) {
                    this.statusLabel.text = "No contact on the phone"
                    return@async
                }
                this.statusLabel.text = "Showing ${contact.givenName}"
                this.navigationController?.pushViewController(CNContactViewController.forContact(contact), animated = true)
            }
        }
    }
    override fun eventEditViewControllerDidCompleteWith(controller: EKEventEditViewController, action: EKEventEditViewAction) {
        statusLabel.text = "Calendar app closed: ${action.rawValue}"
        controller.dismiss(animated = true)
    }
    override fun contactViewControllerDidCompleteWith(viewController: CNContactViewController, contact: CNContact?) {
        statusLabel.text = "Contacts app closed"
        navigationController?.popToViewController(this, animated = true)
    }
}

