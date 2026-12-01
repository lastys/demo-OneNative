package com.onenative.ri14

import androidx.compose.animation.animateColorAsState
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.Spring
import androidx.compose.animation.core.animateDp
import androidx.compose.animation.core.animateDpAsState
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.tween
import androidx.compose.animation.core.updateTransition
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp

// ri-14 (OneNative remaining-issues 28): the Compose animation shapes of Google's compose-samples, in one screen written for the run.
@Composable
fun AnimationsScreen() {
    var expanded by remember { mutableStateOf(false) }
    var shown by remember { mutableStateOf(false) }
    var hot by remember { mutableStateOf(false) }
    // Jetsnack's cart: animateDpAsState with Compose's default spring.
    val barWidth by animateDpAsState(if (expanded) 300.dp else 60.dp, label = "width")
    // JetLagged's sleep bar: a transition's value with a bouncy, low-stiffness spring.
    val transition = updateTransition(targetState = expanded, label = "expanded")
    val boxHeight by transition.animateDp(label = "height", transitionSpec = {
        spring(dampingRatio = Spring.DampingRatioMediumBouncy, stiffness = Spring.StiffnessLow)
    }) { if (it) 160.dp else 40.dp }
    // Jetchat's jump-to-bottom button: a tween, read in a condition.
    val slide by animateDpAsState(if (shown) 0.dp else 200.dp, animationSpec = tween(durationMillis = 600, delayMillis = 200), label = "slide")
    // Jetsnack's filter chip: a colour tween.
    val tint by animateColorAsState(if (hot) Color.Red else Color.Blue, animationSpec = tween(durationMillis = 800), label = "tint")
    // JetLagged's backgrounds: an infinite transition.
    val infinite = rememberInfiniteTransition(label = "pulse")
    val pulse by infinite.animateFloat(0.2f, 1f, infiniteRepeatable(tween(durationMillis = 1000, easing = LinearEasing), RepeatMode.Reverse), label = "pulse")
    Column(modifier = Modifier.padding(16.dp), horizontalAlignment = Alignment.Start) {
        Text("1. Tap to expand", modifier = Modifier.clickable { expanded = !expanded }.padding(8.dp))
        Column(modifier = Modifier.width(barWidth).height(24.dp).background(Color.Green)) {}
        Column(modifier = Modifier.width(80.dp).height(boxHeight).background(Color.Cyan)) {}
        Text("2. Tap to show / hide", modifier = Modifier.clickable { shown = !shown }.padding(8.dp))
        if (slide < 200.dp) {
            Text("Sliding in", modifier = Modifier.background(Color.Yellow).padding(8.dp).offset(x = slide))
        }
        Text("3. Tap to heat", modifier = Modifier.clickable { hot = !hot }.padding(8.dp))
        Row {
            Column(modifier = Modifier.size(60.dp).background(tint)) {}
            Column(modifier = Modifier.alpha(pulse)) {
                Column(modifier = Modifier.size(60.dp).background(Color.Black)) {}
            }
        }
    }
}
