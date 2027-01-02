package com.onenative.countriesswiftui.screens

import com.onenative.countriesswiftui.R
import androidx.compose.ui.res.stringResource
import kotlinx.coroutines.flow.map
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
import androidx.navigation.toRoute
import kotlinx.serialization.Serializable

data class CountriesList_Routing(val countryCode: String? = null)

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun CountriesListScreen(state: Loadable<Unit> = Loadable.notRequested) {
    val navController = rememberNavController()
    val navigationPath = OneNativeNavigationPath(navController, navController.currentBackStack.collectAsState().value.size)
    var countries: List<DBModel_Country> by remember { mutableStateOf(listOf()) }
    var countriesState by remember { mutableStateOf(state) }
    var canRequestPushPermission by remember { mutableStateOf(false) }
    var searchText by remember { mutableStateOf("") }
    var routingState by remember { mutableStateOf(CountriesList_Routing()) }
    val locale = androidx.compose.ui.platform.LocalConfiguration.current.locales[0]
    val localeContainer = CountriesList_LocaleReader.Container()
    val inspection = remember { Inspection<Unit>() }
    val injected = LocalInjected.current
    fun routingBindingGetter(): Binding<CountriesList_Routing> {
        return Binding(get = { routingState }, set = { routingState = it }).dispatched(to = injected.appState, WritableKeyPath({ it.routing.countriesList }, { root, value -> root.copy(routing = root.routing.copy(countriesList = value)) }))
    }
    val routingBinding: Binding<CountriesList_Routing> by OneNativeComputed(::routingBindingGetter)
    fun loadCountriesList(forceReload: Boolean) {
        if (!(forceReload || countries.isEmpty())) { return }
        Binding(get = { countriesState }, set = { countriesState = it }).load {
            injected.interactors.countries
                .refreshCountriesList()
        }
    }
    fun requestPushPermission() {
        injected.interactors.userPermissions
        .request(permission = Permission.pushNotifications)
    }
    fun routingUpdateGetter(): kotlinx.coroutines.flow.Flow<CountriesList_Routing> {
        return injected.appState.updates({ it.routing.countriesList })
    }
    val routingUpdate: kotlinx.coroutines.flow.Flow<CountriesList_Routing> by OneNativeComputed(::routingUpdateGetter)
    fun canRequestPushPermissionUpdateGetter(): kotlinx.coroutines.flow.Flow<Boolean> {
        return injected.appState.updates(AppState.permissionKeyPath(Permission.pushNotifications))
        .map { it == Permission_Status.notRequested || it == Permission_Status.denied }
    }
    val canRequestPushPermissionUpdate: kotlinx.coroutines.flow.Flow<Boolean> by OneNativeComputed(::canRequestPushPermissionUpdateGetter)

    NavHost(navController = navController, startDestination = "root") {
        composable("root") {
            val scrollBehavior = TopAppBarDefaults.exitUntilCollapsedScrollBehavior()
            Scaffold(
                modifier = Modifier.nestedScroll(scrollBehavior.nestedScrollConnection),
                topBar = {
                    LargeTopAppBar(
                        title = { Text(stringResource(R.string.countries)) },
                        navigationIcon = {
                        },
                        actions = {
                        if (canRequestPushPermission) {
                            TextButton(onClick = ::requestPushPermission) {
                                Text(stringResource(R.string.allow_push))
                            }
                        }
                        },
                        expandedHeight = 104.dp,
                        scrollBehavior = scrollBehavior
                    )
                }
            ) { innerPadding ->
                Box(modifier = Modifier.padding(innerPadding).fillMaxSize(), contentAlignment = Alignment.Center) {
                    Box {
                        Box(modifier = Modifier.matchParentSize(), contentAlignment = Alignment.Center) {
                            QueryViewContainerScreen(searchText = searchText, builder = { search ->
Query<DBModel_Country>(filter = { country ->
                        if (search.isEmpty()) {
                            return@Query true
                        } else {
                            return@Query country.name.localizedStandardContains(search)
                        }
                    }, sort = { it.name })
}, results = { _, values -> countries = values })
                        }
                        Box(contentAlignment = Alignment.Center) {
                            when (val switched = countriesState) {
                                Loadable.notRequested -> {
                                    Text(stringResource(R.string.str))
                                    LaunchedEffect(Unit) {
                                        if (!countries.isEmpty()) {
                                            countriesState = Loadable.loaded(Unit)
                                        }
                                        loadCountriesList(forceReload = false)
                                    }
                                }
                                is Loadable.isLoading -> {
                                    CircularProgressIndicator()
                                }
                                is Loadable.loaded -> {
                                    Box(modifier = Modifier.fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                                        Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                            if (countries.isEmpty() && !searchText.isEmpty()) {
                                                Text(stringResource(R.string.no_matches_found), style = MaterialTheme.typography.bodySmall)
                                            }
                                            var isRefreshing by remember { mutableStateOf(false) }
                                            val refreshScope = rememberCoroutineScope()
                                            PullToRefreshBox(
                                                isRefreshing = isRefreshing,
                                                onRefresh = {
                                                    refreshScope.launch {
                                                        isRefreshing = true
                                                         loadCountriesList(forceReload = true)
         
                                                        isRefreshing = false
                                                    }
                                                }
                                            ) {
                                                Column {
                                                    OutlinedTextField(value = searchText, onValueChange = { searchText = it }, label = { Text("Search") }, leadingIcon = { Icon(imageVector = Icons.Default.Search, contentDescription = null) }, singleLine = true, shape = RoundedCornerShape(12.dp), colors = OutlinedTextFieldDefaults.colors(unfocusedBorderColor = Color.Transparent, focusedBorderColor = Color.Transparent, unfocusedContainerColor = MaterialTheme.colorScheme.surfaceVariant, focusedContainerColor = MaterialTheme.colorScheme.surfaceVariant), modifier = Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 8.dp))
                                                    LazyColumn(contentPadding = PaddingValues(vertical = 10.dp)) {
                                                        oneNativeCardRows(countries) { country ->
                                                            TextButton(onClick = { navController.navigate("dBModelCountry/${OneNativeRouteValues.put(country)}") }, colors = ButtonDefaults.textButtonColors(contentColor = LocalContentColor.current), contentPadding = PaddingValues(horizontal = 18.dp, vertical = 14.dp), shape = RectangleShape, modifier = Modifier.fillMaxWidth()) {
                                                                Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
                                                                    Box(contentAlignment = Alignment.CenterStart, modifier = Modifier.weight(1f)) {
                                                                        CountryCellScreen(country = country)
                                                                    }
                                                                    Icon(imageVector = Icons.Outlined.KeyboardArrowRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f), modifier = Modifier.size(16.dp))
                                                                }
                                                            }
                                                        }
                                                    }
                                                    val previousNavigationPath = remember { mutableStateOf(navigationPath) }
                                                    LaunchedEffect(navigationPath) {
                                                        if (previousNavigationPath.value == navigationPath) return@LaunchedEffect
                                                        previousNavigationPath.value = navigationPath
                                                        val path = navigationPath
                                                        if (!path.isEmpty()) {
                                                                        routingBinding.wrappedValue = routingBinding.wrappedValue.copy(countryCode = null)
                                                                    }
                                                    }
                                                    LaunchedEffect(routingState.countryCode) {
                                                        val code = routingState.countryCode
                                                        if (code == null) { return@LaunchedEffect }
                                                        val country = countries.firstOrNull { it.alpha3Code == code} ?: return@LaunchedEffect
                                                                    navigationPath += country
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                is Loadable.failed -> {
                                    val error = switched.failedValue
                                    ErrorViewScreen(error = error, retryAction = { loadCountriesList(forceReload = true) })
                                }
                            }
                        }
                    }
                }
            }
        }
        composable("dBModelCountry/{country}") { backStackEntry ->
            val country = OneNativeRouteValues.get<DBModel_Country>(backStackEntry.arguments?.getString("country"))
            CompositionLocalProvider(LocalOneNativeBackLabel provides stringResource(R.string.countries)) {
                CountryDetailsScreen(country = country)
            }
        }
    }
    LaunchedEffect(inspection.notice) {
        inspection.notice.collect { inspection.visit(Unit, it) }
    }
    LaunchedEffect(canRequestPushPermissionUpdate) {
        canRequestPushPermissionUpdate.collect { canRequestPushPermission = it }
    }
    LaunchedEffect(routingUpdate) {
        routingUpdate.collect { routingState = it }
    }
    LaunchedEffect(Unit) {
        CountriesList_LocaleReader(container = localeContainer).resolve(EnvironmentValues())
    }
}
