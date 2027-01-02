import Foundation
import Combine
import RxCocoa
import RxRelay
import RxSwift

/// Translated by OneNative from the Kotlin ViewModel `CryptoSettingViewModel` (app/src/main/java/com/onenative/bark/screens/CryptoSettingViewModel.kt).
final class CryptoSettingViewModel: ObservableObject {
    let dependencies: Dependencies

    init(dependencies: Dependencies = CryptoSettingViewModel.Dependencies(settingFieldRelay: CryptoSettingRelay.shared.fields!, deviceKey: Driver.just(ServerManager.shared.currentServer!.key), serverAddress: Driver.just(ServerManager.shared.currentServer!.address))) {
        self.dependencies = dependencies
    }

    func transform(input: Input) -> Output {
        let showSnackbar = PublishRelay<String>()
        let modeList = input.algorithmChanged.compactMap { it in Algorithm.allCases.first(where: { rawCase in rawCase.rawValue == it }) }.map { $0.modes }
        let paddingList = input.modeChanged.map { mode in
    if (mode == "GCM") {
        return ["noPadding"]
    } else {
        return ["pkcs7"]
    }
}
        let keyLength = Observable.merge([Observable.just(dependencies.settingFieldRelay.value).compactMap { $0 }.compactMap { it in Algorithm.allCases.first(where: { rawCase in rawCase.rawValue == it.algorithm })?.keyLength }.asObservable(), input.algorithmChanged.compactMap { it in Algorithm.allCases.first(where: { rawCase in rawCase.rawValue == it })?.keyLength }.asObservable()])
        let done = input.done.filter { fields in
    do {
        try AESCryptoModel.validate(cryptoFields: fields)
        return true
    } catch {
        showSnackbar.accept(error.rawString())
        return false
    }
}
        _ = done.asObservable().subscribe(onNext: { fields in
            self.dependencies.settingFieldRelay.accept(self.preservingIv(fields))
        })
        let copyScript = input.copyScript.filter { fields in
    do {
        try AESCryptoModel.validate(cryptoFields: fields)
        try self.dependencies.settingFieldRelay.accept(self.preservingIv(fields))
        return true
    } catch {
        showSnackbar.accept(error.rawString())
        return false
    }
}
        let copy = Observable.combineLatest(copyScript.asObservable(), dependencies.deviceKey.asObservable(), dependencies.serverAddress.asObservable()) { a, b, c in (a, b, c) }.compactMap { (fields, deviceKey, serverAddress) -> String in
    let key = fields.key ?? ""
    let iv = randomIv(fields.mode)
    var previewFields = fields
    previewFields.iv = iv
    if (fields.mode == "GCM") {
        return "// Documentation: \("encryptionUrl".localized)\n\nconst crypto = require('crypto');\n\n\n// bark key\nconst deviceKey = '\(deviceKey)';\n// push payload\nconst json = JSON.stringify({ body: \"test\", sound: \"birdsong\" });\n\n// \("keyComment".localized(Int(fields.algorithm.takeLast(3))! / 8))\nconst key = '\(key)';\n// \("ivComment".localized)\nconst iv = '\(iv)';\n\n// AES-\(fields.algorithm.takeLast(3))-GCM\nconst cipher = crypto.createCipheriv('aes-\(fields.algorithm.takeLast(3))-gcm', Buffer.from(key, 'utf8'), Buffer.from(iv, 'utf8'));\nconst encrypted = Buffer.concat([\n  cipher.update(json, 'utf8'),\n  cipher.final()\n]);\nconst tag = cipher.getAuthTag()\n\nconst combined = Buffer.concat([encrypted, tag])\nlet ciphertext = combined.toString('base64')\n\n// \("consoleComment".localized) \"\(((try? AESCryptoModel.invoke(cryptoFields: previewFields).encrypt(text: "{\"body\":\"test\",\"sound\":\"birdsong\"}"))) ?? "")\"\nconsole.log(ciphertext);\n\n// \("ciphertextComment".localized)\nconst pushUrl = `\(serverAddress)/${deviceKey}?ciphertext=${encodeURIComponent(ciphertext)}&iv=${encodeURIComponent(iv)}`;\n\n(async () => {\n  do {\n    const response = await fetch(pushUrl);\n    console.log(await response.text());\n  } catch (err) {\n    console.error(err);\n  }\n})();"
    } else {
        return "#!/usr/bin/env bash\n\n# Documentation: \("encryptionUrl".localized)\n\nset -e\n\n# bark key\ndeviceKey='\(deviceKey)'\n# push payload\njson='{\"body\": \"test\", \"sound\": \"birdsong\"}'\n\n# \("keyComment".localized(Int(fields.algorithm.takeLast(3))! / 8)) )\nkey='\(key)'\n# \("ivComment".localized)\niv='\(iv)'\n\n# \("opensslEncodingComment".localized)\nkey=$(printf ${key} | xxd -ps -c 200)\niv=$(printf ${iv} | xxd -ps -c 200)\n\n# \("base64Notice".localized)\nciphertext=$(echo -n ${json} | openssl enc -aes-\(fields.algorithm.takeLast(3))-\(fields.mode.lowercased()) -K ${key} \((iv.count > 0 ? "-iv $iv " : ""))| base64)\n\n# \("consoleComment".localized) \"\(((try? AESCryptoModel.invoke(cryptoFields: previewFields).encrypt(text: "{\"body\": \"test\", \"sound\": \"birdsong\"}"))) ?? "")\"\necho ${ciphertext}\n\n# \("ciphertextComment".localized)\ncurl --data-urlencode \"ciphertext=${ciphertext}\"\((iv.count == 0) ? "" : " --data-urlencode \"iv=\(iv)\"") \(serverAddress)/${deviceKey}"
    }
}
return Output(initial: Observable.just(InitialTuple(algorithmList: [Algorithm.aes128, Algorithm.aes192, Algorithm.aes256], modeList: ["CBC", "ECB", "GCM"], paddingList: ["pkcs7"], initialFields: dependencies.settingFieldRelay.value)).asDriver(onErrorDriveWith: .empty()), modeListChanged: modeList, paddingListChanged: paddingList, keyLengthChanged: keyLength.asDriver(onErrorDriveWith: .empty()), showSnackbar: showSnackbar.asDriver(onErrorDriveWith: .empty()), done: done.map { _ in () }, copy: copy.asDriver(onErrorDriveWith: .empty()))
    }

    func preservingIv(_ fields: CryptoSettingFields) -> CryptoSettingFields {
        var fields = fields
        let iv = dependencies.settingFieldRelay.value?.iv
        guard let iv = iv else {
            return fields
        }
        let expect = ["CBC": 16, "GCM": 12][fields.mode] ?? 0
        fields = { var copy = $0; copy.iv = $1; return copy }(fields, iv.count == expect ? iv : nil)
        return fields
    }
}

extension CryptoSettingViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(dependencies: Dependencies = CryptoSettingViewModel.Dependencies(settingFieldRelay: CryptoSettingRelay.shared.fields!, deviceKey: Driver.just(ServerManager.shared.currentServer!.key), serverAddress: Driver.just(ServerManager.shared.currentServer!.address))) -> CryptoSettingViewModel {
        CryptoSettingViewModel(dependencies: dependencies)
    }
}
