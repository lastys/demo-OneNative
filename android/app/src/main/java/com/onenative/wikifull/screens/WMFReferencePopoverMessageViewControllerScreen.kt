package com.onenative.wikifull.screens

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
import androidx.compose.ui.unit.sp
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.compose.ui.layout.layoutId
import androidx.constraintlayout.compose.Dimension


@Composable fun WMFReferencePopoverMessageViewControllerScreen() {
    AutoLayoutContainer(
        modifier = Modifier.fillMaxSize(),
        constraints = listOf(
            LayoutConstraint("container1", Anchor.Width, Relation.Equal, null, null, 1.0, 320.0, 999.0),
            LayoutConstraint("container1", Anchor.Top, Relation.Equal, "parent", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("container1", Anchor.Bottom, Relation.Equal, "parent", Anchor.Bottom, 1.0, -0.0, 1000.0),
            LayoutConstraint("container1", Anchor.Trailing, Relation.Equal, "parent", Anchor.Trailing, 1.0, -0.0, 1000.0),
            LayoutConstraint("container1", Anchor.Leading, Relation.Equal, "parent", Anchor.Leading, 1.0, 0.0, 1000.0),
            LayoutConstraint("headerContainerView", Anchor.Top, Relation.Equal, "container1", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("textView", Anchor.Bottom, Relation.Equal, "container1", Anchor.Bottom, 1.0, -8.0, 1000.0),
            LayoutConstraint("textView", Anchor.Leading, Relation.Equal, "container1", Anchor.Leading, 1.0, 11.0, 1000.0),
            LayoutConstraint("headerContainerView", Anchor.Trailing, Relation.Equal, "container1", Anchor.Trailing, 1.0, -0.0, 1000.0),
            LayoutConstraint("textView", Anchor.Top, Relation.Equal, "headerContainerView", Anchor.Bottom, 1.0, 4.0, 1000.0),
            LayoutConstraint("textView", Anchor.Trailing, Relation.Equal, "container1", Anchor.Trailing, 1.0, -11.0, 1000.0),
            LayoutConstraint("headerContainerView", Anchor.Leading, Relation.Equal, "container1", Anchor.Leading, 1.0, 0.0, 1000.0),
            LayoutConstraint("container2", Anchor.Bottom, Relation.Equal, "headerContainerView", Anchor.Bottom, 1.0, -0.0, 1000.0),
            LayoutConstraint("container2", Anchor.Trailing, Relation.Equal, "headerContainerView", Anchor.Trailing, 1.0, -0.0, 1000.0),
            LayoutConstraint("container2", Anchor.Leading, Relation.Equal, "headerContainerView", Anchor.Leading, 1.0, 0.0, 1000.0),
            LayoutConstraint("titleLabel", Anchor.Leading, Relation.Equal, "headerContainerView", Anchor.Leading, 1.0, 16.0, 1000.0),
            LayoutConstraint("titleLabel", Anchor.Top, Relation.Equal, "headerContainerView", Anchor.Top, 1.0, 18.0, 1000.0),
            LayoutConstraint("titleLabel", Anchor.Bottom, Relation.Equal, "headerContainerView", Anchor.Bottom, 1.0, -13.0, 1000.0),
            LayoutConstraint("container2", Anchor.Height, Relation.Equal, null, null, 1.0, 1.0, 1000.0),
        ),
        contentViews = setOf("titleLabel"),
    ) {
        Box(modifier = Modifier.layoutId("container1"))
        Box(modifier = Modifier.layoutId("headerContainerView"))
        Text(
            text = "REFERENCE [X]",
            fontSize = 13.sp,
            modifier = Modifier.layoutId("titleLabel")
        )
        Box(modifier = Modifier.layoutId("container2"))
        Text(
            text = "Lorem ipsum dolor sit er elit lamet, consectetaur cillium adipisicing pecu, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
            fontSize = 13.sp,
            modifier = Modifier.layoutId("textView")
        )
    }
}
