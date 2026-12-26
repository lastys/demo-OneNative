// onenative:generated-runtime
package com.onenative.original.screens

import androidx.compose.ui.res.stringResource
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

/** SwiftUI's `ActionSheet`: a title, a message and the choices. */
class ActionSheet(val title: String, val message: String? = null, val buttons: List<Alert.Button> = listOf(Alert.Button.cancel())) {
    companion object
}

class Alert private constructor() {
    /** One choice; [action] runs after the sheet closes. */
    class Button private constructor(val label: String?, val isDestructive: Boolean, val isCancel: Boolean, val action: () -> Unit) {
        companion object {
            fun default(label: String, action: () -> Unit = {}) = Button(label, false, false, action)
            fun destructive(label: String, action: () -> Unit = {}) = Button(label, true, false, action)
            fun cancel(label: String, action: () -> Unit = {}) = Button(label, false, true, action)
            fun cancel(action: () -> Unit = {}) = Button(null, false, true, action)
        }
    }
}

/** Shows [sheet] from the bottom. A tap outside it is its cancel button, as on iOS, and that button is the last row. */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun OneNativeActionSheet(sheet: ActionSheet, onDismiss: () -> Unit) {
    val cancel = sheet.buttons.firstOrNull { it.isCancel }
    ModalBottomSheet(onDismissRequest = { onDismiss(); cancel?.action?.invoke() }) {
        Text(sheet.title, style = MaterialTheme.typography.titleSmall, modifier = Modifier.padding(16.dp))
        sheet.message?.let { Text(it, style = MaterialTheme.typography.bodySmall, modifier = Modifier.padding(horizontal = 16.dp)) }
        for (button in sheet.buttons.filter { !it.isCancel } + listOfNotNull(cancel)) {
            TextButton(
                onClick = { onDismiss(); button.action() },
                modifier = Modifier.fillMaxWidth(),
                colors = if (button.isDestructive) ButtonDefaults.textButtonColors(contentColor = MaterialTheme.colorScheme.error) else ButtonDefaults.textButtonColors()
            ) { Text(button.label ?: androidx.compose.ui.res.stringResource(android.R.string.cancel)) }
        }
    }
}
