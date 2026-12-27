package com.onenative.ri256.screens

import com.onenative.ri256.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

sealed class Ri256Failure  : Exception() {
    object offline  : Ri256Failure()
}

