package com.onenative.ri17

import android.content.Context
import android.content.ContextWrapper
import android.view.LayoutInflater
import android.view.View
import android.widget.FrameLayout
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.sp
import androidx.compose.foundation.layout.height
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalLifecycleOwner
import androidx.compose.ui.unit.dp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.databinding.ObservableField
import androidx.lifecycle.MutableLiveData
import com.onenative.demo.R
import com.onenative.demo.databinding.Ri17ActivityProfileBinding

/**
 * ri-17: the Android originals the iPhone run's converted screens are compared with (OneNative remaining-issues ticket 13). The layouts and scenes
 * (`ri17_swipe_*.xml`, `ri17_scene_*.xml`, `ri17_activity_profile.xml`) are the sample's (`shots/ri-17/android-sample/`) with only their names prefixed;
 * `Profile` and its two handlers are the sample's `ProfileActivity` code, the handlers moved onto a ContextWrapper because the demo has one Activity.
 */
class Profile(val title: ObservableField<String> = ObservableField("Hello")) {
    val count = MutableLiveData("5")
}

/** What `ProfileActivity` is in the sample: the object `android:onClick="rename"` and `"resetCount"` are looked up on (View.DeclaredOnClickListener walks the context chain). */
class ProfileHost(base: Context, private val profile: Profile) : ContextWrapper(base) {
    fun rename(view: View) {
        profile.title.set("Renamed")
    }

    fun resetCount(view: View) {
        profile.count.value = "0"
    }
}

/** A MotionLayout screen of the sample, in the 220 dp box the iPhone host draws. */
@Composable
fun Ri17Swipe(layout: Int) {
    AndroidView(
        factory = { context -> LayoutInflater.from(context).inflate(layout, FrameLayout(context), false) },
        modifier = Modifier.fillMaxWidth().height(220.dp),
    )
}

/** The sample's data-binding screen (`ProfileActivity`): `Profile` bound as `user`, changed in place by the two buttons. */
@Composable
fun Ri17Profile() {
    val owner = LocalLifecycleOwner.current
    AndroidView(factory = { context ->
        val profile = Profile()
        val host = ProfileHost(context, profile)
        val binding = Ri17ActivityProfileBinding.inflate(LayoutInflater.from(context).cloneInContext(host))
        binding.user = profile
        binding.lifecycleOwner = owner
        binding.root
    })
}

val ri17Layouts = listOf(R.layout.ri17_swipe_decelerate, R.layout.ri17_swipe_complete, R.layout.ri17_swipe_spring)

/** The host the iPhone draws around each swipe screen: a hint line and the 220 dp white box. */
@Composable
fun Ri17Host(hint: String, content: @Composable () -> Unit) {
    androidx.compose.foundation.layout.Column(Modifier.fillMaxWidth().padding(top = 12.dp)) {
        androidx.compose.material3.Text(hint, fontSize = 13.sp, color = Color.Gray, modifier = Modifier.padding(horizontal = 16.dp, vertical = 8.dp))
        androidx.compose.foundation.layout.Box(Modifier.padding(horizontal = 16.dp).fillMaxWidth().background(Color.White).border(1.dp, Color.Gray.copy(alpha = 0.4f))) { content() }
    }
}
