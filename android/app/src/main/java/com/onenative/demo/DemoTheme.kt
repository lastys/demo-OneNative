package com.onenative.demo

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

/** The demo apps' colours (design/prototype.html), the same on iPhone and Android, light and dark. */
class DemoColors(
    val paper: Color, val surface: Color, val sunken: Color, val ink: Color, val inkSoft: Color, val inkFaint: Color, val hairline: Color,
    val accent: Color, val accentSoft: Color, val teal: Color, val tealSoft: Color,
    val pass: Color, val passSoft: Color, val wait: Color, val waitSoft: Color, val fail: Color, val failSoft: Color,
)

private val Light = DemoColors(
    Color(0xFFF7F4EF), Color(0xFFFFFFFF), Color(0xFFEFEAE2), Color(0xFF1E1A16), Color(0xFF6A625A), Color(0xFFA39A90), Color(0xFFE3DCD2),
    Color(0xFFA8431F), Color(0xFFF3E1D8), Color(0xFF1F6F6B), Color(0xFFDCEDEB),
    Color(0xFF2E7D4F), Color(0xFFDFF1E6), Color(0xFF9A6A00), Color(0xFFFBEFD2), Color(0xFFB3261E), Color(0xFFF9DEDC),
)
private val Dark = DemoColors(
    Color(0xFF17140F), Color(0xFF221E19), Color(0xFF2B2620), Color(0xFFF2EDE6), Color(0xFFB9B0A5), Color(0xFF7E766C), Color(0xFF39322B),
    Color(0xFFE07A55), Color(0xFF3B2419), Color(0xFF6CC2BC), Color(0xFF173230),
    Color(0xFF7BCB98), Color(0xFF19301F), Color(0xFFE2B24D), Color(0xFF33290F), Color(0xFFF2A49C), Color(0xFF3A1D1A),
)

val LocalDemoColors = staticCompositionLocalOf { Light }

@Composable
fun DemoTheme(content: @Composable () -> Unit) {
    val dark = isSystemInDarkTheme()
    val colors = if (dark) Dark else Light
    val scheme = (if (dark) darkColorScheme() else lightColorScheme()).copy(
        primary = colors.accent, onPrimary = Color.White, background = colors.paper, surface = colors.surface, onSurface = colors.ink, onBackground = colors.ink,
    )
    CompositionLocalProvider(LocalDemoColors provides colors) {
        MaterialTheme(colorScheme = scheme, content = content)
    }
}

/** The OneNative mark: two phones that overlap; the shared part, what OneNative converts, in the accent colour. Drawn in a 64 x 64 box. */
@Composable
fun OneNativeMark(size: Dp = 32.dp, onDark: Boolean = false) {
    val c = LocalDemoColors.current
    Canvas(Modifier.size(size)) {
        val s = this.size.width / 64f
        val overlap = Path().apply {
            moveTo(27 * s, 22 * s)
            arcTo(androidx.compose.ui.geometry.Rect(27 * s, 15 * s, 41 * s, 29 * s), 180f, 90f, false)
            lineTo(37 * s, 15 * s)
            lineTo(37 * s, 44 * s)
            arcTo(androidx.compose.ui.geometry.Rect(23 * s, 37 * s, 37 * s, 51 * s), 0f, 90f, false)
            lineTo(27 * s, 51 * s)
            close()
        }
        drawPath(overlap, c.accent)
        drawRoundRect(if (onDark) Color(0xFFF7F4EF) else c.ink, Offset(12 * s, 11 * s), Size(25 * s, 40 * s), CornerRadius(7 * s), style = Stroke(4 * s))
        drawRoundRect(c.teal, Offset(27 * s, 15 * s), Size(25 * s, 40 * s), CornerRadius(7 * s), style = Stroke(4 * s))
    }
}

@Composable
fun DirectionBadge(direction: Direction) {
    val c = LocalDemoColors.current
    val (text, fore, back) = when (direction) {
        Direction.IosToAndroid -> Triple("iOS → Android", c.accent, c.accentSoft)
        Direction.AndroidToIos -> Triple("Android → iOS", c.teal, c.tealSoft)
        Direction.Both -> Triple("Both ways", c.inkSoft, c.sunken)
    }
    Text(text, color = fore, fontSize = 12.sp, fontWeight = FontWeight.SemiBold,
        modifier = Modifier.background(back, CircleShape).padding(horizontal = 8.dp, vertical = 3.dp))
}

@Composable
fun StatusPill(status: LiveStatus) {
    val c = LocalDemoColors.current
    val (text, fore, back) = when (status) {
        LiveStatus.Passed -> Triple("Passed", c.pass, c.passSoft)
        LiveStatus.Failed -> Triple("Failed", c.fail, c.failSoft)
        is LiveStatus.InProgress -> Triple("${status.marked} of ${status.steps}", c.wait, c.waitSoft)
        LiveStatus.Waiting -> Triple("Waiting", c.wait, c.waitSoft)
    }
    Text(text, color = fore, fontSize = 12.sp, fontWeight = FontWeight.SemiBold,
        modifier = Modifier.background(back, CircleShape).padding(horizontal = 8.dp, vertical = 3.dp))
}

@Composable
fun FeatureIdTag(id: String) {
    val c = LocalDemoColors.current
    Text(id, color = c.ink, fontSize = 12.sp, fontWeight = FontWeight.SemiBold, fontFamily = FontFamily.Monospace,
        modifier = Modifier.background(c.sunken, RoundedCornerShape(6.dp)).padding(horizontal = 7.dp, vertical = 3.dp))
}
