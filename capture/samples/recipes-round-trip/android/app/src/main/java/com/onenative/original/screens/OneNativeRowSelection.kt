// onenative:generated-runtime
package com.onenative.original.screens

import androidx.compose.runtime.Composable
import androidx.compose.runtime.MutableState
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember

/** The row of a list whose link was tapped, for the screen it opens; null until then. [rows] only gives the type: it is never called. */
@Suppress("UNUSED_PARAMETER")
@Composable
fun <T> rememberRowSelection(rows: () -> Iterable<T>?): MutableState<T?> = remember { mutableStateOf<T?>(null) }

/** Stands for a key in [rememberRowSelection]'s `rows`, which only gives the type. */
fun <K> anyRowKey(): K = error("never called")
