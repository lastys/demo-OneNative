package com.onenative.animations

import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.Transition
import androidx.compose.animation.core.animateDp
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.keyframes
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.tween
import androidx.compose.animation.core.updateTransition
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.draw.scale
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.delay

// OneNative remaining-issues 53 (ri-53): the four animation shapes of ticket 28's notes, each drawn in a colour of its own so a frame can be measured.
// A: a Transition handed to a child (JetLagged's SleepRoundedBar), red. B: an Animatable with animateTo (Jetchat's focusScale), green.
// C: keyframes in an infinite transition (Jetcaster TV's loading indicator), blue. D: infinite values per item of a loop (JetLagged's bubbles), magenta.
// Everything starts 1.5 s after launch, so a recording sees the start of each. Each animated modifier is on a box of its own around the coloured one, so the
// order of modifiers in a chain (remaining-issues 52) does not change what is measured here.

@Composable
fun AnimationsScreen() {
    var started by remember { mutableStateOf(false) }
    LaunchedEffect(Unit) {
        delay(1500)
        started = true
    }
    val transition = updateTransition(targetState = started, label = "started")
    Column(modifier = Modifier.fillMaxSize().padding(24.dp)) {
        Text("ri-53 animations")
        Spacer(modifier = Modifier.height(16.dp))
        Row(modifier = Modifier.height(160.dp)) {
            GrowingBar(transition)
            Spacer(modifier = Modifier.width(40.dp))
            ScalingBox(started)
        }
        Spacer(modifier = Modifier.height(24.dp))
        Row(modifier = Modifier.height(160.dp)) {
            if (started) {
                SpinningBar()
            }
            Spacer(modifier = Modifier.width(40.dp))
            if (started) {
                Bubbles(count = 3)
            }
        }
    }
}

@Composable
fun GrowingBar(transition: Transition<Boolean>) {
    val height by transition.animateDp(label = "height", transitionSpec = { tween(durationMillis = 1000, easing = LinearEasing) }) { expanded ->
        if (expanded) 140.dp else 20.dp
    }
    Box(modifier = Modifier.width(40.dp).height(height).background(Color(0xFFFF0000)))
}

@Composable
fun ScalingBox(started: Boolean) {
    val scale = remember { Animatable(1f) }
    LaunchedEffect(started) {
        if (started) {
            scale.animateTo(3f, tween(durationMillis = 1000, easing = LinearEasing))
        }
    }
    Box(modifier = Modifier.size(160.dp), contentAlignment = Alignment.Center) {
        Box(modifier = Modifier.scale(scale.value)) {
            Box(modifier = Modifier.size(40.dp).background(Color(0xFF00C000)))
        }
    }
}

@Composable
fun SpinningBar() {
    val infinite = rememberInfiniteTransition(label = "spin")
    val angle by infinite.animateFloat(
        initialValue = 0f,
        targetValue = 180f,
        animationSpec = infiniteRepeatable(
            animation = keyframes {
                durationMillis = 2000
                90f at 500 using LinearEasing
                135f at 1500 using LinearEasing
            },
        ),
        label = "angle",
    )
    Box(modifier = Modifier.size(160.dp), contentAlignment = Alignment.Center) {
        Box(modifier = Modifier.rotate(angle)) {
            Box(modifier = Modifier.width(120.dp).height(20.dp).background(Color(0xFF0000FF)))
        }
    }
}

@Composable
fun Bubbles(count: Int) {
    val infinite = rememberInfiniteTransition(label = "bubbles")
    Box(modifier = Modifier.size(160.dp)) {
        for (index in 0 until count) {
            val y by infinite.animateFloat(
                initialValue = 0f,
                targetValue = 1f,
                animationSpec = infiniteRepeatable(
                    animation = tween(durationMillis = 1000 + index * 500, easing = LinearEasing),
                    repeatMode = RepeatMode.Reverse,
                ),
                label = "bubble",
            )
            Box(modifier = Modifier.offset(x = (index * 50).dp, y = (y * 130).dp)) {
                Box(modifier = Modifier.size(30.dp).background(Color(0xFFFF00FF)))
            }
        }
    }
}
