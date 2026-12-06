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

/** HomeGlassButton: a title and an icon on the glass surface; dimmed when pressed or disabled. */
@Composable fun HomeGlassButton(modifier: Modifier = Modifier, title: String? = null, icon: ImageVector? = null, tintColor: Color = MaterialTheme.colorScheme.onSurface, glassTintColor: Color? = null, enabled: Boolean = true, onClick: () -> Unit = {}) {
    val interaction = remember { MutableInteractionSource() }
    val pressed by interaction.collectIsPressedAsState()
    GlassView(modifier.alpha(if (!enabled) 0.45f else if (pressed) 0.78f else 1f).clickable(interactionSource = interaction, indication = null, enabled = enabled, onClick = onClick), cornerRadius = 18.dp, glassTintColor = glassTintColor, legacyBackgroundColor = BKColor.home.legacyButton.resolve()) {
        Box(Modifier.padding(start = 14.dp, top = 12.dp, end = 14.dp, bottom = 12.dp), contentAlignment = Alignment.Center) {
            Row(horizontalArrangement = Arrangement.spacedBy(7.dp), verticalAlignment = Alignment.CenterVertically) {
                if (!title.isNullOrEmpty()) Text(title, style = MaterialTheme.typography.bodyMedium, color = tintColor)
                if (icon != null) Icon(icon, contentDescription = title, tint = tintColor, modifier = Modifier.size(20.dp))
            }
        }
    }
}
