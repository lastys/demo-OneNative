package com.onenative.swiftuiforms.screens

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

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun RootViewScreen() {
    val navController = rememberNavController()

    NavHost(navController = navController, startDestination = "root") {
        composable("root") {
            val scrollBehavior = TopAppBarDefaults.exitUntilCollapsedScrollBehavior()
            Scaffold(
                modifier = Modifier.nestedScroll(scrollBehavior.nestedScrollConnection),
                topBar = {
                    LargeTopAppBar(
                        title = { Text("Forms") },
                        navigationIcon = {
                        },
                        actions = {
                        },
                        expandedHeight = 104.dp,
                        scrollBehavior = scrollBehavior
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    LazyColumn(contentPadding = PaddingValues(vertical = 10.dp)) {
                        item {
                            Text("Lists".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { navController.navigate("rowsView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Rows", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("dragDropView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Drag and drop", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("outlineView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Outline", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("peopleTableView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Table", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("splitView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Split", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                        item { Spacer(modifier = Modifier.height(22.dp)) }
                        item {
                            Text("Models".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { navController.navigate("feedView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Feed", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("alertView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Alert", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("searchView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Search", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("tripsView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Trips", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("openTripsView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Open trips", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("savedItemsView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Saved items", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                        item { Spacer(modifier = Modifier.height(22.dp)) }
                        item {
                            Text("Input".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { navController.navigate("focusFormView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Focus", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("datesView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Dates", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("amountView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Amount", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("filesView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Files", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                        item { Spacer(modifier = Modifier.height(22.dp)) }
                        item {
                            Text("Layout".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { navController.navigate("gridView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Grid", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("tagsView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Tags", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("measuredView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Measured", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("inspectorView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Inspector", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("salesChartView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Chart", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                        item { Spacer(modifier = Modifier.height(22.dp)) }
                        item {
                            Text("Drawing and motion".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { navController.navigate("waveView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Shape", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("ringView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Ring", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("cardView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Card", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("zoomView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Zoom", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("bellView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Bell", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("effectsView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Effects", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("scrollPositionView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Scroll", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("pinchView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Pinch and rotate", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                        item { Spacer(modifier = Modifier.height(22.dp)) }
                        item {
                            Text("Other views".uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                        }
                        item {
                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                Column {
                                    TextButton(onClick = { navController.navigate("pictureView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Picture", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("webPageView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Web page", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("browserView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Browser", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                    TextButton(onClick = { navController.navigate("redView") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                            Text("Red controller", modifier = Modifier.weight(1f))
                                            Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        composable("rowsView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    RowsViewScreen()
                }
            }
        }
        composable("dragDropView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    DragDropViewScreen()
                }
            }
        }
        composable("outlineView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    OutlineViewScreen()
                }
            }
        }
        composable("peopleTableView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    PeopleTableViewScreen()
                }
            }
        }
        composable("splitView") {
            CompositionLocalProvider(LocalOneNativeBackLabel provides "Forms") {
                SplitViewScreen()
            }
        }
        composable("feedView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    FeedViewScreen()
                }
            }
        }
        composable("alertView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    AlertViewScreen()
                }
            }
        }
        composable("searchView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    SearchViewScreen()
                }
            }
        }
        composable("tripsView") {
            CompositionLocalProvider(LocalOneNativeBackLabel provides "Forms") {
                TripsViewScreen()
            }
        }
        composable("openTripsView") {
            CompositionLocalProvider(LocalOneNativeBackLabel provides "Forms") {
                OpenTripsViewScreen()
            }
        }
        composable("savedItemsView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    SavedItemsViewScreen()
                }
            }
        }
        composable("focusFormView") {
            CompositionLocalProvider(LocalOneNativeBackLabel provides "Forms") {
                FocusFormViewScreen()
            }
        }
        composable("datesView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    DatesViewScreen()
                }
            }
        }
        composable("amountView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    AmountViewScreen()
                }
            }
        }
        composable("filesView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    FilesViewScreen()
                }
            }
        }
        composable("gridView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    GridViewScreen()
                }
            }
        }
        composable("tagsView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    TagsViewScreen()
                }
            }
        }
        composable("measuredView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    MeasuredViewScreen()
                }
            }
        }
        composable("inspectorView") {
            CompositionLocalProvider(LocalOneNativeBackLabel provides "Forms") {
                InspectorViewScreen()
            }
        }
        composable("salesChartView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    SalesChartViewScreen()
                }
            }
        }
        composable("waveView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    WaveViewScreen()
                }
            }
        }
        composable("ringView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    RingViewScreen()
                }
            }
        }
        composable("cardView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    CardViewScreen()
                }
            }
        }
        composable("zoomView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    ZoomViewScreen()
                }
            }
        }
        composable("bellView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    BellViewScreen()
                }
            }
        }
        composable("effectsView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    EffectsViewScreen()
                }
            }
        }
        composable("scrollPositionView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    ScrollPositionViewScreen()
                }
            }
        }
        composable("pinchView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    PinchViewScreen()
                }
            }
        }
        composable("pictureView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    PictureViewScreen()
                }
            }
        }
        composable("webPageView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    WebPageViewScreen()
                }
            }
        }
        composable("browserView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    BrowserViewScreen()
                }
            }
        }
        composable("redView") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text("") },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text("Forms")
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    RedViewScreen()
                }
            }
        }
    }
}
