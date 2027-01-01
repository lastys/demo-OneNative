package com.onenative.ri315

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewmodel.compose.viewModel
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

interface Ri315Repo {
    suspend fun fetch(): Int
}

class Ri315FakeRepo : Ri315Repo {
    override suspend fun fetch(): Int {
        delay(300)
        return 42
    }
}

class Ri315Model(private val repo: Ri315Repo) : ViewModel() {
    private val _total = MutableStateFlow(0)
    val total: StateFlow<Int> = _total.asStateFlow()

    suspend fun load() {
        _total.value = _total.value + 1
    }

    suspend fun count(): Int {
        return _total.value
    }

    suspend fun refresh() {
        _total.value = repo.fetch()
    }

    suspend fun size(): Int = repo.fetch() + 1

    fun start() {
        _total.value = _total.value + 10
    }
}

inline fun <T> tryOrNull(call: () -> T): T? = try {
    call()
} catch (e: CancellationException) {
    throw e
} catch (e: Exception) {
    null
}

@Composable
fun Ri315Screen(model: Ri315Model = viewModel { Ri315Model(Ri315FakeRepo()) }) {
    val scope = rememberCoroutineScope()
    val actionScope = rememberCoroutineScope()
    var n by remember { mutableStateOf(0) }
    var status by remember { mutableStateOf("ready") }
    val total by model.total.collectAsState()

    Column(modifier = Modifier.fillMaxSize().padding(24.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Text("total ${total}")
        Text("n ${n}")
        Text("status ${status}")
        Button(onClick = { scope.launch { model.load() } }) { Text("Load") }
        Button(onClick = { actionScope.launch { tryOrNull { model.load() } } }) { Text("Try load") }
        Button(onClick = { actionScope.launch { n = model.count() } }) { Text("Count") }
        Button(onClick = { runCatching { model.start() } }) { Text("Start") }
        Button(onClick = { actionScope.launch { status = "waiting"; delay(1500); status = "done" } }) { Text("Wait") }
        Button(onClick = { actionScope.launch { model.refresh() } }) { Text("Refresh") }
        Button(onClick = { actionScope.launch { n = tryOrNull { model.size() } ?: 7 } }) { Text("Size") }
    }
    LaunchedEffect(Unit) {
        model.refresh()
    }
}
