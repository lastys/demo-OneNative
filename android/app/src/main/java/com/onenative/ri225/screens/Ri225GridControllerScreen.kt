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
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.items
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.height
import androidx.compose.ui.unit.dp
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension
import androidx.compose.material3.Text
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue


@Composable fun Ri225GridControllerScreen() {
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val collectionView = createRef()
        LazyVerticalGrid(columns = GridCells.Fixed(2), modifier = Modifier.constrainAs(collectionView) {
            top.linkTo(parent.top)
            start.linkTo(parent.start)
            end.linkTo(parent.end)
            bottom.linkTo(parent.bottom)
            width = Dimension.fillToConstraints
            height = Dimension.fillToConstraints
        }, verticalArrangement = Arrangement.spacedBy(0.dp), horizontalArrangement = Arrangement.spacedBy(0.dp)) {
            items(listOf<List<String>>(listOf("One"), listOf("Two"), listOf("Three"), listOf("Four"), listOf("Five"))) { row ->
                Box(modifier = Modifier.height(80.dp)) {
                    Ri225GridControllerListCellRowScreen(textText = row[0])
                }
            }
        }
    }
}


@Composable private fun Ri225GridControllerListCellRowScreen(textText: String = "") {
    ConstraintLayout(modifier = Modifier.fillMaxWidth()) {
        val text = createRef()
        Text(
            text = textText,
            modifier = Modifier.constrainAs(text) {
            start.linkTo(parent.start, margin = 16.dp)
            end.linkTo(parent.end, margin = 16.dp)
            centerVerticallyTo(parent)
            width = Dimension.fillToConstraints
        }
        )
    }
}
