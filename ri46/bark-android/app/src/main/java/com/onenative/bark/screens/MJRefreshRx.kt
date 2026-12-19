package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class MJRefreshAction {
    none,
    begainRefresh,
    endRefresh,
    begainLoadmore,
    endLoadmore,
    showNomoreData,
    resetNomoreData
}

