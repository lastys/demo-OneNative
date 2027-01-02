package com.onenative.countriesswiftui.screens

import com.onenative.countriesswiftui.R
import androidx.compose.ui.res.stringResource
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

val DBModel_Currency.title: String
    get() = name + (symbol?.let {" " + it} ?: "")

data class CountryDetails_Routing(val detailsSheet: Boolean = false)

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun CountryDetailsScreen(country: DBModel_Country, details: Loadable<DBModel_CountryDetails> = Loadable.notRequested) {
    val navController = rememberNavController()
    val locale = androidx.compose.ui.platform.LocalConfiguration.current.locales[0]
    var details by remember { mutableStateOf(details) }
    var routingState by remember { mutableStateOf(CountryDetails_Routing()) }
    val inspection = remember { Inspection<Unit>() }
    val injected = LocalInjected.current
    fun routingBindingGetter(): Binding<CountryDetails_Routing> {
        return Binding(get = { routingState }, set = { routingState = it }).dispatched(to = injected.appState, WritableKeyPath({ it.routing.countryDetails }, { root, value -> root.copy(routing = root.routing.copy(countryDetails = value)) }))
    }
    val routingBinding: Binding<CountryDetails_Routing> by OneNativeComputed(::routingBindingGetter)
    fun loadCountryDetails(forceReload: Boolean) {
        Binding(get = { details }, set = { details = it }).load {
            injected.interactors.countries
                .loadCountryDetails(country = country, forceReload = forceReload)
        }
    }
    fun showCountryDetailsSheet() {
        injected.appState[WritableKeyPath({ it.routing.countryDetails.detailsSheet }, { root, value -> root.copy(routing = root.routing.copy(countryDetails = root.routing.countryDetails.copy(detailsSheet = value))) })] = true
    }
    fun routingUpdateGetter(): kotlinx.coroutines.flow.Flow<CountryDetails_Routing> {
        return injected.appState.updates({ it.routing.countryDetails })
    }
    val routingUpdate: kotlinx.coroutines.flow.Flow<CountryDetails_Routing> by OneNativeComputed(::routingUpdateGetter)

    var selectedCountry by remember { mutableStateOf<DBModel_Country?>(null) }
    NavHost(navController = navController, startDestination = "root") {
        composable("root") {
            val backDispatcher = androidx.activity.compose.LocalOnBackPressedDispatcherOwner.current?.onBackPressedDispatcher
            Scaffold(
                topBar = {
                    CenterAlignedTopAppBar(
                        title = { Text(country.name(locale = locale)) },
                        navigationIcon = {
                            TextButton(onClick = { backDispatcher?.onBackPressed() }, contentPadding = PaddingValues(horizontal = 8.dp)) {
                                Icon(imageVector = Icons.Default.KeyboardArrowLeft, contentDescription = null)
                                Text(LocalOneNativeBackLabel.current)
                            }
                        },
                        actions = {
                        }
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    Box(contentAlignment = Alignment.Center) {
                        when (val switched = details) {
                            Loadable.notRequested -> {
                                Text(stringResource(R.string.str))
                                LaunchedEffect(Unit) {
                                    loadCountryDetails(forceReload = false)
                                }
                            }
                            is Loadable.isLoading -> {
                                Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                    CircularProgressIndicator()
                                    TextButton(onClick = {
                details.cancelLoading()
            }) {
                                        Text(stringResource(R.string.cancel_loading))
                                    }
                                }
                            }
                            is Loadable.loaded -> {
                                val countryDetails = switched.loadedValue
                                Box(modifier = Modifier.fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                                    LazyColumn(contentPadding = PaddingValues(vertical = 10.dp)) {
                                        item {
                                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                                Column {
                                                    if (country.flag != null) {
                                                        val url = country.flag!!
                                                        Box(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 14.dp)) {
                                                            Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                                                Spacer(modifier = Modifier.weight(1f))
                                                                Box(modifier = Modifier.size(width = (120).dp, height = (80).dp).clickable { showCountryDetailsSheet()
                 }) {
                                                                    ImageViewScreen(imageURL = url)
                                                                }
                                                                Spacer(modifier = Modifier.weight(1f))
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        item { Spacer(modifier = Modifier.height(22.dp)) }
                                        item {
                                            Text(stringResource(R.string.basic_info).uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                                        }
                                        item {
                                            Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                                Column {
                                                    Box(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 14.dp)) {
                                                        DetailRowScreen(leftLabel = country.alpha3Code, rightLabel = "Code")
                                                    }
                                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                                    Box(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 14.dp)) {
                                                        DetailRowScreen(leftLabel = "${oneNativeGrouped(country.population)}", rightLabel = "Population")
                                                    }
                                                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                                    Box(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 14.dp)) {
                                                        DetailRowScreen(leftLabel = "${countryDetails.capital}", rightLabel = "Capital")
                                                    }
                                                }
                                            }
                                        }
                                        if (countryDetails.currencies.count() > 0) {
                                            item { Spacer(modifier = Modifier.height(22.dp)) }
                                            item {
                                                Text(stringResource(R.string.currencies).uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                                            }
                                            item {
                                                Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                                    Column {
                                                        for ((currencyIndex, currency) in (countryDetails.currencies).withIndex()) {
                                                            if (currencyIndex > 0) HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                                            Box(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 14.dp)) {
                                                                DetailRowScreen(leftLabel = currency.title, rightLabel = currency.code)
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        if (countryDetails.neighbors != null) {
                                            val neighbors = countryDetails.neighbors!!
                                            if (neighbors.count()  > 0) {
                                                item { Spacer(modifier = Modifier.height(22.dp)) }
                                                item {
                                                    Text(stringResource(R.string.neighboring_countries).uppercase(), style = MaterialTheme.typography.labelMedium.copy(fontSize = 12.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 1.sp), color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(start = 24.dp, end = 24.dp, top = 22.dp, bottom = 8.dp))
                                                }
                                                item {
                                                    Surface(modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp), shape = RoundedCornerShape(18.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 1.dp) {
                                                        Column {
                                                            for ((countryIndex, country) in (neighbors).withIndex()) {
                                                                if (countryIndex > 0) HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                                                                TextButton(onClick = { selectedCountry = country; navController.navigate("countryDetails") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                                                    Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                                                        Box(contentAlignment = Alignment.CenterStart, modifier = Modifier.weight(1f)) {
                                                                            DetailRowScreen(leftLabel = country.name(locale = locale), rightLabel = "")
                                                                        }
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
                                    if (routingBinding.wrappedValue.detailsSheet) {
                                        ModalBottomSheet(onDismissRequest = { routingBinding.wrappedValue = routingBinding.wrappedValue.copy(detailsSheet = false) }, sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true)) {
                                            Column(modifier = Modifier.consumeWindowInsets(WindowInsets.statusBars)) {
                                                CompositionLocalProvider(LocalInjected provides injected) {
                                                    ModalFlagViewScreen(country = country, isDisplayed = routingBinding.wrappedValue.detailsSheet, onIsDisplayedChange = { routingBinding.wrappedValue = routingBinding.wrappedValue.copy(detailsSheet = it) })
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            is Loadable.failed -> {
                                val error = switched.failedValue
                                ErrorViewScreen(error = error, retryAction = { loadCountryDetails(forceReload = true) })
                            }
                        }
                    }
                    LaunchedEffect(inspection.notice) {
                        inspection.notice.collect { inspection.visit(Unit, it) }
                    }
                    LaunchedEffect(routingUpdate) {
                        routingUpdate.collect { routingState = it }
                    }
                }
            }
        }
        composable("countryDetails") {
            CountryDetailsScreen(country = selectedCountry!!)
        }
    }
}
