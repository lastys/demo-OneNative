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

/** HomeExampleCard: a headline, highlighted code under a segmented control and, below, a split and a flat button. */
@Composable fun HomeExampleCard(codeText: String, selectedIndex: Int, onSelectedIndexChange: (Int) -> Unit, copyMenu: List<Pair<String, () -> Unit>> = emptyList(), onCopy: () -> Unit = {}, onTest: () -> Unit = {}, modifier: Modifier = Modifier) {
    GlassView(modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            Text("usageExamples".localized, style = MaterialTheme.typography.titleSmall)
            Box(Modifier.fillMaxWidth().clip(RoundedCornerShape(14.dp)).background(BKColor.home.codePanel.resolve())) {
                Column(Modifier.padding(start = 14.dp, end = 14.dp, bottom = 14.dp)) {
                    Box(Modifier.fillMaxWidth().padding(top = 10.dp)) {
                        Text("bash", fontFamily = FontFamily.Monospace, fontSize = 10.sp, fontWeight = FontWeight.SemiBold, color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.align(Alignment.CenterStart))
                        HomeExampleSegmentedControl(selectedIndex, onSelectedIndexChange, Modifier.align(Alignment.CenterEnd))
                    }
                    Spacer(Modifier.height(6.dp))
                    Text(CodeHighlighter.highlight(codeText), fontFamily = FontFamily.Monospace, fontSize = 12.sp)
                }
            }
            Row(Modifier.fillMaxWidth().height(44.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                HomeSplitButton(Modifier.weight(1f).fillMaxHeight(), title = "Copy2".localized, menu = copyMenu, onClick = onCopy)
                HomeFlatButton(Modifier.weight(1f).fillMaxHeight(), title = "sendTest".localized, icon = Icons.Default.Send, onClick = onTest)
            }
        }
    }
}
