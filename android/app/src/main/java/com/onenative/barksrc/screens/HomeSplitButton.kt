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

/** HomeSplitButton: a title that acts when tapped and, behind a chevron, a menu of choices. */
@Composable fun HomeSplitButton(modifier: Modifier = Modifier, title: String? = null, menu: List<Pair<String, () -> Unit>> = emptyList(), tintColor: Color = MaterialTheme.colorScheme.onSurface, enabled: Boolean = true, onClick: () -> Unit = {}) {
    val interaction = remember { MutableInteractionSource() }
    val pressed by interaction.collectIsPressedAsState()
    var menuOpen by remember { mutableStateOf(false) }
    val shape = RoundedCornerShape(18.dp)
    Row(modifier.height(IntrinsicSize.Min).alpha(if (!enabled) 0.45f else 1f).clip(shape).background(BKColor.home.legacyButton.resolve()).border(Dp.Hairline, BKColor.home.legacyBorder.resolve(), shape), verticalAlignment = Alignment.CenterVertically) {
        Box(Modifier.weight(1f).fillMaxHeight().clickable(interactionSource = interaction, indication = null, enabled = enabled, onClick = onClick).padding(horizontal = 14.dp), contentAlignment = Alignment.CenterStart) {
            Text(title.orEmpty(), maxLines = 1, style = MaterialTheme.typography.bodyMedium, color = tintColor, modifier = Modifier.alpha(if (pressed) 0.5f else 1f))
        }
        Box(Modifier.width(1.dp).fillMaxHeight().padding(vertical = 12.dp).background(BKColor.home.divider.resolve()))
        Box(Modifier.width(42.dp).fillMaxHeight().clickable(enabled = enabled) { menuOpen = true }, contentAlignment = Alignment.Center) {
            Icon(Icons.Default.KeyboardArrowDown, contentDescription = null, tint = tintColor, modifier = Modifier.size(18.dp))
            DropdownMenu(expanded = menuOpen, onDismissRequest = { menuOpen = false }) {
                menu.forEach { (label, action) -> DropdownMenuItem(text = { Text(label) }, onClick = { menuOpen = false; action() }) }
            }
        }
    }
}
