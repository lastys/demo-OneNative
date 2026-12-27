// onenative:generated-runtime
package com.onenative.ri325.screens

import com.onenative.ri325.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import android.Manifest
import android.content.ContentProviderOperation
import android.content.ContentUris
import android.content.Intent
import android.net.Uri
import android.provider.ContactsContract
import android.provider.ContactsContract.CommonDataKinds.Email
import android.provider.ContactsContract.CommonDataKinds.Nickname
import android.provider.ContactsContract.CommonDataKinds.Organization
import android.provider.ContactsContract.CommonDataKinds.Phone
import android.provider.ContactsContract.CommonDataKinds.StructuredName
import android.provider.ContactsContract.Contacts
import android.provider.ContactsContract.Data
import android.provider.ContactsContract.RawContacts

enum class CNEntityType { contacts }

enum class CNAuthorizationStatus { notDetermined, restricted, denied, authorized, limited }

enum class CNContactSortOrder { none, userDefault, givenName, familyName }

enum class CNContactFormatterStyle { fullName, phoneticFullName }

const val CNContactIdentifierKey = "identifier"
const val CNContactGivenNameKey = "givenName"
const val CNContactMiddleNameKey = "middleName"
const val CNContactFamilyNameKey = "familyName"
const val CNContactNicknameKey = "nickname"
const val CNContactOrganizationNameKey = "organizationName"
const val CNContactJobTitleKey = "jobTitle"
const val CNContactPhoneNumbersKey = "phoneNumbers"
const val CNContactEmailAddressesKey = "emailAddresses"
const val CNContactImageDataKey = "imageData"
const val CNContactImageDataAvailableKey = "imageDataAvailable"
const val CNContactThumbnailImageDataKey = "thumbnailImageData"

// the labels of Contacts: the value is iOS's, `localizedString(forLabel:)` gives the text Android shows for it
const val CNLabelHome = "_\$!<Home>!\$_"
const val CNLabelWork = "_\$!<Work>!\$_"
const val CNLabelOther = "_\$!<Other>!\$_"
const val CNLabelEmailiCloud = "iCloud"
const val CNLabelPhoneNumberMobile = "_\$!<Mobile>!\$_"
const val CNLabelPhoneNumberiPhone = "iPhone"
const val CNLabelPhoneNumberMain = "_\$!<Main>!\$_"
const val CNLabelPhoneNumberHomeFax = "_\$!<HomeFAX>!\$_"
const val CNLabelPhoneNumberWorkFax = "_\$!<WorkFAX>!\$_"
const val CNLabelPhoneNumberPager = "_\$!<Pager>!\$_"

/** iOS's labels and the types of Android's rows they are: a label that is none of them is a label of the user's own (type 0). */
internal object CNLabels {
    private val phones = mapOf(
        CNLabelPhoneNumberMobile to Phone.TYPE_MOBILE, CNLabelPhoneNumberiPhone to Phone.TYPE_MOBILE, CNLabelPhoneNumberMain to Phone.TYPE_MAIN, CNLabelPhoneNumberHomeFax to Phone.TYPE_FAX_HOME,
        CNLabelPhoneNumberWorkFax to Phone.TYPE_FAX_WORK, CNLabelPhoneNumberPager to Phone.TYPE_PAGER, CNLabelHome to Phone.TYPE_HOME, CNLabelWork to Phone.TYPE_WORK, CNLabelOther to Phone.TYPE_OTHER,
    )
    private val emails = mapOf(CNLabelHome to Email.TYPE_HOME, CNLabelWork to Email.TYPE_WORK, CNLabelOther to Email.TYPE_OTHER)

    fun phoneType(label: String?): Pair<Int, String?> = phones[label]?.let { it to null } ?: if (label.isNullOrEmpty()) Phone.TYPE_OTHER to null else 0 to label
    fun emailType(label: String?): Pair<Int, String?> = emails[label]?.let { it to null } ?: if (label.isNullOrEmpty()) Email.TYPE_OTHER to null else 0 to label

    /** The label of a row as iOS names it: a type Android has is iOS's constant, a label of the user's own stays. */
    fun phoneLabel(type: Int, own: String?): String? = if (type == 0) own else phones.entries.firstOrNull { it.value == type }?.key ?: OneNativeActivity.context.getString(Phone.getTypeLabelResource(type))
    fun emailLabel(type: Int, own: String?): String? = if (type == 0) own else emails.entries.firstOrNull { it.value == type }?.key ?: OneNativeActivity.context.getString(Email.getTypeLabelResource(type))

    /** The text Android shows for a label: the phone's own words for its types. */
    fun localized(label: String): String = phones[label]?.let { OneNativeActivity.context.getString(Phone.getTypeLabelResource(it)) } ?: label
}

class CNError(message: String) : Exception(message)

class CNPhoneNumber(val stringValue: String) {
    override fun equals(other: Any?) = other is CNPhoneNumber && other.stringValue == stringValue
    override fun hashCode() = stringValue.hashCode()
}

/** Swift's `CNLabeledValue<CNPhoneNumber>`. The label is iOS's (`CNLabelPhoneNumberMobile`), or the user's own. */
class CNLabeledPhoneNumber(val label: String?, val value: CNPhoneNumber) {
    companion object { fun localizedString(forLabel: String) : = CNLabels.localized(forLabel) }
}

/** Swift's `CNLabeledValue<NSString>`, an e-mail address. */
class CNLabeledText(val label: String?, val value: String) {
    companion object { fun localizedString(forLabel: String) : = CNLabels.localized(forLabel) }
}

class CNContactPredicate internal constructor(internal val matches: (identifier: String, name: String) -> Boolean)

/** Swift's `CNContact`. A property whose key was not asked for is empty here; on iOS reading it stops the app. Only a [CNMutableContact] is changed by the app (Swift does not let it change this one). */
open class CNContact internal constructor(identifier: String, internal val displayName: String) {
    var identifier = identifier
        internal set
    /** The keys of what a [CNMutableContact] was given since it was read: a save writes those and leaves the rest of the contact as it is. */
    internal val changed = mutableSetOf<String>()
    internal var tracking = false
    private fun <T> change(key: String, value: T): T { if (tracking) changed += key; return value }

    var givenName = ""
        set(value) { field = change(CNContactGivenNameKey, value) }
    var middleName = ""
        set(value) { field = change(CNContactMiddleNameKey, value) }
    var familyName = ""
        set(value) { field = change(CNContactFamilyNameKey, value) }
    var nickname = ""
        set(value) { field = change(CNContactNicknameKey, value) }
    var organizationName = ""
        set(value) { field = change(CNContactOrganizationNameKey, value) }
    var jobTitle = ""
        set(value) { field = change(CNContactJobTitleKey, value) }
    var phoneNumbers: List<CNLabeledPhoneNumber> = emptyList()
        set(value) { field = change(CNContactPhoneNumbersKey, value) }
    var emailAddresses: List<CNLabeledText> = emptyList()
        set(value) { field = change(CNContactEmailAddressesKey, value) }
    var imageData: ByteArray? = null
        internal set
    var thumbnailImageData: ByteArray? = null
        internal set
    val imageDataAvailable: Boolean get() = imageData != null || thumbnailImageData != null

    /** Swift's `mutableCopy() as? CNMutableContact`: a copy whose changes [CNSaveRequest] saves. */
    fun mutableCopy(): CNMutableContact? = CNMutableContact(identifier, displayName).also { copy ->
        copy.tracking = false
        copy.givenName = givenName
        copy.middleName = middleName
        copy.familyName = familyName
        copy.nickname = nickname
        copy.organizationName = organizationName
        copy.jobTitle = jobTitle
        copy.phoneNumbers = phoneNumbers
        copy.emailAddresses = emailAddresses
        copy.imageData = imageData
        copy.thumbnailImageData = thumbnailImageData
        copy.tracking = true
    }

    override fun equals(other: Any?) = other is CNContact && other.identifier == identifier
    override fun hashCode() = identifier.hashCode()

    companion object {
        /** As in Contacts, each word of [matchingName] starts a word of the contact's name. */
        fun predicateForContacts(matchingName: String): CNContactPredicate {
            val words = matchingName.split(' ').filter { it.isNotEmpty() }
            return CNContactPredicate { _, name -> words.isNotEmpty() && name.split(' ', '-').let { parts -> words.all { word -> parts.any { it.startsWith(word, ignoreCase = true) } } } }
        }


        @JvmName("predicateForIdentifiers") fun predicateForContacts(withIdentifiers: List<String>) = CNContactPredicate { identifier, _ -> identifier in withIdentifiers }
    }
}

/** Swift's `CNMutableContact`: a new contact (its identifier is given when it is saved), or a copy of one to change. */
class CNMutableContact internal constructor(identifier: String, displayName: String) : CNContact(identifier, displayName) {
    constructor() : this("", "")

    init { tracking = true }
}

/**
 * Swift's `CNSaveRequest`. A new contact is saved on the phone, in no account (Android's "phone only" contacts); `toContainerWithIdentifier` is not read. An update writes what was changed since the contact was read, a delete
 * removes the whole contact. Groups are not in it: Android's groups belong to an account.
 */
class CNSaveRequest {
    internal sealed class Change(val contact: CNMutableContact) {
        class Add(contact: CNMutableContact) : Change(contact)
        class Update(contact: CNMutableContact) : Change(contact)
        class Delete(contact: CNMutableContact) : Change(contact)
    }

    internal val changes = mutableListOf<Change>()

    fun add(contact: CNMutableContact, @Suppress("UNUSED_PARAMETER") toContainerWithIdentifier: String?) { changes += Change.Add(contact) }
    fun update(contact: CNMutableContact) { changes += Change.Update(contact) }
    fun delete(contact: CNMutableContact) { changes += Change.Delete(contact) }
}

class CNContactFetchRequest(internal val keysToFetch: List<String>) {
    var predicate: CNContactPredicate? = null
    var sortOrder = CNContactSortOrder.none
    var unifyResults = true
}

/** The `stop` of Swift's `enumerateContacts`: `stop.pointee = true` ends it. */
class CNStopPointer { var pointee = false }

/** Swift's `CNContactStore` over Android's contacts provider (`ContactsContract`). */
class CNContactStore {
    suspend fun requestAccess(@Suppress("UNUSED_PARAMETER") `for`: CNEntityType): Boolean = OneNativeActivity.request(permissions)

    /** The completion handler is called on the main thread; on iOS, on a background one. */
    fun requestAccess(@Suppress("UNUSED_PARAMETER") `for`: CNEntityType, completionHandler: (Boolean, Throwable?) -> Unit) = OneNativeActivity.request(permissions) { completionHandler(it, null) }

    /** Throws without access. When the user was not asked yet, the question is shown first, as iOS does; on the main thread, which cannot wait for the answer, this call then still throws. */
    fun enumerateContacts(with: CNContactFetchRequest, usingBlock: (CNContact, CNStopPointer) -> Unit) {
        if (!OneNativeActivity.requestNow(permissions)) throw CNError("The app has no access to the contacts.")
        val stop = CNStopPointer()
        for (contact in read(with.keysToFetch, with.predicate, with.sortOrder)) {
            usingBlock(contact, stop)
            if (stop.pointee) return
        }
    }

    fun unifiedContacts(matching: CNContactPredicate, keysToFetch: List<String>): List<CNContact> = buildList {
        enumerateContacts(CNContactFetchRequest(keysToFetch).apply { predicate = matching }) { contact, _ -> add(contact) }
    }

    fun unifiedContact(withIdentifier: String, keysToFetch: List<String>): CNContact =
        unifiedContacts(CNContact.predicateForContacts(withIdentifiers = listOf(withIdentifier)), keysToFetch).firstOrNull() ?: throw CNError("There is no contact with this identifier.")

    /** Saves the request's changes in one batch, as iOS does: all of them or, when one fails, none. Asks for the permission to write the contacts first, as iOS asks for access. */
    fun execute(saveRequest: CNSaveRequest) {
        if (!OneNativeActivity.requestNow(writing)) throw CNError("The app has no access to the contacts.")
        val resolver = OneNativeActivity.context.contentResolver
        val operations = ArrayList<ContentProviderOperation>()
        val added = mutableListOf<Pair<CNMutableContact, Int>>()
        for (change in saveRequest.changes) {
            val contact = change.contact
            when (change) {
                is CNSaveRequest.Change.Add -> {
                    val first = operations.size
                    added += contact to first
                    operations += ContentProviderOperation.newInsert(RawContacts.CONTENT_URI).withValue(RawContacts.ACCOUNT_TYPE, null).withValue(RawContacts.ACCOUNT_NAME, null).build()
                    rows(contact, CNContactStore.ALL_KEYS.split(',').toSet()).filter { values -> values.keySet().any { it != Data.MIMETYPE && values.get(it) != null } }.forEach { values -> operations += ContentProviderOperation.newInsert(Data.CONTENT_URI).withValueBackReference(Data.RAW_CONTACT_ID, first).withValues(values).build() }
                }
                is CNSaveRequest.Change.Update -> {
                    val raw = rawContacts(contact.identifier).firstOrNull() ?: throw CNError("There is no contact with this identifier.")
                    val keys = contact.changed.toSet()
                    // a list is written again as a whole; a name, the nickname and the organization change the columns that were changed, in the row the contact has or a new one
                    for (kind in listOfNotNull(Phone.CONTENT_ITEM_TYPE.takeIf { CNContactPhoneNumbersKey in keys }, Email.CONTENT_ITEM_TYPE.takeIf { CNContactEmailAddressesKey in keys }))
                        operations += ContentProviderOperation.newDelete(Data.CONTENT_URI).withSelection("${Data.RAW_CONTACT_ID} = ? AND ${Data.MIMETYPE} = ?", arrayOf(raw.toString(), kind)).build()
                    for (values in rows(contact, keys)) {
                        val kind = values.getAsString(Data.MIMETYPE)
                        operations += if (kind == Phone.CONTENT_ITEM_TYPE || kind == Email.CONTENT_ITEM_TYPE || !hasRow(raw, kind)) ContentProviderOperation.newInsert(Data.CONTENT_URI).withValue(Data.RAW_CONTACT_ID, raw).withValues(values).build()
                        else ContentProviderOperation.newUpdate(Data.CONTENT_URI).withSelection("${Data.RAW_CONTACT_ID} = ? AND ${Data.MIMETYPE} = ?", arrayOf(raw.toString(), kind)).withValues(values.apply { remove(Data.MIMETYPE) }).build()
                    }
                }
                is CNSaveRequest.Change.Delete ->
                    operations += ContentProviderOperation.newDelete(RawContacts.CONTENT_URI).withSelection("${RawContacts.CONTACT_ID} = ?", arrayOf(contact.identifier)).build()
            }
        }
        if (operations.isEmpty()) return
        val results = try { resolver.applyBatch(ContactsContract.AUTHORITY, operations) } catch (e: Exception) { throw CNError(e.message ?: "The contacts could not be saved.") }
        for ((contact, at) in added) {
            val raw = results[at].uri?.let { ContentUris.parseId(it) } ?: continue
            resolver.query(RawContacts.CONTENT_URI, arrayOf(RawContacts.CONTACT_ID), "${RawContacts._ID} = ?", arrayOf(raw.toString()), null)?.use { row -> if (row.moveToFirst()) contact.identifier = row.getString(0) }
        }
        saveRequest.changes.forEach { it.contact.changed.clear() }
    }

    companion object {
        private val permissions = listOf(Manifest.permission.READ_CONTACTS)
        private val writing = listOf(Manifest.permission.READ_CONTACTS, Manifest.permission.WRITE_CONTACTS)

        /** The rows of a contact's data for [keys], each with its kind (`Data.MIMETYPE`); an empty value is a null column. */
        internal fun rows(contact: CNContact, keys: Set<String>): List<android.content.ContentValues> = buildList {
            fun row(kind: String, vararg values: Pair<String, Any?>) = android.content.ContentValues().apply {
                put(Data.MIMETYPE, kind)
                for ((column, value) in values) when (value) { null -> putNull(column); is Int -> put(column, value); else -> put(column, value.toString()) }
            }
            val names = listOf(CNContactGivenNameKey to StructuredName.GIVEN_NAME, CNContactMiddleNameKey to StructuredName.MIDDLE_NAME, CNContactFamilyNameKey to StructuredName.FAMILY_NAME).filter { it.first in keys }
            val name = mapOf(CNContactGivenNameKey to contact.givenName, CNContactMiddleNameKey to contact.middleName, CNContactFamilyNameKey to contact.familyName)
            if (names.isNotEmpty()) add(row(StructuredName.CONTENT_ITEM_TYPE, *names.map { (key, column) -> column to name[key]!!.ifEmpty { null } }.toTypedArray()))
            if (CNContactNicknameKey in keys) add(row(Nickname.CONTENT_ITEM_TYPE, Nickname.NAME to contact.nickname.ifEmpty { null }))
            val organization = listOfNotNull((Organization.COMPANY to contact.organizationName.ifEmpty { null }).takeIf { CNContactOrganizationNameKey in keys }, (Organization.TITLE to contact.jobTitle.ifEmpty { null }).takeIf { CNContactJobTitleKey in keys })
            if (organization.isNotEmpty()) add(row(Organization.CONTENT_ITEM_TYPE, *organization.toTypedArray()))
            if (CNContactPhoneNumbersKey in keys) for (number in contact.phoneNumbers) {
                val (type, own) = CNLabels.phoneType(number.label)
                add(row(Phone.CONTENT_ITEM_TYPE, Phone.NUMBER to number.value.stringValue, Phone.TYPE to type, Phone.LABEL to own))
            }
            if (CNContactEmailAddressesKey in keys) for (address in contact.emailAddresses) {
                val (type, own) = CNLabels.emailType(address.label)
                add(row(Email.CONTENT_ITEM_TYPE, Email.ADDRESS to address.value, Email.TYPE to type, Email.LABEL to own))
            }
        }

        private fun rawContacts(identifier: String): List<Long> = buildList {
            OneNativeActivity.context.contentResolver.query(RawContacts.CONTENT_URI, arrayOf(RawContacts._ID), "${RawContacts.CONTACT_ID} = ? AND ${RawContacts.DELETED} = 0", arrayOf(identifier), RawContacts._ID)?.use { row -> while (row.moveToNext()) add(row.getLong(0)) }
        }

        private fun hasRow(raw: Long, kind: String): Boolean =
            OneNativeActivity.context.contentResolver.query(Data.CONTENT_URI, arrayOf(Data._ID), "${Data.RAW_CONTACT_ID} = ? AND ${Data.MIMETYPE} = ?", arrayOf(raw.toString(), kind), null)?.use { it.count > 0 } == true

        fun authorizationStatus(@Suppress("UNUSED_PARAMETER") `for`: CNEntityType): CNAuthorizationStatus = when {
            OneNativeActivity.isGranted(permissions) -> CNAuthorizationStatus.authorized
            OneNativeActivity.wasAsked(permissions) -> CNAuthorizationStatus.denied
            else -> CNAuthorizationStatus.notDetermined
        }

        internal const val ALL_NAMES = "$CNContactGivenNameKey,$CNContactMiddleNameKey,$CNContactFamilyNameKey,$CNContactNicknameKey,$CNContactOrganizationNameKey"
        internal const val ALL_KEYS = "$ALL_NAMES,$CNContactJobTitleKey,$CNContactPhoneNumbersKey,$CNContactEmailAddressesKey,$CNContactImageDataKey,$CNContactThumbnailImageDataKey"

        /** The contacts of the provider, with what the keys ask for. */
        internal fun read(keysToFetch: List<String>, predicate: CNContactPredicate?, order: CNContactSortOrder): List<CNContact> {
            val resolver = OneNativeActivity.context.contentResolver
            val keys = keysToFetch.flatMap { it.split(',') }.toSet()
            val contacts = LinkedHashMap<String, CNContact>()
            resolver.query(Contacts.CONTENT_URI, arrayOf(Contacts._ID, Contacts.DISPLAY_NAME_PRIMARY), null, null, Contacts._ID)?.use { rows ->
                while (rows.moveToNext()) {
                    val (id, name) = rows.getString(0) to rows.getString(1).orEmpty()
                    if (predicate == null || predicate.matches(id, name)) contacts[id] = CNContact(id, name)
                }
            }
            val kinds = buildList {
                add(StructuredName.CONTENT_ITEM_TYPE)   // also for the order
                if (CNContactNicknameKey in keys) add(Nickname.CONTENT_ITEM_TYPE)
                if (CNContactOrganizationNameKey in keys || CNContactJobTitleKey in keys) add(Organization.CONTENT_ITEM_TYPE)
                if (CNContactPhoneNumbersKey in keys) add(Phone.CONTENT_ITEM_TYPE)
                if (CNContactEmailAddressesKey in keys) add(Email.CONTENT_ITEM_TYPE)
            }
            val sorting = HashMap<String, Pair<String, String>>()
            // the generic columns: what each means depends on the row's kind. The user's own choice of a number or a name comes first
            val columns = arrayOf(Data.CONTACT_ID, Data.MIMETYPE, Data.DATA1, Data.DATA2, Data.DATA3, Data.DATA4, Data.DATA5)
            val one = contacts.keys.singleOrNull()
            resolver.query(Data.CONTENT_URI, columns, "${Data.MIMETYPE} IN (${kinds.joinToString { "?" }})" + (if (one != null) " AND ${Data.CONTACT_ID} = ?" else ""),
                (kinds + listOfNotNull(one)).toTypedArray(), "${Data.CONTACT_ID}, ${Data.IS_SUPER_PRIMARY} DESC, ${Data._ID}")?.use { row ->
                while (row.moveToNext()) {
                    val contact = contacts[row.getString(0)] ?: continue
                    fun text(column: Int) = row.getString(column).orEmpty()
                    when (row.getString(1)) {
                        StructuredName.CONTENT_ITEM_TYPE -> if (contact.identifier !in sorting) {
                            sorting[contact.identifier] = text(3) to text(4)
                            if (CNContactGivenNameKey in keys) contact.givenName = text(3)
                            if (CNContactFamilyNameKey in keys) contact.familyName = text(4)
                            if (CNContactMiddleNameKey in keys) contact.middleName = text(6)
                        }
                        Nickname.CONTENT_ITEM_TYPE -> if (contact.nickname.isEmpty()) contact.nickname = text(2)
                        Organization.CONTENT_ITEM_TYPE -> {
                            if (CNContactOrganizationNameKey in keys && contact.organizationName.isEmpty()) contact.organizationName = text(2)
                            if (CNContactJobTitleKey in keys && contact.jobTitle.isEmpty()) contact.jobTitle = text(5)
                        }
                        Phone.CONTENT_ITEM_TYPE -> contact.phoneNumbers += CNLabeledPhoneNumber(CNLabels.phoneLabel(row.getInt(3), row.getString(4)), CNPhoneNumber(text(2)))
                        Email.CONTENT_ITEM_TYPE -> contact.emailAddresses += CNLabeledText(CNLabels.emailLabel(row.getInt(3), row.getString(4)), text(2))
                    }
                }
            }
            if (keys.any { it in setOf(CNContactImageDataKey, CNContactThumbnailImageDataKey, CNContactImageDataAvailableKey) })
                for (contact in contacts.values) {
                    fun photo(large: Boolean) = Contacts.openContactPhotoInputStream(resolver, ContentUris.withAppendedId(Contacts.CONTENT_URI, contact.identifier.toLong()), large)?.use { it.readBytes() }
                    contact.thumbnailImageData = photo(large = false)
                    if (contact.thumbnailImageData != null && CNContactImageDataKey in keys) contact.imageData = photo(large = true)
                }
            fun by(first: (CNContact) -> String?, second: (CNContact) -> String?) =
                contacts.values.sortedWith(compareBy(String.CASE_INSENSITIVE_ORDER, { c: CNContact -> first(c).orEmpty() }).thenBy(String.CASE_INSENSITIVE_ORDER) { second(it).orEmpty() })
            return when (order) {
                CNContactSortOrder.givenName, CNContactSortOrder.userDefault -> by({ sorting[it.identifier]?.first }, { sorting[it.identifier]?.second })
                CNContactSortOrder.familyName -> by({ sorting[it.identifier]?.second }, { sorting[it.identifier]?.first })
                CNContactSortOrder.none -> contacts.values.toList()
            }
        }
    }
}

class CNContactFormatter {
    var style = CNContactFormatterStyle.fullName

    fun string(from: CNContact): String? = string(from, style)

    companion object {
        fun string(from: CNContact, @Suppress("UNUSED_PARAMETER") style: CNContactFormatterStyle): String? =
            listOf(from.givenName, from.middleName, from.familyName).filter { it.isNotEmpty() }.joinToString(" ").ifEmpty { from.nickname }.ifEmpty { from.organizationName }.ifEmpty { null }

        fun descriptorForRequiredKeys(@Suppress("UNUSED_PARAMETER") `for`: CNContactFormatterStyle): String = CNContactStore.ALL_NAMES
    }
}

/** Swift's `CNContactProperty`: one number or address the user picked, with its contact. */
class CNContactProperty internal constructor(val contact: CNContact, val key: String, val value: Any?, val label: String?, val identifier: String?)

interface CNContactPickerDelegate {
    fun contactPickerDidCancel(picker: CNContactPickerViewController) {}
    fun contactPickerDidSelect(picker: CNContactPickerViewController, contact: CNContact) {}
    /** A delegate with this method lets the user pick several contacts on iOS; Android's picker gives one. */
    fun contactPickerDidSelectContacts(picker: CNContactPickerViewController, contacts: List<CNContact>) { contacts.forEach { contactPickerDidSelect(picker, it) } }
}

/** A delegate that is told of one number or address (Swift's `contactPicker(_:didSelect:)` of a `CNContactProperty`): the picker shows the numbers, or the addresses when they are all its `displayedPropertyKeys` ask for. */
interface CNContactPropertyPickerDelegate  : CNContactPickerDelegate {
    fun contactPickerDidSelectContactProperty(picker: CNContactPickerViewController, contactProperty: CNContactProperty)
}

/**
 * Swift's `CNContactPickerViewController` over the phone's own contact picker. iOS hands the whole contact over without a permission. Android gives only the name of the picked contact, so the app then asks for the
 * contacts permission; when the user refuses it, the contact has its name and nothing else.
 */
class CNContactPickerViewController  : OneNativeSystemController() {
    var delegate: CNContactPickerDelegate? = null
    var displayedPropertyKeys: List<String>? = null

    override fun open() {
        (delegate as? CNContactPropertyPickerDelegate)?.let { return openForProperty(it) }
        val opened = OneNativeActivity.open(Intent(Intent.ACTION_PICK, Contacts.CONTENT_URI)) { answer ->
            val picked = answer.data?.data
            if (picked == null) finish { delegate?.contactPickerDidCancel(this) }
            else OneNativeActivity.request(listOf(Manifest.permission.READ_CONTACTS)) { allowed ->
                val contact = contact(picked, allowed)
                finish { if (contact == null) delegate?.contactPickerDidCancel(this) else delegate?.contactPickerDidSelectContacts(this, listOf(contact)) }
            }
        }
        if (!opened) finish { delegate?.contactPickerDidCancel(this) }
    }

    /** The picker of numbers, or of addresses: Android lets the app read the row that was picked, so no permission is asked. */
    private fun openForProperty(told: CNContactPropertyPickerDelegate) {
        val emails = displayedPropertyKeys?.let { it.isNotEmpty() && it.all { key -> key == CNContactEmailAddressesKey } } == true
        val opened = OneNativeActivity.open(Intent(Intent.ACTION_PICK).setType(if (emails) Email.CONTENT_TYPE else Phone.CONTENT_TYPE)) { answer ->
            val property = answer.data?.data?.let { property(it, emails) }
            finish { if (property == null) told.contactPickerDidCancel(this) else told.contactPickerDidSelectContactProperty(this, property) }
        }
        if (!opened) finish { told.contactPickerDidCancel(this) }
    }

    private fun property(picked: Uri, email: Boolean): CNContactProperty? =
        OneNativeActivity.context.contentResolver.query(picked, arrayOf(Data._ID, Data.CONTACT_ID, Data.DISPLAY_NAME_PRIMARY, Data.DATA1, Data.DATA2, Data.DATA3), null, null, null)?.use { row ->
            if (!row.moveToFirst()) return@use null
            val name = row.getString(2).orEmpty()
            val contact = CNContact(row.getString(1), name).apply {
                givenName = name.substringBeforeLast(' ')
                familyName = name.substringAfterLast(' ', "")
            }
            val text = row.getString(3).orEmpty()
            if (email) {
                val label = CNLabels.emailLabel(row.getInt(4), row.getString(5))
                contact.emailAddresses = listOf(CNLabeledText(label, text))
                CNContactProperty(contact, CNContactEmailAddressesKey, text, label, row.getString(0))
            } else {
                val label = CNLabels.phoneLabel(row.getInt(4), row.getString(5))
                contact.phoneNumbers = listOf(CNLabeledPhoneNumber(label, CNPhoneNumber(text)))
                CNContactProperty(contact, CNContactPhoneNumbersKey, CNPhoneNumber(text), label, row.getString(0))
            }
        }

    private fun contact(picked: Uri, allowed: Boolean): CNContact? {
        val (id, name) = OneNativeActivity.context.contentResolver.query(picked, arrayOf(Contacts._ID, Contacts.DISPLAY_NAME_PRIMARY), null, null, null)?.use { row ->
            if (row.moveToFirst()) row.getString(0) to row.getString(1).orEmpty() else null
        } ?: return null
        if (allowed) return CNContactStore.read(listOf(CNContactStore.ALL_KEYS), CNContact.predicateForContacts(withIdentifiers = listOf(id)), CNContactSortOrder.none).firstOrNull()
        return CNContact(id, name).apply {
            givenName = name.substringBeforeLast(' ')
            familyName = name.substringAfterLast(' ', "")
        }
    }

    companion object { fun descriptorForRequiredKeys() : String = CNContactStore.ALL_KEYS }
}

// ---- ContactsUI: the contacts app's own screen of a contact (remaining-issues 325)

interface CNContactViewControllerDelegate {
    fun contactViewControllerDidCompleteWith(viewController: CNContactViewController, contact: CNContact?) {}
}

/**
 * Swift's `CNContactViewController` as the contacts app's own screen: a new contact (`forNewContact:`, `ACTION_INSERT` filled in from the contact), a contact of the phone (`for:`, `ACTION_VIEW`, where the user can edit
 * it too), or one that is not on the phone yet (`forUnknownContact:`, `ACTION_INSERT_OR_EDIT`: a new contact, or one it is added to). The contacts app does not say what the user did: the delegate is told with no contact
 * when the user comes back. `allowsEditing` and `allowsActions` are the contacts app's.
 */
class CNContactViewController private constructor(val contact: CNContact, private val kind: Kind) : OneNativeSystemController() {
    private enum class Kind { New, Known, Unknown }

    var delegate: CNContactViewControllerDelegate? = null
    var contactStore: CNContactStore? = null
    var allowsEditing: Boolean = true
    var allowsActions: Boolean = true
    var displayedPropertyKeys: List<String>? = null
    var message: String? = null
    var alternateName: String? = null

    internal fun intent(): Intent = when {
        kind == Kind.Known && contact.identifier.isNotEmpty() -> Intent(Intent.ACTION_VIEW, Uri.withAppendedPath(Contacts.CONTENT_URI, contact.identifier))
        kind == Kind.Unknown -> Intent(Intent.ACTION_INSERT_OR_EDIT).setType(Contacts.CONTENT_ITEM_TYPE).filled()
        else -> Intent(ContactsContract.Intents.Insert.ACTION).setType(RawContacts.CONTENT_TYPE).filled()
    }

    /** What the contacts app's new contact starts with: the name, the company, three numbers and three addresses. */
    private fun Intent.filled() = apply {
        val name = listOf(contact.givenName, contact.middleName, contact.familyName).filter { it.isNotEmpty() }.joinToString(" ").ifEmpty { alternateName.orEmpty() }
        if (name.isNotEmpty()) putExtra(ContactsContract.Intents.Insert.NAME, name)
        if (contact.organizationName.isNotEmpty()) putExtra(ContactsContract.Intents.Insert.COMPANY, contact.organizationName)
        if (contact.jobTitle.isNotEmpty()) putExtra(ContactsContract.Intents.Insert.JOB_TITLE, contact.jobTitle)
        message?.let { putExtra(ContactsContract.Intents.Insert.NOTES, it) }
        val phones = listOf(ContactsContract.Intents.Insert.PHONE, ContactsContract.Intents.Insert.SECONDARY_PHONE, ContactsContract.Intents.Insert.TERTIARY_PHONE)
        contact.phoneNumbers.take(3).forEachIndexed { i, number -> putExtra(phones[i], number.value.stringValue) }
        val emails = listOf(ContactsContract.Intents.Insert.EMAIL, ContactsContract.Intents.Insert.SECONDARY_EMAIL, ContactsContract.Intents.Insert.TERTIARY_EMAIL)
        contact.emailAddresses.take(3).forEachIndexed { i, address -> putExtra(emails[i], address.value) }
    }

    override fun open() {
        val opened = OneNativeActivity.open(intent()) { finish { delegate?.contactViewControllerDidCompleteWith(this, null) } }
        if (!opened) finish { delegate?.contactViewControllerDidCompleteWith(this, null) }
    }

    companion object {
        fun forNewContact(contact: CNContact?) = CNContactViewController(contact ?: CNMutableContact(), Kind.New)
        fun forContact(contact: CNContact) = CNContactViewController(contact, Kind.Known)
        fun forUnknownContact(contact: CNContact) = CNContactViewController(contact, Kind.Unknown)
        fun descriptorForRequiredKeys(): String = CNContactStore.ALL_KEYS
    }
}
