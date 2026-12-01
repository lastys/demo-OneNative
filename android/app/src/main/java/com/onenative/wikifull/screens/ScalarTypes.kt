package com.onenative.wikifull.screens

import com.onenative.wikifull.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

typealias AnyHashable = Any
typealias Bool = Boolean
typealias UInt64 = Long
