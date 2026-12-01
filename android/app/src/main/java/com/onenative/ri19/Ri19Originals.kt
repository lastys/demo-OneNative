package com.onenative.ri19

import android.view.LayoutInflater
import android.view.View
import android.widget.Button
import android.widget.EditText
import android.widget.TextView
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.viewinterop.AndroidView
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import com.onenative.demo.R
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

/**
 * ri-19: the Android original the iPhone run's converted screen is compared with (OneNative remaining-issues ticket 15). The layout (`ri19_activity_actions.xml`) is the
 * sample's (`shots/ri-19/`) without its `android:onClick` attributes (the demo has one Activity, so the handlers are set here); the ViewModel and the handler bodies are the
 * sample's Kotlin, with `binding.x` read through `findViewById` and `this` as the demo Activity.
 */
class ActionsViewModel : ViewModel() {
    private val _message = MutableStateFlow("")
    val message: StateFlow<String> = _message.asStateFlow()

    fun record(name: String) {
        _message.value = "Recorded " + name
    }
}

@Composable
fun Ri19Actions() {
    AndroidView(modifier = Modifier.fillMaxSize(), factory = { context ->
        val activity = context as ComponentActivity
        val root = LayoutInflater.from(context).inflate(R.layout.ri19_activity_actions, null)
        val status = root.findViewById<TextView>(R.id.status)
        val nameField = root.findViewById<EditText>(R.id.name)
        val viewModel = ViewModelProvider(activity)[ActionsViewModel::class.java]

        root.findViewById<Button>(R.id.greet).setOnClickListener { _: View ->
            val name = nameField.text.toString()
            var nickname: String? = null
            if (name.isNotEmpty()) {
                nickname = name
            }
            viewModel.record(name)
            status.text = "Hi " + (nickname ?: "stranger")
        }
        root.findViewById<Button>(R.id.time).setOnClickListener { _: View ->
            var seconds = 3600L
            seconds += 90L
            if (seconds > 3600L) {
                status.text = "Over an hour: " + seconds
            } else {
                status.text = "An hour or less"
            }
        }
        root.findViewById<Button>(R.id.price).setOnClickListener { _: View ->
            var price = 2.5
            price *= 4
            price += 1.5
            if (price > 10.0) {
                status.text = "Over ten"
            } else {
                status.text = "Ten or less"
            }
        }
        root.findViewById<Button>(R.id.toasts).setOnClickListener { _: View ->
            Toast.makeText(activity, "First", Toast.LENGTH_SHORT).show()
            Toast.makeText(activity, "Second", Toast.LENGTH_SHORT).show()
            Toast.makeText(activity, "Third", Toast.LENGTH_SHORT).show()
            status.text = "Three toasts queued"
        }
        root
    })
}
