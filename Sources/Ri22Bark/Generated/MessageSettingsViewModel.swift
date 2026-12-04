import Foundation
import Combine
import RealmSwift
import RxDataSources
import RxRelay
import SwiftyJSON

/// Translated by OneNative from the Kotlin ViewModel `MessageSettingsViewModel` (app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt).
final class MessageSettingsViewModel: ObservableObject {

    init() {
    }

    func transform(input: Input) -> Output {
        let restoreSuccess = input.restoreAction.compactMap { data in
    let json = (try? JSON(data: data))
    if (json == nil) {
        return nil
    }
    let arr = json.array
    if (arr == nil) {
        return nil
    }
    let realm = (try? Realm())
    if (realm == nil) {
        return nil
    }
    (try? realm.write() { 
        for message in arr {
            let messageObject = Message(json: message)
            if (messageObject == nil) {
                continue
            }
            realm.append(messageObject, update: UpdatePolicy.modified)
        }
    })
    return ()
}.asObservable()
        let settings: List<SectionModel<MessageSettingSection, MessageSettingItem>> = {
    var settings = [SectionModel<MessageSettingSection, MessageSettingItem>]()
    var messageSettings = [MessageSettingItem]()
    messageSettings.append(MessageSettingItem.backup(viewModel: MutableTextCellViewModel(title: "\("export".localized)/\("import".localized)", text: [restoreSuccess, input.viewDidAppear].merge().map { 
        if let realm = (try? Realm()) {
            return realm.objects(Message.self).count
        }
        return 0
    }.map { count in "\(count) \("items".localized)" }.asDriver())))
    messageSettings.append(MessageSettingItem.archiveSetting(viewModel: ArchiveSettingCellViewModel(on: input.archiveSettingRelay)))
    settings.append(SectionModel(model: MessageSettingSection(header: "historyMessage".localized, footer: "archiveNote".localized), items: messageSettings))
    var infosettings = [MessageSettingItem]()
    infosettings.append(MessageSettingItem.deviceToken(viewModel: MutableTextCellViewModel(title: "Device Token", text: input.deviceToken.map { deviceToken in
        if let deviceToken = deviceToken {
            return "\(deviceToken.take(2))****\(deviceToken.takeLast(4))"
        }
        return "unknown".localized
    })))
    if let infoDict = Bundle.main.infoDictionary {
        let runId = infoDict["GitHub Run Id"] as? String
        if (runId != nil) {
            infosettings.append(MessageSettingItem.detail(title: "Github Run Id", text: "\(runId)", textColor: BKColor.grey.darken2, url: urlOrNull("https://github.com/Finb/Bark/actions/runs/\(runId)")))
        }
    }
    settings.append(SectionModel(model: MessageSettingSection(header: "info".localized, footer: "buildDesc".localized), items: infosettings))
    var otherSettings = [MessageSettingItem]()
    otherSettings.append(MessageSettingItem.detail(title: "faq".localized, text: nil, textColor: nil, url: urlOrNull("faqUrl".localized)))
    otherSettings.append(MessageSettingItem.detail(title: "documentation".localized, text: nil, textColor: nil, url: urlOrNull("docUrl".localized)))
    otherSettings.append(MessageSettingItem.detail(title: "sourceCode".localized, text: nil, textColor: nil, url: urlOrNull("https://github.com/Finb/Bark")))
    settings.append(SectionModel(model: MessageSettingSection(header: "other".localized), items: otherSettings))
    var donateSettings = [MessageSettingItem]()
    donateSettings.append(MessageSettingItem.donate(title: "oneTimeDonation".localized, productId: "bark.oneTimeDonation.18"))
    donateSettings.append(MessageSettingItem.donate(title: "continuousSupport".localized, productId: "bark.continuousSupport.18"))
    settings.append(SectionModel(model: MessageSettingSection(header: "donate".localized, footer: nil), items: donateSettings))
    return settings
}()
        let openUrl = input.itemSelected.compactMap { item in
    if case .detail(_, _, _, let subject0_url) = item {
        let url = subject0_url
        return url
    }
    return nil
}
        let deviceTokenValue: BehaviorRelay<String?> = BehaviorRelay(value: nil)
        _ = input.deviceToken.asObservable().subscribe(onNext: { it in
            deviceTokenValue.accept(it)
        })
        let copyDeviceToken = input.itemSelected.compactMap { item in
    if case .deviceToken(_) = item {
        return deviceTokenValue.value
    }
    return nil
}
        let exportSuccess = input.backupAction.asObservable().compactMap { 
    if let realm = (try? Realm()) {
        let messages = realm!.objects(Message.self).sorted(byKeyPath: "createDate", ascending: false)
        var arr = [[String: Any]]()
        for message in messages {
            arr.append(message.toDictionary())
        }
        return (try? JSON(arr).rawData(options: JSONSerialization.WritingOptions.prettyPrinted))
    }
    return nil
}
        return Output(settings: flowOf(settings), openUrl: openUrl, copyDeviceToken: copyDeviceToken, exportData: exportSuccess.asDriver())
    }
}

extension MessageSettingsViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> MessageSettingsViewModel {
        MessageSettingsViewModel()
    }
}
