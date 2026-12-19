package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

sealed class SoundItem {
    data class sound(val model: SoundCellViewModel) : SoundItem()
    object addSound                          : SoundItem()
}

class SoundsViewModel(val dependencies: Dependencies = Dependencies(soundFileStorage = SoundFileStorage())) : androidx.lifecycle.ViewModel(), ViewModelType<SoundsViewModel.Input, SoundsViewModel.Output> {
    data class Input(val soundSelected: Driver<SoundItem>, val importSound: Driver<android.net.Uri>, val soundDeleted: Driver<SoundItem>)
    data class Output(val audios: Observable<List<SectionModel<String, SoundItem>>>, val copyNameAction: Driver<String>, val playAction: Driver<CFURL>, val pickerFile: Driver<Unit>)
    data class Dependencies(val soundFileStorage: SoundFileStorageProtocol)
    fun getSounds(urls: List<android.net.Uri>): List<SoundItem> {
        val urls = urls.sortedWith { u1, u2 -> if (u1.lastPathComponent.localizedStandardCompare(u2.lastPathComponent) == ComparisonResult.orderedAscending) -1 else if (u2.lastPathComponent.localizedStandardCompare(u1.lastPathComponent) == ComparisonResult.orderedAscending) 1 else 0 }
        return urls.map { AVURLAsset(url = it) }.map { SoundCellViewModel(model = it) }.map { SoundItem.sound(model = it) }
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

    @OptIn(kotlinx.coroutines.ExperimentalCoroutinesApi::class) override fun transform(input: Input): Output {
        input.importSound.onEach { url -> this.dependencies.soundFileStorage.saveSound(url = url) }.launchIn(viewModelScope)
        input.soundDeleted.onEach { item ->
            val subject0 = item
            if (subject0 !is SoundItem.sound) {
                return@onEach
            }
            val model = subject0.model
            this.dependencies.soundFileStorage.deleteSound(name = model.model.url.lastPathComponent)
        }.launchIn(viewModelScope)
        val soundsListUpdated = merge(flowOf(Unit), input.importSound.map { Unit }.asObservable(), input.soundDeleted.map { Unit }.asObservable())
        val sounds: Observable<Pair<List<SoundItem>, List<SoundItem>>> = soundsListUpdated.map {
            val defaultSounds = this.getSounds(urls = Bundle.main.urls(forResourcesWithExtension = "caf", subdirectory = null) ?: listOf())
            val customSounds: List<SoundItem> = run {
                val soundsDirectoryUrl = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier = "group.bark")?.appendingPathComponent("Library/Sounds")?.path
                if (soundsDirectoryUrl == null) {
                    return@run listOf(SoundItem.addSound)
                }
                this.getSounds(urls = this.getFilesInDirectory(directory = soundsDirectoryUrl, suffix = "caf")) + listOf(SoundItem.addSound)
            }
            Pair(customSounds, defaultSounds)
        }
        val dataSource = sounds.map { sounds -> listOf(SectionModel(model = "customSounds", items = sounds.first), SectionModel(model = "defaultSounds", items = sounds.second)) }
        val copyAction = sounds.flatMapLatest { sounds ->
            val observables = (sounds.first + sounds.second).mapNotNull { item ->
                run {
                    val subject1 = item
                    if (subject1 is SoundItem.sound) {
                        val model = subject1.model
                        return@mapNotNull model
                    }
                }
                null
            }.map { model -> model.copyNameAction.asObservable() }
            observables.merge()
        }.asDriver()
        return Output(audios = dataSource, copyNameAction = copyAction, playAction = input.soundSelected.mapNotNull { item ->
            run {
                val subject2 = item
                if (subject2 is SoundItem.sound) {
                    val model = subject2.model
                    return@mapNotNull model
                }
            }
            null
        }.map { it.model.url as CFURL }, pickerFile = input.soundSelected.mapNotNull { item ->
            run {
                val subject3 = item
                if (subject3 is SoundItem.addSound) {
                    return@mapNotNull Unit
                }
            }
            null
        })
    }
}

interface SoundFileStorageProtocol {
    fun saveSound(url: android.net.Uri)
    fun deleteSound(name: String)
}

class SoundFileStorage                          : SoundFileStorageProtocol {
    val fileManager: FileManager = FileManager()
    override fun saveSound(url: android.net.Uri) {
        val soundsDirectoryUrl = getSoundsDirectory()
        if (soundsDirectoryUrl == null) {
            return
        }
        val soundUrl = soundsDirectoryUrl.appendingPathComponent(url.lastPathComponent)
        runCatching { fileManager.removeItem(at = soundUrl) }.getOrNull()
        runCatching { fileManager.copyItem(at = url, to = soundUrl) }.getOrNull()
    }
    override fun deleteSound(name: String) {
        val soundsDirectoryUrl = getSoundsDirectory()
        if (soundsDirectoryUrl == null) {
            return
        }
        val soundUrl = soundsDirectoryUrl.appendingPathComponent(name)
        val callSoundUrl = soundsDirectoryUrl.appendingPathComponent("${kBarkSoundPrefix}.${name}")
        runCatching { fileManager.removeItem(at = soundUrl) }.getOrNull()
        runCatching { fileManager.removeItem(at = callSoundUrl) }.getOrNull()
    }
    fun getSoundsDirectory(): android.net.Uri? {
        val soundsDirectoryUrl = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier = "group.bark")?.appendingPathComponent("Library/Sounds")
        if (soundsDirectoryUrl == null) {
            return null
        }
        if (!fileManager.fileExists(atPath = soundsDirectoryUrl.path)) {
            runCatching { fileManager.createDirectory(atPath = soundsDirectoryUrl.path, withIntermediateDirectories = true, attributes = null) }.getOrNull()
        }
        return URL(fileURLWithPath = soundsDirectoryUrl.path)
    }
}

