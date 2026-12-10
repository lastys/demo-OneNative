package com.onenative.ri24

import android.content.Context
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.Button
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.room.Database
import androidx.room.Room
import androidx.room.RoomDatabase

/**
 * ri-24: the Android original the iPhone run's converted Swift is compared with (OneNative remaining-issues ticket 22). `Memo.kt`, `MemoDao.kt` and
 * `MemoViewModel.kt` are the sample's files, unchanged (`shots/ri-24/android-sample-src/`); this file is written for the run: the database that holds the
 * entity (the sample's app had one too; OneNative turns it into `AppDatabase`, a SwiftData container) and a screen with what the iPhone's "Memos" shows.
 * The sample's static App Shortcut belongs to its own app's launcher icon, so it is not part of the Android demo app.
 */
@Database(entities = [Memo::class], version = 1, exportSchema = false)
abstract class Ri24Database : RoomDatabase() {
    abstract fun memoDao(): MemoDao

    companion object {
        @Volatile private var instance: Ri24Database? = null
        fun get(context: Context): Ri24Database =
            instance ?: synchronized(this) {
                instance ?: Room.databaseBuilder(context.applicationContext, Ri24Database::class.java, "ri24-memos").build().also { instance = it }
            }
    }
}

@Composable
fun Ri24Memos() {
    val dao = Ri24Database.get(LocalContext.current).memoDao()
    val model: MemoViewModel = viewModel(factory = object : ViewModelProvider.Factory {
        @Suppress("UNCHECKED_CAST")
        override fun <T : ViewModel> create(modelClass: Class<T>): T = MemoViewModel(dao) as T
    })
    val memos by dao.all().collectAsState(initial = emptyList())
    val pinnedCount by model.pinnedCount.collectAsState()
    var draft by remember { mutableStateOf("") }

    Column(Modifier.fillMaxSize().padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
        OutlinedTextField(value = draft, onValueChange = { draft = it }, label = { Text("Title") }, modifier = Modifier.fillMaxWidth())
        Button(onClick = { model.add(draft); draft = "" }, enabled = draft.isNotEmpty()) { Text("Add") }
        Text("Memos: ${memos.size}    Pinned: ${memos.count { it.pinned }} (the ViewModel's count: $pinnedCount)")
        HorizontalDivider()
        LazyColumn(Modifier.fillMaxWidth()) {
            items(memos, key = { it.id }) { memo ->
                Row(Modifier.fillMaxWidth().padding(vertical = 4.dp), verticalAlignment = Alignment.CenterVertically) {
                    Text(if (memo.pinned) "📌 ${memo.title}" else memo.title)
                    Spacer(Modifier.weight(1f))
                    TextButton(onClick = { model.togglePin(memo) }) { Text(if (memo.pinned) "Unpin" else "Pin") }
                    Spacer(Modifier.width(4.dp))
                    TextButton(onClick = { model.remove(memo) }) { Text("Delete") }
                }
            }
        }
    }
}
