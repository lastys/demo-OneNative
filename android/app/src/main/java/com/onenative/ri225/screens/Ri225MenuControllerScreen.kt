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
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Scaffold
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension



@OptIn(ExperimentalMaterial3Api::class) @Composable fun Ri225MenuControllerScreen(onNavigate: (String) -> Unit = {}) {
    fun performSegue_code_Ri225GridController() { onNavigate("Ri225GridController") }
    fun performSegue_code_Ri225PagesController() { onNavigate("Ri225PagesController") }
    fun performSegue_code_Ri225SearchController() { onNavigate("Ri225SearchController") }
    fun tableViewDidSelectRow(selectedItem: String, selectedRow: Long) {
        if (selectedRow == 0L) {
            onNavigate("Ri225SearchController")
        } else if (selectedRow == 1L) {
            onNavigate("Ri225PagesController")
        } else {
            onNavigate("Ri225GridController")
        }
    }
    Scaffold(topBar = {
        TopAppBar(
            title = { Text("ri-225") },
        )
    }) { padding ->
        ConstraintLayout(modifier = Modifier.fillMaxSize().padding(padding)) {
        val tableView = createRef()
        LazyColumn(modifier = Modifier.constrainAs(tableView) {
            top.linkTo(parent.top)
            start.linkTo(parent.start)
            end.linkTo(parent.end)
            bottom.linkTo(parent.bottom)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        }) {
            itemsIndexed(listOf<String>("Fruit", "Pages", "Grid")) { index, item ->
                Text(item, modifier = Modifier.fillMaxWidth().clickable { tableViewDidSelectRow(item, index.toLong()) }.padding(horizontal = 16.dp, vertical = 12.dp))
            }
        }
    }
    }
}
