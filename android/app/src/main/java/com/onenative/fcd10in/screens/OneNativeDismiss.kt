package com.onenative.fcd10in.screens

import androidx.compose.runtime.compositionLocalOf

/** Closes the sheet or full-screen cover the current screen is presented in; null for a pushed screen (which pops its back stack instead). */
val LocalOneNativeDismiss = compositionLocalOf<(() -> Unit)?> { null }
