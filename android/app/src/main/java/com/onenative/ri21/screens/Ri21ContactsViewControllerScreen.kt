package com.onenative.ri21.screens

import com.onenative.ri21.support.*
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
import androidx.compose.foundation.layout.Box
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
import androidx.compose.ui.unit.sp
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue



@OptIn(ExperimentalMaterial3Api::class) @Composable fun Ri21ContactsViewControllerScreen(onNavigate: (String) -> Unit = {}) {
    fun prepare_showContact(selectedNameLabel: String): String {
        var arg_contactName = ""
        arg_contactName = selectedNameLabel
        return "Ri21DetailViewController" + "?contactName=" + "_" + android.net.Uri.encode(arg_contactName)
    }
    Scaffold(topBar = {
        TopAppBar(
            title = { Text("Contacts") },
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
            itemsIndexed(listOf<List<String>>(listOf("Ada Lovelace", "Analyst"), listOf("Grace Hopper", "Admiral"), listOf("Alan Turing", "Mathematician"))) { index, row ->
                Box(modifier = Modifier.fillMaxWidth().clickable { onNavigate(prepare_showContact(row[0])) }) {
                Ri21ContactCellRowScreen(nameLabelText = row[0], roleLabelText = row[1])
                }
            }
        }
    }
    }
}


@Composable private fun Ri21ContactCellRowScreen(nameLabelText: String = "Name", roleLabelText: String = "Role") {
    ConstraintLayout(modifier = Modifier.fillMaxWidth()) {
        val (nameLabel, roleLabel) = createRefs()
        Text(
            text = nameLabelText,
            fontSize = 18.sp,
            fontWeight = FontWeight.Bold,
            modifier = Modifier.constrainAs(nameLabel) {
            top.linkTo(parent.top, margin = 10.dp)
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 8.dp)
            width = Dimension.fillToConstraints
        }
        )
        Text(
            text = roleLabelText,
            fontSize = 15.sp,
            modifier = Modifier.constrainAs(roleLabel) {
            top.linkTo(nameLabel.bottom, margin = 4.dp)
            start.linkTo(parent.start, margin = 20.dp)
            end.linkTo(parent.end, margin = 8.dp)
            width = Dimension.fillToConstraints
        }
        )
    }
}
