package com.onenative.jetnews.screens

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

class InterestsKey

class TabContent(var section: Sections, var content: () -> AnyView) {
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(section: Sections, content: () -> AnyView) {
    //     self.section = section
    //     self.content = content
    // }
    // ONENATIVE-REVIEW (confidence: low): not translated — it does more than assign values to properties. Original Swift:
    // init(_ section: Sections, _ content: () -> AnyView) {
    //     self.section = section
    //     self.content = content
    // }
    /** Swift's `==`. */
    private fun isEqualTo(rhs: TabContent): Boolean {
        return this === rhs
    }
    override fun equals(other: Any?): Boolean = other is TabContent && isEqualTo(other)
    override fun hashCode(): Int = 0   // what `==` compares isn't known here, and equal values must have the same hash
}

fun rememberTabContent(interestsViewModel: InterestsViewModel): List<TabContent> {
    val topicsSection = TabContent(Sections.Topics, { AnyView(Group {
            TabWithSections(sections = interestsViewModel.uiState.topics, selectedTopics = interestsViewModel.selectedTopics, onTopicSelect = { interestsViewModel.toggleTopicSelection(it) })
    }) })
        val peopleSection = TabContent(Sections.People, { AnyView(Group {
            TabWithTopics(topics = interestsViewModel.uiState.people, selectedTopics = interestsViewModel.selectedPeople, onTopicSelect = { interestsViewModel.togglePersonSelected(it) })
    }) })
        val publicationSection = TabContent(Sections.Publications, { AnyView(Group {
            TabWithTopics(topics = interestsViewModel.uiState.publications, selectedTopics = interestsViewModel.selectedPublications, onTopicSelect = { interestsViewModel.togglePublicationSelected(it) })
    }) })
        return listOf(topicsSection, peopleSection, publicationSection)
}

@Composable
fun InterestsEntryContentScreen(it: InterestsKey, interestsRepository: InterestsRepository, isExpandedScreen: () -> Boolean, openDrawer: () -> ()) {
    val interestsViewModel: InterestsViewModel = viewModel()
    val uiState by interestsViewModel.uiState.collectAsState()
    val selectedTopics by interestsViewModel.selectedTopics.collectAsState()
    val selectedPeople by interestsViewModel.selectedPeople.collectAsState()
    val selectedPublications by interestsViewModel.selectedPublications.collectAsState()

    InterestsScreenViewScreen(interestsViewModel = interestsViewModel, isExpandedScreen = isExpandedScreen(), openDrawer = openDrawer)
}
