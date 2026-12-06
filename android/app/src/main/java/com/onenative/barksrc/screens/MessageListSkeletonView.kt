package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// MessageListSkeletonView, MessageListSkeletonCardView: the screen that shows it writes its UI as its own row composable (in the screen's file); this class had nothing to run.
