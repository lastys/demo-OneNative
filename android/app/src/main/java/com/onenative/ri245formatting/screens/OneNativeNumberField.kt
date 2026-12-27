// onenative:generated-runtime
package com.onenative.ri245formatting.screens

import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.OutlinedTextFieldDefaults
import androidx.compose.material3.TextFieldColors
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.onFocusChanged

/** SwiftUI's `TextField(_:value:format:)` (remaining-issues 230). */
@Composable
inline fun <reified T : Number?> OneNativeNumberField(value: T, noinline onValueChange: (T) -> Unit, format: OneNativeNumberStyle, modifier: Modifier = Modifier, noinline label: (@Composable () -> Unit)? = null,
    keyboardOptions: KeyboardOptions = KeyboardOptions.Default, keyboardActions: KeyboardActions = KeyboardActions.Default, colors: TextFieldColors = OutlinedTextFieldDefaults.colors()) =
    FormattedField(value?.let { format.text(it) }.orEmpty(), { text -> readNumber<T>(text, format::value, onValueChange) }, modifier, label, keyboardOptions, keyboardActions, colors)

/** SwiftUI's `TextField(_:value:formatter:)`. */
@Composable
inline fun <reified T : Number?> OneNativeNumberField(value: T, noinline onValueChange: (T) -> Unit, format: NumberFormatter, modifier: Modifier = Modifier, noinline label: (@Composable () -> Unit)? = null,
    keyboardOptions: KeyboardOptions = KeyboardOptions.Default, keyboardActions: KeyboardActions = KeyboardActions.Default, colors: TextFieldColors = OutlinedTextFieldDefaults.colors()) =
    FormattedField(value?.let { format.string(it) }.orEmpty(), { text -> readNumber<T>(text, { format.number(it)?.toDouble() }, onValueChange) }, modifier, label, keyboardOptions, keyboardActions, colors)

/** Hands on the number [text] says; an empty field is null where the value can be null. */
@PublishedApi
internal inline fun <reified T : Number?> readNumber(text: String, read: (String) -> Double?, onValueChange: (T) -> Unit) {
    if (text.isBlank() && null is T) return onValueChange(null as T)
    val number = read(text) ?: return
    onValueChange(when (T::class) {
        Int::class -> Math.round(number).toInt()
        Long::class -> Math.round(number)
        Float::class -> number.toFloat()
        Decimal::class -> decimalOf(number)
        else -> number
    } as T)
}

@PublishedApi
@Composable
internal fun FormattedField(shown: String, onDone: (String) -> Unit, modifier: Modifier, label: (@Composable () -> Unit)?, keyboardOptions: KeyboardOptions, keyboardActions: KeyboardActions, colors: TextFieldColors) {
    var typed by remember { mutableStateOf<String?>(null) }
    fun done() {
        typed?.let(onDone)
        typed = null
    }
    OutlinedTextField(
        value = typed ?: shown,
        onValueChange = { typed = it },
        modifier = modifier.onFocusChanged { if (!it.isFocused) done() },
        label = label,
        keyboardOptions = keyboardOptions,
        keyboardActions = KeyboardActions(
            onDone = { done(); keyboardActions.onDone?.invoke(this) ?: defaultKeyboardAction(androidx.compose.ui.text.input.ImeAction.Done) },
            onGo = { done(); keyboardActions.onGo?.invoke(this) },
            onNext = { done(); keyboardActions.onNext?.invoke(this) ?: defaultKeyboardAction(androidx.compose.ui.text.input.ImeAction.Next) },
            onSearch = { done(); keyboardActions.onSearch?.invoke(this) },
            onSend = { done(); keyboardActions.onSend?.invoke(this) },
        ),
        singleLine = true,
        colors = colors,
    )
}
