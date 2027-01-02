// onenative:generated-runtime
package com.onenative.jetnews.screens

import androidx.compose.runtime.Composable
import androidx.compose.ui.platform.LocalConfiguration

/** Whether the window has iOS's regular width: 600 dp, where Material's medium width starts. */
@Composable
fun isWideWindow(): Boolean = LocalConfiguration.current.screenWidthDp >= 600
