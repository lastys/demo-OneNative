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
import androidx.compose.material3.MaterialTheme
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.compose.ui.layout.layoutId


@Composable fun TextSizeChangeExampleViewControllerScreen() {
    AutoLayoutContainer(
        modifier = Modifier.fillMaxSize(),
        constraints = listOf(
            LayoutConstraint("textSizeChangeExampleLabel", Anchor.Trailing, Relation.LessOrEqual, "parent", Anchor.Trailing, 1.0, -17.0, 1000.0),
            LayoutConstraint("textSizeChangeExampleLabel", Anchor.Bottom, Relation.LessOrEqual, "parent", Anchor.Bottom, 1.0, -11.0, 1000.0),
            LayoutConstraint("textSizeChangeExampleLabel", Anchor.Top, Relation.GreaterOrEqual, "parent", Anchor.Top, 1.0, 0.0, 1000.0),
            LayoutConstraint("textSizeChangeExampleLabel", Anchor.CenterX, Relation.Equal, "parent", Anchor.CenterX, 1.0, 0.0, 1000.0),
            LayoutConstraint("textSizeChangeExampleLabel", Anchor.CenterY, Relation.Equal, "parent", Anchor.CenterY, 1.0, 0.0, 1000.0),
            LayoutConstraint("textSizeChangeExampleLabel", Anchor.Leading, Relation.GreaterOrEqual, "parent", Anchor.Leading, 1.0, 17.0, 1000.0),
        ),
        contentViews = setOf("textSizeChangeExampleLabel"),
    ) {
        Text(
            text = "",
            style = MaterialTheme.typography.bodyLarge,
            modifier = Modifier.layoutId("textSizeChangeExampleLabel")
        )
    }
}
