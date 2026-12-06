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

enum class PermissionCardType {
    notification,
    criticalAlert,
    granted;

    val title: String
        get() {
            return when (this) {
                PermissionCardType.notification -> "notificationPermissionOff".localized
                PermissionCardType.criticalAlert -> "criticalAlertPermissionOff".localized
                PermissionCardType.granted -> "notificationPermissionOn".localized
            }
        }
    val detail: String
        get() {
            return when (this) {
                PermissionCardType.notification -> "notificationPermissionOffDetail".localized
                PermissionCardType.criticalAlert -> "criticalAlertPermissionOffDetail".localized
                PermissionCardType.granted -> "notificationPermissionOnDetail".localized
            }
        }
    val tintColor: UIColor
        get() {
            when (this) {
                PermissionCardType.granted -> {
                    return UIColor.systemGreen
                }
                else -> {
                    return UIColor.systemOrange
                }
            }
        }
    val legacyIconBackgroundColor: UIColor
        get() {
            when (this) {
                PermissionCardType.granted -> {
                    return UIColor.systemGreen.withAlphaComponent(0.12)
                }
                else -> {
                    return BKColor.home.legacyAccentOrange
                }
            }
        }
    val showsButton: Boolean
        get() {
            return when (this) {
                PermissionCardType.granted -> false
                else -> true
            }
        }
}

/** HomePermissionCard: an icon, a title and a detail that follow the type, and a button when the type has one. */
@Composable fun HomePermissionCard(type: PermissionCardType, modifier: Modifier = Modifier, onButton: () -> Unit = {}) {
    GlassView(modifier.fillMaxWidth()) {
        Row(Modifier.padding(16.dp), verticalAlignment = Alignment.CenterVertically) {
            GlassView(Modifier.size(44.dp), glassTintColor = Color(type.tintColor.argb).copy(alpha = 0.12f), legacyBackgroundColor = Color(type.legacyIconBackgroundColor.argb)) {
                Box(Modifier.fillMaxSize().padding(12.dp)) { Icon(Icons.Default.Info, contentDescription = null, tint = Color(type.tintColor.argb), modifier = Modifier.fillMaxSize()) }
            }
            Spacer(Modifier.width(12.dp))
            Column(Modifier.weight(1f)) {
                Text(type.title, style = MaterialTheme.typography.titleSmall)
                Spacer(Modifier.height(2.dp))
                Text(type.detail, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            if (type.showsButton) {
                Spacer(Modifier.width(6.dp))
                HomeGlassButton(Modifier.height(36.dp), title = "goToSettings".localized, onClick = onButton)
            }
        }
    }
}
