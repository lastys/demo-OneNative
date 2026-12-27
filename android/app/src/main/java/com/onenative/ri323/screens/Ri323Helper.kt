package com.onenative.ri323.screens

import com.onenative.ri323.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class Ri323Helper {
    ;

    companion object {
        val currencyFormatter: NumberFormatter = run {
        val f = NumberFormatter()
        f.roundingMode = NumberFormatter.RoundingMode.down
        f.minimumFractionDigits = 2
        f.maximumFractionDigits = 2
        f.usesGroupingSeparator = true
        f.numberStyle = NumberFormatter.Style.decimal
        f.locale = localeNamed("en_US")
        f
    }
    }
}

