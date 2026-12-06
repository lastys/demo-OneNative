package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class ServerListTableViewCellViewModel(val server: Server,                          state: Boolean? = null) : ViewModel() {
    lateinit var name: BehaviorRelay<String>
    lateinit var key: BehaviorRelay<String>
    lateinit var state: BehaviorRelay<Boolean?>
    init {
        this.name = BehaviorRelay<String>(value = run {
            var serverName = urlOrNull(server.address)?.host ?: "Invalid Server"
            run {
                val name = server.name
                if (name != null && !name.isEmpty()) {
                    serverName = name + "\n" + serverName
                }
            }
            serverName
        })
        this.key = BehaviorRelay<String>(value = if (!server.key.isEmpty()) server.key else "none")
        this.state = BehaviorRelay<Boolean?>(value = state)
    }
}

