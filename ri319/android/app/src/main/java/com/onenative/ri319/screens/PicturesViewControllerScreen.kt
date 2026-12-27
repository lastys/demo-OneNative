package com.onenative.ri319.screens

import com.onenative.ri319.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.ui.graphics.Color
import androidx.compose.foundation.background
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.foundation.layout.Box
import android.graphics.BitmapFactory
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.foundation.Image
import androidx.compose.ui.res.painterResource
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Scaffold
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension



@OptIn(ExperimentalMaterial3Api::class) @Composable fun PicturesViewControllerScreen() {
    var filledImagePath by remember { mutableStateOf<String?>(null) }
    var filledPicture by remember { mutableStateOf<UIImage?>(null) }
    var centeredImagePath by remember { mutableStateOf<String?>(null) }
    var centeredPicture by remember { mutableStateOf<UIImage?>(null) }
    var fittedImagePath by remember { mutableStateOf<String?>(null) }
    var fittedPicture by remember { mutableStateOf<UIImage?>(null) }
    var topLeftImagePath by remember { mutableStateOf<String?>(null) }
    var topLeftPicture by remember { mutableStateOf<UIImage?>(null) }
    fun swap() {
        filledPicture = UIColor.green.image
        filledImagePath = null
    }
    fun clear() {
        filledImagePath = null
        filledPicture = null
    }
    LaunchedEffect(Unit) {
        fun viewDidLoad() {
            filledPicture = UIColor.blue.image
            filledImagePath = null
            centeredPicture = UIColor.orange.circle(40f)
            centeredImagePath = null
            fittedPicture = UIColor.brand.circle(40f)
            fittedImagePath = null
            topLeftPicture = UIColor.red.circle(20f)
            topLeftImagePath = null
        }
        viewDidLoad()
    }
    Scaffold(topBar = {
        TopAppBar(
            title = { Text("Pictures") },
        )
    }) { padding ->
        ConstraintLayout(modifier = Modifier.fillMaxSize().padding(padding)) {
        val (fillLabel, filled, circleLabel, centeredBox, fittedBox, topLeftBox, centered, fitted, topLeft, swapButton, clearButton, backgroundButton) = createRefs()
        Text(
            text = "A1: blue, fills the box",
            modifier = Modifier.constrainAs(fillLabel) {
            top.linkTo(parent.top, margin = 16.dp)
            start.linkTo(parent.start, margin = 16.dp)
        }
        )
        val filledBitmap = remember(filledImagePath) { filledImagePath?.let { BitmapFactory.decodeFile(it)?.asImageBitmap() } }
        val filledPictureBitmap = remember(filledPicture) { filledPicture?.toImageBitmap() }
        if (filledBitmap != null) {
            Image(bitmap = filledBitmap, contentDescription = null, modifier = Modifier.constrainAs(filled) {
            top.linkTo(fillLabel.bottom, margin = 8.dp)
            start.linkTo(parent.start, margin = 16.dp)
            width = Dimension.value(200.dp)
            height = Dimension.value(60.dp)
        })
        } else if (filledPictureBitmap != null) {
            Image(bitmap = filledPictureBitmap, contentDescription = null, contentScale = androidx.compose.ui.layout.ContentScale.FillBounds, modifier = Modifier.constrainAs(filled) {
            top.linkTo(fillLabel.bottom, margin = 8.dp)
            start.linkTo(parent.start, margin = 16.dp)
            width = Dimension.value(200.dp)
            height = Dimension.value(60.dp)
        })
        } else {
            Box(modifier = Modifier.constrainAs(filled) {
                top.linkTo(fillLabel.bottom, margin = 8.dp)
                start.linkTo(parent.start, margin = 16.dp)
                width = Dimension.value(200.dp)
                height = Dimension.value(60.dp)
            })
        }
        Text(
            text = "A2 centre, A3 fit, A4 top left",
            modifier = Modifier.constrainAs(circleLabel) {
            top.linkTo(filled.bottom, margin = 16.dp)
            start.linkTo(parent.start, margin = 16.dp)
            end.linkTo(parent.end, margin = 16.dp)
            width = Dimension.fillToConstraints
        }
        )
        Box(modifier = Modifier.constrainAs(centeredBox) {
            top.linkTo(circleLabel.bottom, margin = 8.dp)
            start.linkTo(parent.start, margin = 16.dp)
            width = Dimension.value(80.dp)
            height = Dimension.value(80.dp)
        }.background(Color(0xFFAAAAAA)).pointerInput(Unit) { })
        Box(modifier = Modifier.constrainAs(fittedBox) {
            top.linkTo(centeredBox.top)
            start.linkTo(centeredBox.end, margin = 16.dp)
            width = Dimension.value(80.dp)
            height = Dimension.value(80.dp)
        }.background(Color(0xFFAAAAAA)).pointerInput(Unit) { })
        Box(modifier = Modifier.constrainAs(topLeftBox) {
            top.linkTo(centeredBox.top)
            start.linkTo(fittedBox.end, margin = 16.dp)
            width = Dimension.value(80.dp)
            height = Dimension.value(80.dp)
        }.background(Color(0xFFAAAAAA)).pointerInput(Unit) { })
        val centeredBitmap = remember(centeredImagePath) { centeredImagePath?.let { BitmapFactory.decodeFile(it)?.asImageBitmap() } }
        val centeredPictureBitmap = remember(centeredPicture) { centeredPicture?.toImageBitmap() }
        if (centeredBitmap != null) {
            Image(bitmap = centeredBitmap, contentDescription = null, modifier = Modifier.constrainAs(centered) {
            top.linkTo(centeredBox.top)
            start.linkTo(centeredBox.start)
            end.linkTo(centeredBox.end)
            bottom.linkTo(centeredBox.bottom)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        })
        } else if (centeredPictureBitmap != null) {
            Image(bitmap = centeredPictureBitmap, contentDescription = null, contentScale = androidx.compose.ui.layout.ContentScale.None, alignment = androidx.compose.ui.Alignment.Center, modifier = Modifier.constrainAs(centered) {
            top.linkTo(centeredBox.top)
            start.linkTo(centeredBox.start)
            end.linkTo(centeredBox.end)
            bottom.linkTo(centeredBox.bottom)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        })
        } else {
            Box(modifier = Modifier.constrainAs(centered) {
                top.linkTo(centeredBox.top)
                start.linkTo(centeredBox.start)
                end.linkTo(centeredBox.end)
                bottom.linkTo(centeredBox.bottom)
                width = Dimension.fillToConstraints
                height = Dimension.fillToConstraints
            })
        }
        val fittedBitmap = remember(fittedImagePath) { fittedImagePath?.let { BitmapFactory.decodeFile(it)?.asImageBitmap() } }
        val fittedPictureBitmap = remember(fittedPicture) { fittedPicture?.toImageBitmap() }
        if (fittedBitmap != null) {
            Image(bitmap = fittedBitmap, contentDescription = null, modifier = Modifier.constrainAs(fitted) {
            top.linkTo(fittedBox.top)
            start.linkTo(fittedBox.start)
            end.linkTo(fittedBox.end)
            bottom.linkTo(fittedBox.bottom)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        })
        } else if (fittedPictureBitmap != null) {
            Image(bitmap = fittedPictureBitmap, contentDescription = null, contentScale = androidx.compose.ui.layout.ContentScale.Fit, modifier = Modifier.constrainAs(fitted) {
            top.linkTo(fittedBox.top)
            start.linkTo(fittedBox.start)
            end.linkTo(fittedBox.end)
            bottom.linkTo(fittedBox.bottom)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        })
        } else {
            Box(modifier = Modifier.constrainAs(fitted) {
                top.linkTo(fittedBox.top)
                start.linkTo(fittedBox.start)
                end.linkTo(fittedBox.end)
                bottom.linkTo(fittedBox.bottom)
                width = Dimension.fillToConstraints
                height = Dimension.fillToConstraints
            })
        }
        val topLeftBitmap = remember(topLeftImagePath) { topLeftImagePath?.let { BitmapFactory.decodeFile(it)?.asImageBitmap() } }
        val topLeftPictureBitmap = remember(topLeftPicture) { topLeftPicture?.toImageBitmap() }
        if (topLeftBitmap != null) {
            Image(bitmap = topLeftBitmap, contentDescription = null, modifier = Modifier.constrainAs(topLeft) {
            top.linkTo(topLeftBox.top)
            start.linkTo(topLeftBox.start)
            end.linkTo(topLeftBox.end)
            bottom.linkTo(topLeftBox.bottom)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        })
        } else if (topLeftPictureBitmap != null) {
            Image(bitmap = topLeftPictureBitmap, contentDescription = null, contentScale = androidx.compose.ui.layout.ContentScale.None, alignment = androidx.compose.ui.AbsoluteAlignment.TopLeft, modifier = Modifier.constrainAs(topLeft) {
            top.linkTo(topLeftBox.top)
            start.linkTo(topLeftBox.start)
            end.linkTo(topLeftBox.end)
            bottom.linkTo(topLeftBox.bottom)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        })
        } else {
            Box(modifier = Modifier.constrainAs(topLeft) {
                top.linkTo(topLeftBox.top)
                start.linkTo(topLeftBox.start)
                end.linkTo(topLeftBox.end)
                bottom.linkTo(topLeftBox.bottom)
                width = Dimension.fillToConstraints
                height = Dimension.fillToConstraints
            })
        }
        Button(
            onClick = { swap() },
            modifier = Modifier.constrainAs(swapButton) {
            top.linkTo(centeredBox.bottom, margin = 24.dp)
            start.linkTo(parent.start, margin = 16.dp)
        }
        ) {
            Text("Make A1 green")
        }
        Button(
            onClick = { clear() },
            modifier = Modifier.constrainAs(clearButton) {
            top.linkTo(swapButton.bottom, margin = 8.dp)
            start.linkTo(parent.start, margin = 16.dp)
        }
        ) {
            Text("Clear A1")
        }
        androidx.compose.runtime.CompositionLocalProvider(androidx.compose.material3.LocalMinimumInteractiveComponentSize provides androidx.compose.ui.unit.Dp.Unspecified) {
        Button(
            onClick = { /* ONENATIVE-REVIEW: wire up backgroundButton's action */ },
            modifier = Modifier.constrainAs(backgroundButton) {
            top.linkTo(clearButton.bottom, margin = 8.dp)
            start.linkTo(parent.start, margin = 16.dp)
            width = Dimension.value(200.dp)
            height = Dimension.value(44.dp)
        }
        ) {
            Text("Red background")
        }
        }
    }
    }
}
