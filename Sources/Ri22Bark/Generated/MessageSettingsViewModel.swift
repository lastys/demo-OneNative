import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `MessageSettingsViewModel` (app/src/main/java/com/onenative/bark/screens/MessageSettingsViewModel.kt).
final class MessageSettingsViewModel: ObservableObject {

    init() {
    }

    func transform(input: Input) -> Output {
        // declined (no iOS form): `String` has no iOS counterpart. The Swift that was here:
        // let restoreSuccess = input.restoreAction.compactMap { data -> Void? in
        // let json = (try? JSON(data: data))
        // guard let json else {
        // return nil
        // }
        // let arr = json.array
        // guard let arr else {
        // return nil
        // }
        // let realm = (try? Realm())
        // guard let realm else {
        // return nil
        // }
        // (try? realm.write() { 
        // for message in arr {
        // let messageObject = MessageFunction(message)
        // guard let messageObject else {
        // continue
        // }
        // realm.insert(update: UpdatePolicy.modified, at: messageObject)
        // }
        // })
        // return ()
        // }.asObservable()
        // let settings: [SectionModel<MessageSettingSection, MessageSettingItem>] = {
        // var settings = [SectionModel<MessageSettingSection, MessageSettingItem>]()
        // var messageSettings = [MessageSettingItem]()
        // messageSettings.append(MessageSettingItem.backup(MutableTextCellViewModel(title: "\("export".localized)/\("import".localized)", text: Observable.merge([restoreSuccess.asObservable(), input.viewDidAppear.asObservable()]).map { () -> Int in
        // if let realm = (try? Realm()) {
        // return realm.objects(Message.self).count
        // }
        // return 0
        // }.map { count in "\(count) \("items".localized)" }.asDriver(onErrorDriveWith: .empty()))))
        // messageSettings.append(MessageSettingItem.archiveSetting(ArchiveSettingCellViewModel(on: input.archiveSettingRelay)))
        // settings.append(SectionModel(model: MessageSettingSection(header: "historyMessage".localized, footer: "archiveNote".localized), items: messageSettings))
        // var infosettings = [MessageSettingItem]()
        // infosettings.append(MessageSettingItem.deviceToken(MutableTextCellViewModel(title: "Device Token", text: input.deviceToken.map { deviceToken in
        // if let deviceToken = deviceToken {
        // return "\(deviceToken.take(2))****\(deviceToken.takeLast(4))"
        // }
        // return "unknown".localized
        // })))
        // if let infoDict = Bundle.main.infoDictionary {
        // let runId = infoDict["GitHub Run Id"] as? String
        // if (runId != nil) {
        // infosettings.append(MessageSettingItem.detail("Github Run Id", "\(runId)", BKColor.grey.darken2, URL(string: "https://github.com/Finb/Bark/actions/runs/\(runId)")))
        // }
        // }
        // settings.append(SectionModel(model: MessageSettingSection(header: "info".localized, footer: "buildDesc".localized), items: infosettings))
        // var otherSettings = [MessageSettingItem]()
        // otherSettings.append(MessageSettingItem.detail("faq".localized, nil, nil, URL(string: "faqUrl".localized)))
        // otherSettings.append(MessageSettingItem.detail("documentation".localized, nil, nil, URL(string: "docUrl".localized)))
        // otherSettings.append(MessageSettingItem.detail("sourceCode".localized, nil, nil, URL(string: "https://github.com/Finb/Bark")))
        // settings.append(SectionModel(model: MessageSettingSection(header: "other".localized), items: otherSettings))
        // var donateSettings = [MessageSettingItem]()
        // donateSettings.append(MessageSettingItem.donate("oneTimeDonation".localized, "bark.oneTimeDonation.18"))
        // donateSettings.append(MessageSettingItem.donate("continuousSupport".localized, "bark.continuousSupport.18"))
        // settings.append(SectionModel(model: MessageSettingSection(header: "donate".localized, footer: nil), items: donateSettings))
        // return settings
        // }()
        // let openUrl = input.itemSelected.compactMap { item in
        // if case .detail(_, _, _, let subject0_url) = item {
        // let url = subject0_url
        // return url
        // }
        // return nil
        // }
        // let deviceTokenValue: BehaviorRelay<String?> = BehaviorRelay(value: nil)
        // _ = input.deviceToken.asObservable().subscribe(onNext: { it in
        // deviceTokenValue.accept(it)
        // })
        // let copyDeviceToken = input.itemSelected.compactMap { item in
        // if case .deviceToken(_) = item {
        // return deviceTokenValue.value
        // }
        // return nil
        // }
        // let exportSuccess = input.backupAction.asObservable().compactMap { 
        // if let realm = (try? Realm()) {
        // let messages = realm.objects(Message.self).sorted(byKeyPath: "createDate", ascending: false)
        // var arr = [[String: Any]]()
        // for message in messages {
        // arr.append(message.toDictionary())
        // }
        // return (try? JSON(arr).rawData(options: JSONSerialization.WritingOptions.prettyPrinted))
        // }
        // return nil
        // }
        // return Output(settings: Observable.just(settings).asDriver(onErrorDriveWith: .empty()), openUrl: openUrl, copyDeviceToken: copyDeviceToken, exportData: exportSuccess.asDriver(onErrorDriveWith: .empty()))
        // 
        fatalError("declined (no iOS form): String")
    }
}

extension MessageSettingsViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> MessageSettingsViewModel {
        MessageSettingsViewModel()
    }
}
