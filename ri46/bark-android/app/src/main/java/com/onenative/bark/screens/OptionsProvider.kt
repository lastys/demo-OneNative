package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class ServerAddressOptionsProvider {
    suspend fun results(): List<String> {
        return ServerManager.shared.servers.map { server ->
            server.address + "/" + server.key
        }
    }
    suspend fun defaultResult(): String? {
        return ServerManager.shared.currentServer.address + "/" + ServerManager.shared.currentServer.key
    }
}

class SoundOptionsProvider {
    suspend fun results(): List<String> {
        var customSounds: List<String> = emptyList()
        (FileManager.default.containerURL(forSecurityApplicationGroupIdentifier = "group.bark")?.appendingPathComponent("Library/Sounds")?.path)?.let { soundsDirectoryUrl ->
            customSounds = getSounds(urls = getFilesInDirectory(directory = soundsDirectoryUrl, suffix = "caf"))
        }
        val defaultSounds = getSounds(urls = Bundle.main.urls(forResourcesWithExtension = "caf", subdirectory = null) ?: emptyList())
        return customSounds + defaultSounds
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
                if (file.endsWith(suffix) && !file.startsWith(kBarkSoundPrefix) && !file.startsWith(kBarkRemoteSoundPrefix)) {
                    // 不要包含 kBarkSoundPrefix 开头的，这些是为了 call=1 合成的 30s 长铃声,不算用户上传的
                    return@mapNotNull URL(fileURLWithPath = directory).appendingPathComponent(file)
                }
                null
            }
        } catch (error: Exception) {
            return emptyList()
        }
    }
}

class VolumeOptionsProvider {
    suspend fun results(): List<Int> {
        return (0..10).toList()
    }
}

