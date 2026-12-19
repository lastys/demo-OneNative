package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class BarkSettingKey(val rawValue: String) {
    key("me.fin.bark.key"),
    servers("me.fin.bark.servers"),
    currentServer("me.fin.bark.servers.current"),
    currentServerId("me.fin.bark.servers.currentServerId"),
    selectedViewControllerIndex("me.fin.bark.selectedViewControllerIndex"),
    pinnedGroups("me.fin.bark.pinnedGroups")
}

class BarkSettings {
    companion object {
        val shared = BarkSettings()
    }
    operator fun get(key: String): String? = KeyedStore.read(kotlin.reflect.typeOf<String>(), key) as String?
    inline fun <reified T : Any> getAs(key: String): T? = KeyedStore.read(kotlin.reflect.typeOf<T>(), key) as T?
    operator fun set(key: String, newValue: String?) = KeyedStore.write(key, newValue)
    inline operator fun <reified T : Any> set(key: String, newValue: T?) = KeyedStore.write(key, newValue)
    operator fun get(key: BarkSettingKey): String? = KeyedStore.read(kotlin.reflect.typeOf<String>(), key.rawValue) as String?
    inline fun <reified T : Any> getAs(key: BarkSettingKey): T? = KeyedStore.read(kotlin.reflect.typeOf<T>(), key.rawValue) as T?
    operator fun set(key: BarkSettingKey, newValue: String?) = KeyedStore.write(key.rawValue, newValue)
    inline operator fun <reified T : Any> set(key: BarkSettingKey, newValue: T?) = KeyedStore.write(key.rawValue, newValue)
}

val Settings = BarkSettings.shared

