// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyListScope
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp

/** The rows of SwiftUI's `List(data)`: one rounded card, of which each row is a slice, so a long list only composes the rows it shows. */
fun <T> LazyListScope.oneNativeCardRows(rows: List<T>, dividers: Boolean = true, content: @Composable (T) -> Unit) {
    itemsIndexed(rows) { index, row ->
        val top = if (index == 0) 18.dp else 0.dp
        val bottom = if (index == rows.lastIndex) 18.dp else 0.dp
        Surface(
            modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp),
            shape = RoundedCornerShape(topStart = top, topEnd = top, bottomEnd = bottom, bottomStart = bottom),
            color = MaterialTheme.colorScheme.surface,
            shadowElevation = 1.dp
        ) {
            Column {
                if (dividers && index > 0) HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                content(row)
            }
        }
    }
}
