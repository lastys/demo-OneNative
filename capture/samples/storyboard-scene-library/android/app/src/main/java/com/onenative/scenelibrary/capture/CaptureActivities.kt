package com.onenative.scenelibrary.capture

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import com.onenative.scenelibrary.screens.AboutViewControllerScreen
import com.onenative.scenelibrary.screens.BadgeViewScreen
import com.onenative.scenelibrary.screens.DetailViewControllerScreen
import com.onenative.scenelibrary.screens.LibraryNavScreen
import com.onenative.scenelibrary.screens.ListViewControllerScreen
import com.onenative.scenelibrary.ui.theme.SceneLibraryTheme

// ri-50 capture harness (not OneNative output): one activity per captured screen, each showing a converted composable as MainActivity would
// (edge to edge, the app's theme). Flow is the storyboard's NavHost; the capture taps "Open detail" in it to follow the show segue.
abstract class CaptureActivity : ComponentActivity() {
    @Composable abstract fun Screen()
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent { SceneLibraryTheme { Screen() } }
    }
}

class FlowActivity : CaptureActivity() { @Composable override fun Screen() = LibraryNavScreen() }
class ListActivity : CaptureActivity() { @Composable override fun Screen() = ListViewControllerScreen() }
class DetailActivity : CaptureActivity() { @Composable override fun Screen() = DetailViewControllerScreen() }
class AboutActivity : CaptureActivity() { @Composable override fun Screen() = AboutViewControllerScreen() }
// The XIB's view at its XIB size (240 x 80), 20 from the top-left corner of the window: the iOS app hosts it the same way.
class BadgeActivity : CaptureActivity() {
    @Composable override fun Screen() = Box(Modifier.fillMaxSize()) { Box(Modifier.padding(start = 20.dp, top = 120.dp).size(240.dp, 80.dp)) { BadgeViewScreen() } }
}
