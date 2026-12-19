package com.onenative.ri32recipes.screens

import androidx.compose.runtime.compositionLocalOf

/** The title of the screen this one was pushed from, shown on the back button; "Back" when the caller did not provide one. */
val LocalOneNativeBackLabel = compositionLocalOf { "Back" }
