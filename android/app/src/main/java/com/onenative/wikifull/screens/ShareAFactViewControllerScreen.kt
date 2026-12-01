package com.onenative.wikifull.screens

import com.onenative.demo.R
import com.onenative.wikifull.autolayout.*
import com.onenative.wikifull.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.material3.Text
import androidx.compose.foundation.background
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.unit.sp
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.Image
import androidx.compose.ui.res.painterResource
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.compose.ui.layout.layoutId
import androidx.constraintlayout.compose.Dimension


@Composable fun ShareAFactViewControllerScreen() {
    AutoLayoutContainer(
        modifier = Modifier.fillMaxSize(),
        constraints = listOf(
            LayoutConstraint("imageContainerView", Anchor.Width, Relation.Equal, null, null, 1.0, 256.0, 1000.0),
            LayoutConstraint("separatorView", Anchor.Width, Relation.Equal, null, null, 1.0, 43.0, 1000.0),
            LayoutConstraint("separatorView", Anchor.Height, Relation.Equal, null, null, 1.0, 1.0, 1000.0),
            LayoutConstraint("separatorView", Anchor.Leading, Relation.Equal, "parent", Anchor.Leading, 1.0, 15.0, 1000.0),
            LayoutConstraint("textMadeWithLabel", Anchor.Leading, Relation.GreaterOrEqual, "articleLicenseView", Anchor.Trailing, 1.0, 15.0, 1000.0),
            LayoutConstraint("articleTitleLabel", Anchor.Top, Relation.Equal, "separatorView", Anchor.Bottom, 1.0, 15.0, 1000.0),
            LayoutConstraint("textMadeWithLabel", Anchor.Bottom, Relation.Equal, "parent", Anchor.Bottom, 1.0, -15.0, 1000.0),
            LayoutConstraint("imageContainerView", Anchor.Trailing, Relation.Equal, "parent", Anchor.Trailing, 1.0, 0.0, 1000.0),
            LayoutConstraint("imageContainerView", Anchor.Leading, Relation.GreaterOrEqual, "textLabel", Anchor.Trailing, 1.0, 15.0, 1000.0),
            LayoutConstraint("textLabel", Anchor.Top, Relation.Equal, "parent", Anchor.Top, 1.0, 17.0, 1000.0),
            LayoutConstraint("articleTitleLabel", Anchor.Leading, Relation.Equal, "parent", Anchor.Leading, 1.0, 15.0, 1000.0),
            LayoutConstraint("textLabel", Anchor.Leading, Relation.Equal, "parent", Anchor.Leading, 1.0, 15.0, 1000.0),
            LayoutConstraint("imageContainerView", Anchor.Leading, Relation.Equal, "textMadeWithLabel", Anchor.Trailing, 1.0, 15.0, 1000.0),
            LayoutConstraint("textMadeWithLabel", Anchor.Top, Relation.Equal, "textWordmarkView", Anchor.Bottom, 1.0, 0.0, 1000.0),
            LayoutConstraint("separatorView", Anchor.Top, Relation.GreaterOrEqual, "textLabel", Anchor.Bottom, 1.0, 15.0, 1000.0),
            LayoutConstraint("articleLicenseView", Anchor.Leading, Relation.Equal, "parent", Anchor.Leading, 1.0, 15.0, 1000.0),
            LayoutConstraint("imageContainerView", Anchor.Leading, Relation.Equal, "textWordmarkView", Anchor.Trailing, 1.0, 14.0, 1000.0),
            LayoutConstraint("articleLicenseView", Anchor.Top, Relation.Equal, "articleTitleLabel", Anchor.Bottom, 1.0, 10.0, 1000.0),
            LayoutConstraint("imageContainerView", Anchor.Leading, Relation.GreaterOrEqual, "articleTitleLabel", Anchor.Trailing, 1.0, 15.0, 1000.0),
            LayoutConstraint("imageContainerView", Anchor.Top, Relation.Equal, "parent", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("imageContainerView", Anchor.Top, Relation.Equal, "parent", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("articleLicenseView", Anchor.Bottom, Relation.Equal, "parent", Anchor.Bottom, 1.0, -13.0, 1000.0),
            LayoutConstraint("imageContainerView", Anchor.Bottom, Relation.Equal, "parent", Anchor.Bottom, 1.0, 0.0, 1000.0),
            LayoutConstraint("container3", Anchor.Bottom, Relation.Equal, "imageContainerView", Anchor.Bottom, 1.0, -0.0, 1000.0),
            LayoutConstraint("imageMadeWithLabel", Anchor.Trailing, Relation.Equal, "imageContainerView", Anchor.Trailing, 1.0, -15.0, 1000.0),
            LayoutConstraint("imageMadeWithLabel", Anchor.Bottom, Relation.Equal, "imageContainerView", Anchor.Bottom, 1.0, -15.0, 1000.0),
            LayoutConstraint("imageWordmarkView", Anchor.Trailing, Relation.Equal, "imageContainerView", Anchor.Trailing, 1.0, -14.0, 1000.0),
            LayoutConstraint("imageGradientView", Anchor.Top, Relation.Equal, "imageContainerView", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("container1", Anchor.Trailing, Relation.Equal, "imageContainerView", Anchor.Trailing, 1.0, -0.0, 1000.0),
            LayoutConstraint("container3", Anchor.Top, Relation.Equal, "imageContainerView", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("imageMadeWithLabel", Anchor.Top, Relation.Equal, "imageWordmarkView", Anchor.Bottom, 1.0, 0.0, 1000.0),
            LayoutConstraint("imageLicenseView", Anchor.Leading, Relation.Equal, "imageContainerView", Anchor.Leading, 1.0, 15.0, 1000.0),
            LayoutConstraint("container1", Anchor.Top, Relation.Equal, "imageContainerView", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("imageMadeWithLabel", Anchor.Leading, Relation.GreaterOrEqual, "imageLicenseView", Anchor.Trailing, 1.0, 15.0, 1000.0),
            LayoutConstraint("imageGradientView", Anchor.Trailing, Relation.Equal, "imageContainerView", Anchor.Trailing, 1.0, -0.0, 1000.0),
            LayoutConstraint("container1", Anchor.Bottom, Relation.Equal, "imageContainerView", Anchor.Bottom, 1.0, -0.0, 1000.0),
            LayoutConstraint("imageGradientView", Anchor.Leading, Relation.Equal, "imageContainerView", Anchor.Leading, 1.0, 0.0, 1000.0),
            LayoutConstraint("container1", Anchor.Leading, Relation.Equal, "imageContainerView", Anchor.Leading, 1.0, 0.0, 1000.0),
            LayoutConstraint("imageGradientView", Anchor.Bottom, Relation.Equal, "imageContainerView", Anchor.Bottom, 1.0, -0.0, 1000.0),
            LayoutConstraint("container3", Anchor.Trailing, Relation.Equal, "imageContainerView", Anchor.Trailing, 1.0, -0.0, 1000.0),
            LayoutConstraint("container3", Anchor.Leading, Relation.Equal, "imageContainerView", Anchor.Leading, 1.0, 0.0, 1000.0),
            LayoutConstraint("imageLicenseView", Anchor.Bottom, Relation.Equal, "imageContainerView", Anchor.Bottom, 1.0, -13.0, 1000.0),
            LayoutConstraint("container3", Anchor.Width, Relation.Equal, null, null, 1.0, 256.0, 1000.0),
            LayoutConstraint("container2", Anchor.Leading, Relation.Equal, "container1", Anchor.Leading, 1.0, 0.0, 1000.0),
            LayoutConstraint("container2", Anchor.Bottom, Relation.Equal, "container1", Anchor.Bottom, 1.0, -0.0, 1000.0),
            LayoutConstraint("backgroundImageView", Anchor.Bottom, Relation.Equal, "container1", Anchor.Bottom, 1.0, -0.0, 1000.0),
            LayoutConstraint("backgroundImageView", Anchor.Trailing, Relation.Equal, "container1", Anchor.Trailing, 1.0, -0.0, 1000.0),
            LayoutConstraint("container2", Anchor.Trailing, Relation.Equal, "container1", Anchor.Trailing, 1.0, -0.0, 1000.0),
            LayoutConstraint("container2", Anchor.Top, Relation.Equal, "container1", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("backgroundImageView", Anchor.Top, Relation.Equal, "container1", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("backgroundImageView", Anchor.Leading, Relation.Equal, "container1", Anchor.Leading, 1.0, 0.0, 1000.0),
            LayoutConstraint("imageView", Anchor.Leading, Relation.Equal, "container3", Anchor.Leading, 1.0, 0.0, 1000.0),
            LayoutConstraint("imageView", Anchor.Trailing, Relation.Equal, "container3", Anchor.Trailing, 1.0, -0.0, 1000.0),
            LayoutConstraint("imageView", Anchor.Top, Relation.Equal, "container3", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("imageView", Anchor.Bottom, Relation.Equal, "container3", Anchor.Bottom, 1.0, -0.0, 1000.0),
        ),
        contentViews = setOf("backgroundImageView", "imageView", "imageMadeWithLabel", "imageWordmarkView", "textLabel", "articleTitleLabel", "textWordmarkView", "textMadeWithLabel"),
    ) {
        Box(modifier = Modifier.layoutId("imageContainerView"))
        Box(modifier = Modifier.layoutId("container1"))
        Box(modifier = Modifier.layoutId("backgroundImageView")) // ONENATIVE-REVIEW: UIImageView 'backgroundImageView' — no image asset resolved
        Box(modifier = Modifier.layoutId("container2").background(Color.White.copy(alpha = 0.7f)))
        Box(modifier = Modifier.layoutId("container3"))
        Box(modifier = Modifier.layoutId("imageView")) // ONENATIVE-REVIEW: UIImageView 'imageView' — no image asset resolved
        Box(modifier = Modifier.layoutId("imageGradientView")) // ONENATIVE-REVIEW: custom view WMFGradientView has no XIB screen
        Text(
            text = "Made with the Wikipedia app",
            fontSize = 10.sp,
            modifier = Modifier.layoutId("imageMadeWithLabel")
        )
        Image(
            painter = painterResource(id = R.drawable.wikipedia),
            contentDescription = null,
            modifier = Modifier.layoutId("imageWordmarkView")
        )
        Box(modifier = Modifier.layoutId("imageLicenseView")) // ONENATIVE-REVIEW: custom view WMFLicenseView has no XIB screen
        Text(
            text = "",
            fontSize = 14.sp,
            modifier = Modifier.layoutId("textLabel")
        )
        Text(
            text = "Title",
            modifier = Modifier.layoutId("articleTitleLabel")
        )
        Box(modifier = Modifier.layoutId("separatorView"))
        Box(modifier = Modifier.layoutId("articleLicenseView")) // ONENATIVE-REVIEW: custom view WMFLicenseView has no XIB screen
        Image(
            painter = painterResource(id = R.drawable.wikipedia),
            contentDescription = null,
            modifier = Modifier.layoutId("textWordmarkView").alpha(0f).clearAndSetSemantics { }.pointerInput(Unit) { awaitPointerEventScope { while (true) { awaitPointerEvent(androidx.compose.ui.input.pointer.PointerEventPass.Initial).changes.forEach { it.consume() } } } }
        )
        Text(
            text = "Made with the Wikipedia app",
            fontSize = 10.sp,
            modifier = Modifier.layoutId("textMadeWithLabel").alpha(0f).clearAndSetSemantics { }.pointerInput(Unit) { awaitPointerEventScope { while (true) { awaitPointerEvent(androidx.compose.ui.input.pointer.PointerEventPass.Initial).changes.forEach { it.consume() } } } }
        )
    }
}
