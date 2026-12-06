package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// SettingSectionHeader, SettingSectionFooter: a view class of the UIKit project that nothing in the generated app uses. A screen that has a view of it shows the Compose control for its base type, with the look the source states in literals; what the class does in UIKit (a drawn border, a gradient layer, a hit-test margin) is not carried.
