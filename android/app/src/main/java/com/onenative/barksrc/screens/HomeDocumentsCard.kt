package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.ui.draw.clip
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.KeyboardArrowRight
import androidx.compose.material.icons.filled.*
import androidx.compose.material.icons.outlined.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp

/** HomeDocumentsCard: a headline, a description and its buttons side by side, each button's tap a parameter. */
@Composable fun HomeDocumentsCard(onParameterButton: () -> Unit = {}, onFaqButton: () -> Unit = {}) {
    GlassView(Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp)) {
            Text("documentsAndExamples".localized, style = MaterialTheme.typography.titleSmall)
            Spacer(Modifier.height(6.dp))
            Text("documentsAndExamplesDetail".localized, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Spacer(Modifier.height(14.dp))
            Row(Modifier.fillMaxWidth().height(44.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                HomeFlatButton(Modifier.weight(1f).fillMaxHeight(), title = "pushParameters".localized, icon = Icons.Outlined.Book, onClick = onParameterButton)
                HomeFlatButton(Modifier.weight(1f).fillMaxHeight(), title = "faq".localized, icon = Icons.Default.Info, onClick = onFaqButton)
            }
        }
    }
}
