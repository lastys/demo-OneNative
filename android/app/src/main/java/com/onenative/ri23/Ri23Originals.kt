package com.onenative.ri23

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.TextView
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.viewinterop.AndroidView
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.onenative.demo.R

/**
 * ri-23: the Android original the iPhone run's converted screen is compared with (OneNative remaining-issues ticket 19): Google's RecyclerViewSimple
 * (android/views-widgets-samples, Apache License 2.0; the sample's files are in `shots/ri-23/android-sample-src/`). The layouts (`ri23_*.xml`) and the string-array are
 * the sample's with only their names prefixed; `FlowerAdapter` is the sample's Kotlin; `MainActivity.onCreate` is the function below, because the demo has one Activity.
 */
class FlowerAdapter(val flowerList: Array<String>) : RecyclerView.Adapter<FlowerAdapter.FlowerViewHolder>() {

    class FlowerViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
        private val flowerTextView: TextView = itemView.findViewById(R.id.ri23_flower_text)

        fun bind(word: String) {
            flowerTextView.text = word
        }
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): FlowerViewHolder {
        val view = LayoutInflater.from(parent.context).inflate(R.layout.ri23_flower_item, parent, false)
        return FlowerViewHolder(view)
    }

    override fun getItemCount(): Int = flowerList.size

    override fun onBindViewHolder(holder: FlowerViewHolder, position: Int) {
        holder.bind(flowerList[position])
    }
}

/** `MainActivity.onCreate` of the sample: the names of `R.array.flower_array` in a RecyclerView (the layout gives it a vertical LinearLayoutManager). */
@Composable
fun Ri23RecyclerViewSimple() {
    AndroidView(modifier = Modifier.fillMaxSize(), factory = { context ->
        val root = LayoutInflater.from(context).inflate(R.layout.ri23_activity_main, FrameLayout(context), false)
        val flowerList = context.resources.getStringArray(R.array.ri23_flower_array)
        val recyclerView = root.findViewById<RecyclerView>(R.id.ri23_recycler_view)
        recyclerView.layoutManager = LinearLayoutManager(context)
        recyclerView.adapter = FlowerAdapter(flowerList)
        root
    })
}
