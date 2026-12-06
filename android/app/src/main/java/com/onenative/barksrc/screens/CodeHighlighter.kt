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

/** CodeHighlighter: the text with the matches of its patterns coloured. */
object CodeHighlighter {
    @Composable fun highlight(text: String): AnnotatedString = buildAnnotatedString {
        append(text)
        val quotedRanges = Regex("\"[^\"]*\"|'[^']*'").findAll(text).map { it.range }.toList()
        quotedRanges.forEach { addStyle(SpanStyle(color = AssetColors.named("string_color")!!.resolve()), it.first, it.last + 1) }
        Regex("^curl").findAll(text).forEach { addStyle(SpanStyle(color = AssetColors.named("command_color")!!.resolve()), it.range.first, it.range.last + 1) }
        Regex("(?<=\\s)-{1,2}[A-Za-z][A-Za-z-]*").findAll(text).filter { m -> quotedRanges.none { q -> q.first <= m.range.last && m.range.first <= q.last } }.forEach { addStyle(SpanStyle(color = AssetColors.named("flag_color")!!.resolve()), it.range.first, it.range.last + 1) }
    }
}
