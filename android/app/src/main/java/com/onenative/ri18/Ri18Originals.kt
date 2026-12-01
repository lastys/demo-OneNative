package com.onenative.ri18

import android.content.Context
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.Button
import android.widget.FrameLayout
import android.widget.TextView
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.viewinterop.AndroidView
import androidx.fragment.app.Fragment
import androidx.fragment.app.FragmentActivity
import androidx.fragment.app.FragmentContainerView
import androidx.navigation.fragment.NavHostFragment
import androidx.navigation.fragment.findNavController
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.onenative.demo.R

/**
 * ri-18: the Android originals the iPhone run's converted screens are compared with (OneNative remaining-issues ticket 14). The layouts (`ri18_*.xml`) and
 * the navigation graph are the samples' (`shots/ri-18/`) with only their names prefixed; the adapters and the Fragments are the samples' Kotlin, and the
 * Activities' `onCreate` bodies are the functions below, because the demo has one Activity (the sample's `binding.x` is `findViewById(R.id.x)` here).
 */
data class Person(val name: String, val phone: String?)
data class Chat(val isSection: Boolean, val title: String, val sender: String, val preview: String)
data class Tag(val label: String)

class PersonAdapter(private val items: List<Person>, private val onClick: (Person) -> Unit) : RecyclerView.Adapter<PersonAdapter.VH>() {
    class VH(view: View) : RecyclerView.ViewHolder(view) {
        val name: TextView = view.findViewById(R.id.name)
        val phone = view.findViewById<TextView>(R.id.phone)
    }
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH {
        val v = LayoutInflater.from(parent.context).inflate(R.layout.ri18_item_person, parent, false)
        return VH(v)
    }
    override fun onBindViewHolder(holder: VH, position: Int) {
        val item = items[position]
        holder.name.text = item.name
        holder.phone.text = item.phone
        holder.itemView.setOnClickListener { onClick(item) }
    }
    override fun getItemCount() = items.size
}

class ChatAdapter(private val items: List<Chat>, private val onClick: (Chat) -> Unit) : RecyclerView.Adapter<RecyclerView.ViewHolder>() {
    class SectionVH(view: View) : RecyclerView.ViewHolder(view) {
        val title: TextView = view.findViewById(R.id.title)
    }
    class ChatVH(view: View) : RecyclerView.ViewHolder(view) {
        val sender: TextView = view.findViewById(R.id.sender)
        val preview = view.findViewById<TextView>(R.id.preview)
    }
    override fun getItemViewType(position: Int): Int = if (items[position].isSection) TYPE_SECTION else TYPE_MESSAGE
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): RecyclerView.ViewHolder = when (viewType) {
        TYPE_SECTION -> SectionVH(LayoutInflater.from(parent.context).inflate(R.layout.ri18_item_section, parent, false))
        else -> ChatVH(LayoutInflater.from(parent.context).inflate(R.layout.ri18_item_message, parent, false))
    }
    override fun onBindViewHolder(holder: RecyclerView.ViewHolder, position: Int) {
        val item = items[position]
        when (holder) {
            is SectionVH -> holder.title.text = item.title
            is ChatVH -> {
                holder.sender.text = item.sender
                holder.preview.text = item.preview
                holder.itemView.setOnClickListener { onClick(item) }
            }
        }
    }
    override fun getItemCount() = items.size
    companion object { const val TYPE_SECTION = 0; const val TYPE_MESSAGE = 1 }
}

class TagAdapter(private val items: List<Tag>, private val onClick: (Tag) -> Unit) : RecyclerView.Adapter<TagAdapter.VH>() {
    class VH(view: View) : RecyclerView.ViewHolder(view) {
        val label: TextView = view.findViewById(R.id.label)
    }
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH {
        val v = LayoutInflater.from(parent.context).inflate(R.layout.ri18_item_tag, parent, false)
        return VH(v)
    }
    override fun onBindViewHolder(holder: VH, position: Int) {
        val item = items[position]
        holder.label.text = item.label
        holder.itemView.setOnClickListener { onClick(item) }
    }
    override fun getItemCount() = items.size
}

private fun inflate(context: Context, layout: Int): View = LayoutInflater.from(context).inflate(layout, FrameLayout(context), false)

/** `PeopleActivity.onCreate` of the sample (its layout gives the list a vertical LinearLayoutManager). */
@Composable
fun Ri18People() {
    AndroidView(modifier = Modifier.fillMaxSize(), factory = { context ->
        val root = inflate(context, R.layout.ri18_activity_people)
        val status = root.findViewById<TextView>(R.id.status)
        val list = root.findViewById<RecyclerView>(R.id.people_list)
        list.layoutManager = LinearLayoutManager(context)
        list.adapter = PersonAdapter(listOf(Person("Ann Lee", "555-0100"), Person("Bo Chan", null), Person("Cy Wong", "555-0102"))) { person -> status.text = person.name }
        root
    })
}

/** `FeedActivity.onCreate` of the sample. */
@Composable
fun Ri18Feed() {
    AndroidView(modifier = Modifier.fillMaxSize(), factory = { context ->
        val root = inflate(context, R.layout.ri18_activity_feed)
        val status = root.findViewById<TextView>(R.id.status)
        val list = root.findViewById<RecyclerView>(R.id.feed_list)
        list.layoutManager = LinearLayoutManager(context)
        list.adapter = ChatAdapter(listOf(
            Chat(true, "Today", "", ""),
            Chat(false, "", "Ann Lee", "Lunch at noon?"),
            Chat(false, "", "Bo Chan", "Sent the files"),
            Chat(true, "Yesterday", "", ""),
            Chat(false, "", "Cy Wong", "See you Friday"))) { chat -> status.text = chat.sender }
        root
    })
}

/** `TagsActivity.onCreate` of the sample: the manager's orientation is set after it is built. */
@Composable
fun Ri18Tags() {
    AndroidView(modifier = Modifier.fillMaxSize(), factory = { context ->
        val root = inflate(context, R.layout.ri18_activity_tags)
        val status = root.findViewById<TextView>(R.id.status)
        val tagList = root.findViewById<RecyclerView>(R.id.tag_list)
        tagList.layoutManager = LinearLayoutManager(context).apply { orientation = LinearLayoutManager.HORIZONTAL }
        tagList.adapter = TagAdapter(listOf(Tag("Kotlin"), Tag("Swift"), Tag("Compose"), Tag("SwiftUI"), Tag("Android"), Tag("iOS"))) { tag -> status.text = tag.label }
        root
    })
}

class HomeFragment : Fragment(R.layout.ri18_fragment_home) {
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        view.findViewById<Button>(R.id.next).setOnClickListener {
            findNavController().navigate(R.id.action_home_to_detail)
        }
    }
}

class DetailFragment : Fragment(R.layout.ri18_fragment_detail) {
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        view.findViewById<Button>(R.id.back).setOnClickListener { findNavController().popBackStack() }
    }
}

/** The sample's navigation graph in a NavHostFragment (the demo's Activity is a FragmentActivity for it). */
@Composable
fun Ri18Navigation() {
    val activity = LocalContext.current as FragmentActivity
    val containerId = remember { View.generateViewId() }
    val host = remember { NavHostFragment.create(R.navigation.ri18_nav_graph) }
    DisposableEffect(Unit) {
        onDispose {
            if (!activity.supportFragmentManager.isStateSaved) activity.supportFragmentManager.beginTransaction().remove(host).commitAllowingStateLoss()
        }
    }
    AndroidView(modifier = Modifier.fillMaxSize(), factory = { context ->
        FragmentContainerView(context).also { container ->
            container.id = containerId
            // The fragment's view needs the container in the window: the transaction runs once it is attached.
            container.addOnAttachStateChangeListener(object : View.OnAttachStateChangeListener {
                override fun onViewAttachedToWindow(v: View) {
                    if (!host.isAdded) activity.supportFragmentManager.beginTransaction().replace(containerId, host).setPrimaryNavigationFragment(host).commitAllowingStateLoss()
                }
                override fun onViewDetachedFromWindow(v: View) {}
            })
        }
    })
}
