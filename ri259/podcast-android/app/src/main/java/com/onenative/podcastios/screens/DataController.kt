package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class DataController(completion: () -> Unit) {
    lateinit var persistentContainer: NSPersistentContainer
    init {
        persistentContainer = NSPersistentContainer(name = "DataModel")
        persistentContainer.loadPersistentStores() { _, error ->
            run {
                val error = error
                if (error != null) {
                    fatalError("Failed to load Core Data stack: ${error}")
                }
            }
            completion()
        }
    }
    val managedObjectContext: NSManagedObjectContext
        get() = persistentContainer.viewContext
}

