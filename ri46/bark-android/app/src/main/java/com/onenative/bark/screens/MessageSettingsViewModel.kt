package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class MessageSettingsViewModel                          : androidx.lifecycle.ViewModel(), ViewModelType<MessageSettingsViewModel.Input, MessageSettingsViewModel.Output> {
    data class Input(val itemSelected: Driver<MessageSettingItem>, val deviceToken: Driver<String?>, val backupAction: Driver<Unit>, val restoreAction: Driver<ByteArray>, val viewDidAppear: Observable<Unit>, val archiveSettingRelay: BehaviorRelay<Boolean>)
    data class Output(val settings: Driver<List<SectionModel<MessageSettingSection, MessageSettingItem>>>, val openUrl: Driver<android.net.Uri>, val copyDeviceToken: Driver<String>, val exportData: Driver<ByteArray>)
    override fun transform(input: Input): Output {
        val restoreSuccess = input.restoreAction.mapNotNull { data ->
            val json = runCatching { JSON(data = data) }.getOrNull()
            if (json == null) {
                return@mapNotNull null
            }
            val arr = json.array
            if (arr == null) {
                return@mapNotNull null
            }
            val realm = runCatching { Realm() }.getOrNull()
            if (realm == null) {
                return@mapNotNull null
            }
            runCatching { realm.write() {
                for (message in arr) {
                    val messageObject = Message(json = message)
                    if (messageObject == null) {
                        continue
                    }
                    realm.add(messageObject, update = UpdatePolicy.modified)
                }
            } }.getOrNull()
            Unit
        }.asObservable()
        val settings: List<SectionModel<MessageSettingSection, MessageSettingItem>> = run {
            var settings = mutableListOf<SectionModel<MessageSettingSection, MessageSettingItem>>()
            var messageSettings = mutableListOf<MessageSettingItem>()
            messageSettings.add(MessageSettingItem.backup(viewModel = MutableTextCellViewModel(title = "${"export".localized}/${"import".localized}", text = listOf(restoreSuccess, input.viewDidAppear).merge().map {
                run {
                    val realm = runCatching { Realm() }.getOrNull()
                    if (realm != null) {
                        return@map realm.objects(Message::class).count
                    }
                }
                0
            }.map { count -> "${count} ${"items".localized}" }.asDriver())))
            messageSettings.add(MessageSettingItem.archiveSetting(viewModel = ArchiveSettingCellViewModel(on = input.archiveSettingRelay)))
            settings.add(SectionModel(model = MessageSettingSection(header = "historyMessage".localized, footer = "archiveNote".localized), items = messageSettings))
            var infosettings = mutableListOf<MessageSettingItem>()
            infosettings.add(MessageSettingItem.deviceToken(viewModel = MutableTextCellViewModel(title = "Device Token", text = input.deviceToken.map { deviceToken ->
                run {
                    val deviceToken = deviceToken
                    if (deviceToken != null) {
                        return@map "${deviceToken.take(2)}****${deviceToken.takeLast(4)}"
                    }
                }
                "unknown".localized
            })))
            run {
                val infoDict = Bundle.main.infoDictionary
                if (infoDict != null) {
                    val runId = infoDict["GitHub Run Id"] as? String
                    if (runId != null) {
                        infosettings.add(MessageSettingItem.detail(title = "Github Run Id", text = "${runId}", textColor = BKColor.grey.darken2, url = urlOrNull("https://github.com/Finb/Bark/actions/runs/${runId}")))
                    }
                }
            }
            settings.add(SectionModel(model = MessageSettingSection(header = "info".localized, footer = "buildDesc".localized), items = infosettings))
            var otherSettings = mutableListOf<MessageSettingItem>()
            otherSettings.add(MessageSettingItem.detail(title = "faq".localized, text = null, textColor = null, url = urlOrNull("faqUrl".localized)))
            otherSettings.add(MessageSettingItem.detail(title = "documentation".localized, text = null, textColor = null, url = urlOrNull("docUrl".localized)))
            otherSettings.add(MessageSettingItem.detail(title = "sourceCode".localized, text = null, textColor = null, url = urlOrNull("https://github.com/Finb/Bark")))
            settings.add(SectionModel(model = MessageSettingSection(header = "other".localized), items = otherSettings))
            var donateSettings = mutableListOf<MessageSettingItem>()
            donateSettings.add(MessageSettingItem.donate(title = "oneTimeDonation".localized, productId = "bark.oneTimeDonation.18"))
            donateSettings.add(MessageSettingItem.donate(title = "continuousSupport".localized, productId = "bark.continuousSupport.18"))
            settings.add(SectionModel(model = MessageSettingSection(header = "donate".localized, footer = null), items = donateSettings))
            settings
        }
        val openUrl = input.itemSelected.mapNotNull { item ->
            run {
                val subject0 = item
                if (subject0 is MessageSettingItem.detail) {
                    val url = subject0.url
                    return@mapNotNull url
                }
            }
            null
        }
        val deviceTokenValue: BehaviorRelay<String?> = BehaviorRelay(value = null)
        input.deviceToken.onEach { deviceTokenValue.accept(it) }.launchIn(viewModelScope)
        val copyDeviceToken = input.itemSelected.mapNotNull { item ->
            run {
                val subject1 = item
                if (subject1 is MessageSettingItem.deviceToken) {
                    return@mapNotNull deviceTokenValue.value
                }
            }
            null
        }
        val exportSuccess = input.backupAction.asObservable().mapNotNull {
            run {
                val realm = runCatching { Realm() }.getOrNull()
                if (realm != null) {
                    val messages = realm.objects(Message::class).sorted(byKeyPath = "createDate", ascending = false)
                    var arr = mutableListOf<Map<String, Any>>()
                    for (message in messages) {
                        arr.add(message.toDictionary())
                    }
                    return@mapNotNull runCatching { JSON(arr).rawData(options = JSONSerialization.WritingOptions.prettyPrinted) }.getOrNull()
                }
            }
            null
        }
        return Output(settings = flowOf(settings), openUrl = openUrl, copyDeviceToken = copyDeviceToken, exportData = exportSuccess.asDriver())
    }
}

sealed class MessageSettingItem {
    data class label(val text: String) : MessageSettingItem()
    data class archiveSetting(val viewModel: ArchiveSettingCellViewModel) : MessageSettingItem()
    data class detail(val title: String?, val text: String?, val textColor: UIColor?, val url: android.net.Uri?) : MessageSettingItem()
    data class backup(val viewModel: MutableTextCellViewModel) : MessageSettingItem()
    data class deviceToken(val viewModel: MutableTextCellViewModel) : MessageSettingItem()
    data class spacer(val height: Float, val color: UIColor?) : MessageSettingItem()
    data class donate(val title: String, val productId: String) : MessageSettingItem()
}

data class MessageSettingSection(var header: String? = null, var footer: String? = null)

