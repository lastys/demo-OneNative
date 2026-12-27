package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class AppDelegate {
    var window: UIWindow? = null
    var dataController: DataController? = null
    lateinit var tabBarController: UITabBarController
    init {
        AppDelegate.appDelegate = this
    }
    fun didFinishLaunching() {
        window = UIWindow()
        NotificationCenter.default.addObserver(this, selector = this::beginInterruption, name = AVAudioSession.interruptionNotification, `object` = null)
        try {
            AVAudioSession.sharedInstance().setCategory(AVAudioSession.Category.playback, mode = AVAudioSession.Mode.spokenAudio, options = listOf(AVAudioSession.CategoryOptions.interruptSpokenAudioAndMixWithOthers, AVAudioSession.CategoryOptions.allowAirPlay, AVAudioSession.CategoryOptions.allowBluetooth, AVAudioSession.CategoryOptions.allowBluetoothA2DP))
            if (isDebugBuild) {
                print("AudioSession active!")
            }
        } catch (error: Exception) {
            if (isDebugBuild) {
                print("No AudioSession!! Don't know what do to here. ")
            }
        }
        dataController = DataController() {
            this.tabBarController = TabBarController()
            this.window = UIWindow()
            this.window?.rootViewController = this.tabBarController
            this.window?.makeKeyAndVisible()
        }
        if (isDebugBuild) {
            print("[Running Recast in debug configuration]")
        } else {
            print("[Running Recast in release configuration]")
        }
    }
    fun didFinishLaunchingSdk() {
        Crashlytics.start(withAPIKey = Keys.fabricAPIKey.value)
    }
    fun beginInterruption() {

    }
    companion object {
        val launched: AppDelegate = AppDelegate()
        lateinit var appDelegate: AppDelegate
    }
}

