package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// BarkSplitViewController: a split view controller whose compact column is the app's tab bar. On Android the shell shows the same tabs as a bottom bar on a narrow window and as a navigation rail on a wide one (AppShell.kt), with one route state for both, so this class has nothing to run.
