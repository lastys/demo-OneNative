package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class GroupPinSettingManager {
    val storageKey = BarkSettingKey.pinnedGroups
    lateinit var pinnedGroupNames: Set<String>
    init {
        val savedNames: List<String> = Settings.getAs<List<String>>(storageKey) ?: listOf()
        this.pinnedGroupNames = Set(savedNames)
    }
    fun isPinned(group: String?): Boolean {
        return pinnedGroupNames.contains(Self.key(group))
    }
    fun toggle(group: String?): Boolean {
        val key = Self.key(`for` = group)
        val wasPinned = pinnedGroupNames.remove(key) != null
        if (!wasPinned) {
            pinnedGroupNames.insert(key)
        }
        Settings[storageKey] = pinnedGroupNames.toList()
        return !wasPinned
    }
    companion object {
        val shared = GroupPinSettingManager()
        fun key(`for`: String?): String {
            val group = `for`
            val group = group ?: return ""
            if (!(!group.isEmpty())) { return "" }
                    return group
        }
    }
}

