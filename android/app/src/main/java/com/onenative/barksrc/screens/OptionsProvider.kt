package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class ServerAddressOptionsProvider {
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Return type mismatch: expected 'kotlin.collections.List<kotlin.String>', actual 'kotlin.String'. Original Kotlin as generated:
    // suspend fun results(): List<String> {
    // return ServerManager.shared.servers.map { server ->
    // return server.address + "/" + server.key
    // }
    // }
    suspend fun results(): List<String> {
        TODO("Port from Swift: results")
    }
    suspend fun defaultResult(): String? {
        return ServerManager.shared.currentServer.address + "/" + ServerManager.shared.currentServer.key
    }
}

class SoundOptionsProvider {
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Only safe (?.) or non-null asserted (!!.) calls are allowed on a nullable receiver of type 'android.net.Uri?'. Original Kotlin as generated:
    // suspend fun results(): List<String> {
    // var customSounds: MutableList<String> = mutableListOf()
    // (FileManager.default.containerURL(forSecurityApplicationGroupIdentifier = "group.bark")?.appendingPathComponent("Library/Sounds").path)?.let { soundsDirectoryUrl ->
    // customSounds = getSounds(urls = getFilesInDirectory(directory = soundsDirectoryUrl, suffix = "caf"))
    // }
    // val defaultSounds = getSounds(urls = Bundle.main.urls(forResourcesWithExtension = "caf", subdirectory = null) ?: emptyList())
    // return customSounds + defaultSounds
    // }
    suspend fun results(): List<String> {
        TODO("Port from Swift: results")
    }
    fun getSounds(urls: List<android.net.Uri>): List<String> {
        val urls = urls.sortedWith { u1, u2 -> if (u1.lastPathComponent.localizedStandardCompare(u2.lastPathComponent) == ComparisonResult.orderedAscending) -1 else if (u2.lastPathComponent.localizedStandardCompare(u1.lastPathComponent) == ComparisonResult.orderedAscending) 1 else 0 }
        return urls.map { it.deletingPathExtension().lastPathComponent }
    }
    fun getFilesInDirectory(directory: String, suffix: String): List<android.net.Uri> {
        val fileManager = FileManager.default
        try {
            val files = fileManager.contentsOfDirectory(atPath = directory)
            return files.mapNotNull { file ->
                if (file.hasSuffix(suffix) && !file.hasPrefix(kBarkSoundPrefix) && !file.hasPrefix(kBarkRemoteSoundPrefix)) {
                    return@mapNotNull URL(fileURLWithPath = directory).appendingPathComponent(file)
                }
                null
            }
        } catch (error: Exception) {
            return listOf()
        }
    }
}

class VolumeOptionsProvider {
    suspend fun results(): List<Int> {
        return (0..10).toList()
    }
}

