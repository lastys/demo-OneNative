package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class CryptoSettingViewModel(val dependencies: Dependencies = Dependencies(settingFieldRelay = CryptoSettingRelay.shared.fields, deviceKey = flowOf(ServerManager.shared.currentServer.key), serverAddress = flowOf(ServerManager.shared.currentServer.address))) : androidx.lifecycle.ViewModel(), ViewModelType<CryptoSettingViewModel.Input, CryptoSettingViewModel.Output> {
    data class InitialTuple(val algorithmList: List<Algorithm>, val modeList: List<String>, val paddingList: List<String>, val initialFields: CryptoSettingFields?)
    data class Input(val algorithmChanged: Driver<String>, val modeChanged: Driver<String>, val copyScript: Driver<CryptoSettingFields>, val done: Driver<CryptoSettingFields>)
    data class Output(val initial: Driver<InitialTuple>, val modeListChanged: Driver<List<String>>, val paddingListChanged: Driver<List<String>>, val keyLengthChanged: Driver<Int>, val showSnackbar: Driver<String>, val done: Driver<Unit>, val copy: Driver<String>)
    data class Dependencies(val settingFieldRelay: BehaviorRelay<CryptoSettingFields?>, val deviceKey: Driver<String>, val serverAddress: Driver<String>)
    override fun transform(input: Input): Output {
        val showSnackbar = PublishRelay<String>()
        val modeList = input.algorithmChanged.mapNotNull { Algorithm.values().firstOrNull { rawCase -> rawCase.rawValue == it } }.map { it.modes }
        val paddingList = input.modeChanged.map { mode ->
            if (mode == "GCM") {
                return@map listOf("noPadding")
            } else {
                return@map listOf("pkcs7")
            }
        }
        val keyLength = listOf(flowOf(dependencies.settingFieldRelay.value).mapNotNull { it }.mapNotNull { Algorithm.values().firstOrNull { rawCase -> rawCase.rawValue == it.algorithm }?.keyLength }, input.algorithmChanged.mapNotNull { Algorithm.values().firstOrNull { rawCase -> rawCase.rawValue == it }?.keyLength }).merge()
        val done = input.done.filter { fields ->
            try {
                AESCryptoModel.validate(cryptoFields = fields)
                return@filter true
            } catch (error: Exception) {
                showSnackbar.accept(error.rawString())
                return@filter false
            }
        }
        done.onEach { fields -> this.dependencies.settingFieldRelay.accept(this.preservingIv(fields)) }.launchIn(viewModelScope)
        val copyScript = input.copyScript.filter { fields ->
            try {
                AESCryptoModel.validate(cryptoFields = fields)
                this.dependencies.settingFieldRelay.accept(this.preservingIv(fields))
                return@filter true
            } catch (error: Exception) {
                showSnackbar.accept(error.rawString())
                return@filter false
            }
        }
        val copy = combine(copyScript, dependencies.deviceKey, dependencies.serverAddress) { a, b, c -> Triple(a, b, c) }.mapNotNull { (fields, deviceKey, serverAddress) ->
            val key = fields.key ?: ""
            val iv = randomIv(mode = fields.mode)
            var previewFields = fields
            previewFields.iv = iv
            if (fields.mode == "GCM") {
                return@mapNotNull "// Documentation: ${"encryptionUrl".localized}\n\nconst crypto = require('crypto');\n\n\n// bark key\nconst deviceKey = '${deviceKey}';\n// push payload\nconst json = JSON.stringify({ body: \"test\", sound: \"birdsong\" });\n\n// ${"keyComment".localized(Int(fields.algorithm.takeLast(3))!! / 8)}\nconst key = '${key}';\n// ${"ivComment".localized}\nconst iv = '${iv}';\n\n// AES-${fields.algorithm.takeLast(3)}-GCM\nconst cipher = crypto.createCipheriv('aes-${fields.algorithm.takeLast(3)}-gcm', Buffer.from(key, 'utf8'), Buffer.from(iv, 'utf8'));\nconst encrypted = Buffer.concat([\n  cipher.update(json, 'utf8'),\n  cipher.final()\n]);\nconst tag = cipher.getAuthTag()\n\nconst combined = Buffer.concat([encrypted, tag])\nlet ciphertext = combined.toString('base64')\n\n// ${"consoleComment".localized} \"${(runCatching { AESCryptoModel(cryptoFields = previewFields).encrypt(text = "{\"body\":\"test\",\"sound\":\"birdsong\"}") }.getOrNull()) ?: ""}\"\nconsole.log(ciphertext);\n\n// ${"ciphertextComment".localized}\nconst pushUrl = `${serverAddress}/\${deviceKey}?ciphertext=\${encodeURIComponent(ciphertext)}&iv=\${encodeURIComponent(iv)}`;\n\n(async () => {\n  try {\n    const response = await fetch(pushUrl);\n    console.log(await response.text());\n  } catch (err) {\n    console.error(err);\n  }\n})();"
            } else {
                return@mapNotNull "#!/usr/bin/env bash\n\n# Documentation: ${"encryptionUrl".localized}\n\nset -e\n\n# bark key\ndeviceKey='${deviceKey}'\n# push payload\njson='{\"body\": \"test\", \"sound\": \"birdsong\"}'\n\n# ${"keyComment".localized(Int(fields.algorithm.takeLast(3))!! / 8)} )\nkey='${key}'\n# ${"ivComment".localized}\niv='${iv}'\n\n# ${"opensslEncodingComment".localized}\nkey=\$(printf \$key | xxd -ps -c 200)\niv=\$(printf \$iv | xxd -ps -c 200)\n\n# ${"base64Notice".localized}\nciphertext=\$(echo -n \$json | openssl enc -aes-${fields.algorithm.takeLast(3)}-${fields.mode.lowercased()} -K \$key ${if (iv.count > 0) "-iv \$iv " else ""}| base64)\n\n# ${"consoleComment".localized} \"${(runCatching { AESCryptoModel(cryptoFields = previewFields).encrypt(text = "{\"body\": \"test\", \"sound\": \"birdsong\"}") }.getOrNull()) ?: ""}\"\necho \$ciphertext\n\n# ${"ciphertextComment".localized}\ncurl --data-urlencode \"ciphertext=\$ciphertext\"${if (iv.count == 0) "" else " --data-urlencode \"iv=${iv}\""} ${serverAddress}/\$deviceKey"
            }
        }
        return Output(initial = flowOf(InitialTuple(algorithmList = listOf(Algorithm.aes128, Algorithm.aes192, Algorithm.aes256), modeList = listOf("CBC", "ECB", "GCM"), paddingList = listOf("pkcs7"), initialFields = dependencies.settingFieldRelay.value)), modeListChanged = modeList, paddingListChanged = paddingList, keyLengthChanged = keyLength, showSnackbar = showSnackbar.asDriver(), done = done.map { Unit }, copy = copy)
    }
    fun preservingIv(fields: CryptoSettingFields): CryptoSettingFields {
        var fields = fields
        val iv = dependencies.settingFieldRelay.value?.iv
        if (iv == null) {
            return fields
        }
        val expect = mapOf("CBC" to 16, "GCM" to 12)[fields.mode] ?: 0
        fields.iv = if (iv.count == expect) iv else null
        return fields
    }
}

private fun randomIv(mode: String): String {
    val length = mapOf("CBC" to 16, "GCM" to 12)[mode] ?: 0
    if (!(length > 0)) {
        return ""
    }
    val chars = "0123456789abcdef".toList()
    return swiftString((0 until length).map { chars.randomOrNull()!! })
}

