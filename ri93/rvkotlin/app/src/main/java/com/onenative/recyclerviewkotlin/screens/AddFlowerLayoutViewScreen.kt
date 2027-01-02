package com.onenative.recyclerviewkotlin.screens

import androidx.compose.foundation.Image
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.*
import androidx.compose.foundation.lazy.grid.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.horizontalScroll
import androidx.compose.material3.*
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material.icons.outlined.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.Alignment
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.draw.scale
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.KeyboardCapitalization
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalUriHandler
import androidx.compose.ui.semantics.*
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.material3.pulltorefresh.PullToRefreshBox
import kotlinx.coroutines.launch
import android.content.Intent
import android.content.Context
import android.net.Uri
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.rememberNavController
import androidx.navigation.compose.currentBackStackEntryAsState
import androidx.compose.ui.input.nestedscroll.nestedScroll
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.AnimatedContent
import androidx.compose.animation.ExperimentalSharedTransitionApi
import androidx.compose.animation.SharedTransitionLayout
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.SharedTransitionScope
import androidx.compose.animation.AnimatedVisibilityScope
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.foundation.gestures.snapping.rememberSnapFlingBehavior
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.layout.onGloballyPositioned

@Composable
fun AddFlowerLayoutViewScreen() {
    var add_flower_name by remember { mutableStateOf("") }
    var add_flower_description by remember { mutableStateOf("") }

    Box(modifier = Modifier.fillMaxSize().safeDrawingPadding(), contentAlignment = Alignment.TopCenter) {
        Column(verticalArrangement = Arrangement.spacedBy(0.dp), horizontalAlignment = Alignment.Start, modifier = Modifier.fillMaxSize().padding(end = (16).dp).padding(start = (16).dp)) {
            Text("Add Flower", style = androidx.compose.ui.text.TextStyle(fontSize = 34.sp), color = Color(0xFF000000).opacity(0.541), textAlign = TextAlign.Center, modifier = Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally).padding(bottom = (16).dp).padding(top = (16).dp).padding(bottom = (1).dp).padding(top = (3.5).dp))
            Column(verticalArrangement = Arrangement.spacedBy(0.dp), horizontalAlignment = Alignment.Start, modifier = Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally).fillMaxWidth().padding(bottom = (16).dp).padding(top = (16).dp)) {
                Box {
                    OutlinedTextField(value = add_flower_name, onValueChange = { add_flower_name = it }, label = { Text("Flower Name") }, colors = OutlinedTextFieldDefaults.colors(unfocusedBorderColor = Color.Transparent, focusedBorderColor = Color.Transparent), modifier = Modifier.background(Color(0xFF8E8E93).copy(alpha = 0.12f), RoundedCornerShape((4).dp)).heightIn(min = (62).dp).padding((12).dp).fillMaxWidth().semantics { contentDescription = "Flower Name" })
                    Box(modifier = Modifier.matchParentSize(), contentAlignment = Alignment.BottomCenter) {
                        Box(modifier = Modifier.height((1).dp).fillMaxSize().clip(RectangleShape).background(MaterialTheme.colorScheme.onSurfaceVariant))
                    }
                }
            }
            Column(verticalArrangement = Arrangement.spacedBy(0.dp), horizontalAlignment = Alignment.Start, modifier = Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally).fillMaxWidth().padding(bottom = (16).dp).padding(top = (16).dp)) {
                Box {
                    OutlinedTextField(value = add_flower_description, onValueChange = { add_flower_description = it }, label = { Text("Flower Description") }, colors = OutlinedTextFieldDefaults.colors(unfocusedBorderColor = Color.Transparent, focusedBorderColor = Color.Transparent), modifier = Modifier.background(Color(0xFF8E8E93).copy(alpha = 0.12f), RoundedCornerShape((4).dp)).heightIn(min = (62).dp).padding((12).dp).fillMaxWidth().semantics { contentDescription = "Flower Description" })
                    Box(modifier = Modifier.matchParentSize(), contentAlignment = Alignment.BottomCenter) {
                        Box(modifier = Modifier.height((1).dp).fillMaxSize().clip(RectangleShape).background(MaterialTheme.colorScheme.onSurfaceVariant))
                    }
                }
            }
            FilledTonalButton(onClick = { }, modifier = Modifier.fillMaxWidth().width((240).dp)) {
                Text("Done")
            }
        }
    }
}
