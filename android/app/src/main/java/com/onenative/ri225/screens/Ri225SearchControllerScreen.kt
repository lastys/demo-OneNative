package com.onenative.ri225.screens

import com.onenative.ri225.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Text
import androidx.compose.ui.unit.dp
import androidx.compose.foundation.layout.Column
import androidx.compose.material3.TextField
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Scaffold
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension



@OptIn(ExperimentalMaterial3Api::class) @Composable fun Ri225SearchControllerScreen(onNavigate: (String) -> Unit = {}) {
    var tableViewQuery by remember { mutableStateOf("") }
    fun performSegue_code_Ri225DetailController() { onNavigate("Ri225DetailController") }
    fun tableViewDidSelectRow(selectedItem: String, selectedRow: Long) {
        val made_detail_name = selectedItem
        onNavigate("Ri225DetailController" + "?name=" + "_" + android.net.Uri.encode(made_detail_name))
    }
    Scaffold(topBar = {
        TopAppBar(
            title = { Text("Fruit") },
        )
    }) { padding ->
        ConstraintLayout(modifier = Modifier.fillMaxSize().padding(padding)) {
        val tableView = createRef()
        Column(modifier = Modifier.constrainAs(tableView) {
            top.linkTo(parent.top)
            bottom.linkTo(parent.bottom)
            start.linkTo(parent.start)
            end.linkTo(parent.end)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        }) {
        TextField(value = tableViewQuery, onValueChange = { tableViewQuery = it }, placeholder = { Text("Search") }, singleLine = true, modifier = Modifier.fillMaxWidth())
        LazyColumn(modifier = Modifier.weight(1f)) {
            itemsIndexed(listOf<String>("Apple", "Banana", "Cherry", "Grape").filter { it.contains(tableViewQuery, ignoreCase = true) }) { index, item ->
                Text(item, modifier = Modifier.fillMaxWidth().clickable { tableViewDidSelectRow(item, index.toLong()) }.padding(horizontal = 16.dp, vertical = 12.dp))
            }
        }
        }
    }
    }
}
