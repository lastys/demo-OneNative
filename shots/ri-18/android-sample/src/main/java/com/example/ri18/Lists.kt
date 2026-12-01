package com.example.ri18

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView

data class Person(val name: String, val phone: String?)
data class Chat(val isSection: Boolean, val title: String, val sender: String, val preview: String)
data class Tag(val label: String)

class PersonAdapter(private val items: List<Person>, private val onClick: (Person) -> Unit) : RecyclerView.Adapter<PersonAdapter.VH>() {
    class VH(view: View) : RecyclerView.ViewHolder(view) {
        val name: TextView = view.findViewById(R.id.name)
        val phone = view.findViewById<TextView>(R.id.phone)
    }
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): VH {
        val v = LayoutInflater.from(parent.context).inflate(R.layout.item_person, parent, false)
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
        TYPE_SECTION -> SectionVH(LayoutInflater.from(parent.context).inflate(R.layout.item_section, parent, false))
        else -> ChatVH(LayoutInflater.from(parent.context).inflate(R.layout.item_message, parent, false))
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
        val v = LayoutInflater.from(parent.context).inflate(R.layout.item_tag, parent, false)
        return VH(v)
    }
    override fun onBindViewHolder(holder: VH, position: Int) {
        val item = items[position]
        holder.label.text = item.label
        holder.itemView.setOnClickListener { onClick(item) }
    }
    override fun getItemCount() = items.size
}

class PeopleActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_people)
        binding.peopleList.adapter = PersonAdapter(listOf(Person("Ann Lee", "555-0100"), Person("Bo Chan", null), Person("Cy Wong", "555-0102"))) { person -> binding.status.text = person.name }
    }
}

class FeedActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_feed)
        binding.feedList.adapter = ChatAdapter(listOf(
            Chat(true, "Today", "", ""),
            Chat(false, "", "Ann Lee", "Lunch at noon?"),
            Chat(false, "", "Bo Chan", "Sent the files"),
            Chat(true, "Yesterday", "", ""),
            Chat(false, "", "Cy Wong", "See you Friday"))) { chat -> binding.status.text = chat.sender }
    }
}

class TagsActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_tags)
        binding.tagList.layoutManager = LinearLayoutManager(this).apply { orientation = LinearLayoutManager.HORIZONTAL }
        binding.tagList.adapter = TagAdapter(listOf(Tag("Kotlin"), Tag("Swift"), Tag("Compose"), Tag("SwiftUI"), Tag("Android"), Tag("iOS"))) { tag -> binding.status.text = tag.label }
    }
}
