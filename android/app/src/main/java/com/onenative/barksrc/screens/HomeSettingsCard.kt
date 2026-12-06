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

/** HomeSettingsCard: its rows one under another with a divider between them; each row's tap is a parameter. */
@Composable fun HomeSettingsCard(onServerRow: () -> Unit = {}, onCryptoRow: () -> Unit = {}, onSoundsRow: () -> Unit = {}) {
    GlassView(Modifier.fillMaxWidth()) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
            HomeSettingRow("serverList".localized, Icons.Default.Info, Color(0xFF007AFF), BKColor.home.legacyAccentBlue.resolve(), onServerRow)
            HorizontalDivider(Modifier.padding(start = 44.dp), color = BKColor.home.divider.resolve())
            HomeSettingRow("encryptionSettings".localized, Icons.Default.Info, Color(0xFF30B0C7), BKColor.home.legacyAccentTeal.resolve(), onCryptoRow)
            HorizontalDivider(Modifier.padding(start = 44.dp), color = BKColor.home.divider.resolve())
            HomeSettingRow("customSounds".localized, Icons.Default.Info, Color(0xFFFF9500), BKColor.home.legacyAccentOrange.resolve(), onSoundsRow)
        }
    }
}
