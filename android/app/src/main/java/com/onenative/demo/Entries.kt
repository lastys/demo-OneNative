package com.onenative.demo

import android.animation.ValueAnimator
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateMapOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.layout.layoutId
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.layout.positionInParent
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.navigation.compose.rememberNavController
import com.onenative.demo.autolayout.AutoLayout
import com.onenative.demo.autolayout.AutoLayoutContainer
import com.onenative.demo.autolayout.DemoCase
import com.onenative.demo.autolayout.demoCases
import com.onenative.demo.autolayout.realCases
import com.onenative.demo.autolayout.ContentPriorities
import com.onenative.demo.autolayout.StackCase
import com.onenative.demo.autolayout.Wrap
import com.onenative.demo.autolayout.stackCases

/**
 * What each feature's Start buttons run on Android. An iOS → Android feature runs OneNative's converted Compose (the side the iPhone run is compared with);
 * an Android → iOS feature runs the Android original (the side its converted iOS code is compared with).
 */
fun androidEntries(featureId: String): List<AndroidEntry> = when (featureId) {
    "fcd-10" -> listOf(
        AndroidEntry("Start the converted Navigation demo", "OneNative's Compose for the demo's SwiftUI menu and its full-screen covers. The Mail demo waits for material3-adaptive (not in the offline build yet).") {
            com.onenative.fcd10in.ui.theme.Fcd10inTheme { com.onenative.fcd10in.screens.ContentViewScreen(rememberNavController()) }
        },
    )
    "ri-09" -> listOf(AndroidEntry("Start the Auto Layout check", "The twelve cases with OneNative's AutoLayoutContainer in Compose, each frame compared with the solver.") { AutoLayoutCases(demoCases) })
    "ri-10" -> listOf(AndroidEntry("Start the real screens check", "The constraints of real Wikipedia screens with OneNative's AutoLayoutContainer, compared with the solver.") { AutoLayoutCases(realCases) })
    "ri-11" -> listOf(AndroidEntry("Start the converted screens", "The six Wikipedia XIB screens and four storyboard screens, as OneNative converted them to Compose, in a 360 x 640 box.") { WikipediaScreens() })
    "ri-12" -> listOf(AndroidEntry("Start Google's original layouts", "constraint_example_1 and _6 with real Android ConstraintLayout, in 360 x 640 boxes, the frames the iPhone compares with.") { GoogleLayouts() })
    "ri-13" -> listOf(
        AndroidEntry("Drawing at the animation checkpoints", "The sample's original custom Views, each ValueAnimator stopped at the checkpoint, in a 360 x 560 box.") { DrawingCheckpoints() },
        AndroidEntry("The original layout, live", "The same Views animating and taking touches.") { Box360x560 { DrawingLayout(null) } },
        AndroidEntry("Tap gestures, original", "The Compose screen of taps the iPhone runs converted.") { com.example.taps.TapsScreen() },
    )
    "ri-14" -> listOf(AndroidEntry("Start the original animations", "The Compose screen the iPhone runs converted, in a 360 x 560 box.") { Box360x560 { com.onenative.ri14.AnimationsScreen() } })
    "ri-15" -> listOf(AndroidEntry("Start the original app", "The Compose app the iPhone runs converted: JetNews's Navigation 3 state with the real androidx.navigation3.") { com.onenative.ri15.NewsApp() })
    "ri-16" -> listOf(AndroidEntry("Start the original app", "Google's JetNews, the Compose app the iPhone runs converted, as its MainActivity shows it (built offline: the few changes are marked in the files and listed in TESTS.md).") { com.onenative.ri16.JetNewsOriginal() })
    "ri-17" -> listOf(
        AndroidEntry("Release: decelerate", "The sample's MotionLayout with onTouchUp=\"decelerate\" (maxAcceleration 2): real MotionLayout, as the iPhone's converted screen is compared with.") { com.onenative.ri17.Ri17Host("Flick the text right, then lift: it coasts and may stop in the middle.") { com.onenative.ri17.Ri17Swipe(R.layout.ri17_swipe_decelerate) } },
        AndroidEntry("Release: decelerate and complete", "The sample's MotionLayout with onTouchUp=\"decelerateAndComplete\" (maxVelocity 3, maxAcceleration 2).") { com.onenative.ri17.Ri17Host("Lift slowly: it completes to the nearer end. Flick: it carries to the end.") { com.onenative.ri17.Ri17Swipe(R.layout.ri17_swipe_complete) } },
        AndroidEntry("Release: spring", "The sample's MotionLayout with autoCompleteMode=\"spring\" (stiffness 100, damping 8, bounceBoth).") { com.onenative.ri17.Ri17Host("Lift past the middle: a spring pulls it to the end.") { com.onenative.ri17.Ri17Swipe(R.layout.ri17_swipe_spring) } },
        AndroidEntry("Profile: observable fields", "The sample's data binding screen: an ObservableField and a MutableLiveData changed in place by two buttons.") { com.onenative.ri17.Ri17Profile() },
    )
    "ri-18" -> listOf(
        AndroidEntry("People list", "The sample's RecyclerView of people: Bo Chan's phone is null, so its second line is empty; a tap writes the name on the top line.") { com.onenative.ri18.Ri18People() },
        AndroidEntry("Feed with two row types", "The sample's RecyclerView with section headings and message rows (two view types); a message tap writes the sender on the top line.") { com.onenative.ri18.Ri18Feed() },
        AndroidEntry("Horizontal list", "The sample's RecyclerView whose LinearLayoutManager gets its horizontal orientation after it is built.") { com.onenative.ri18.Ri18Tags() },
        AndroidEntry("Two Fragments with a graph", "The sample's navigation graph in a NavHostFragment: Home, Detail and the action between them (no action bar: the sample has none; the system back returns to this page).") { com.onenative.ri18.Ri18Navigation() },
    )
    "ri-19" -> listOf(
        AndroidEntry("Handler screen", "The sample's Activity: a ViewModel from ViewModelProvider, a nullable text, a Long and a Double in local vars, and three Toasts that Android queues.") { com.onenative.ri19.Ri19Actions() },
    )
    "ri-20" -> listOf(
        AndroidEntry("Code screen", "The storyboard as OneNative converted it to Compose: a navigation host with Home and Detail; Continue navigates only when the field is not empty, and the field takes only letters and digits.") { com.onenative.ri20.screens.Ri20MainNavScreen() },
    )
    "ri-22" -> listOf(
        AndroidEntry("Start Bark", "The Android app of the round trip (OneNative's Kotlin for Bark, Bark iOS -> Android): its tabs Service, History and Settings, the server and sound screens. The iPhone's converted SwiftUI is compared with it.") { com.onenative.barksrc.ui.theme.BarkSrcTheme { com.onenative.barksrc.AppShell() } }
    )
    "ri-23" -> listOf(
        AndroidEntry("RecyclerViewSimple", "The sample as it is: a RecyclerView of the 13 flower names read from the string-array, each row one TextView at 50 dp (no separators, no insets).") { com.onenative.ri23.Ri23RecyclerViewSimple() }
    )
    "ri-270" -> listOf(
        AndroidEntry("Posters", "OneNative's Kotlin for the poster page with ticket 270's fix (OneNative PR 139), untouched: the pictures are fetched and decoded on a background dispatcher and stored on the main thread. Ticks should keep counting while they come in.") {
            com.onenative.ri270posters.ui.theme.Ri270PostersTheme { com.onenative.ri270posters.screens.Ri270PostersViewScreen() }
        },
        AndroidEntry("Posters, before the fix", "The same page converted by OneNative master without the fix, untouched: the pictures are decoded on the main thread, so Ticks stops while they come in.") {
            com.onenative.ri270before.ui.theme.Ri270BeforeTheme { com.onenative.ri270before.screens.Ri270PostersViewScreen() }
        },
    )
    "ri-26" -> listOf(
        AndroidEntry("Countries", "The Swift app as OneNative converted it to Kotlin and Compose: 250 countries (bundled data, the original backend is gone) saved in Room, search, details with a flag sheet and neighbours, Allow Push. The flags need the network.") { com.onenative.ri26.screens.Ri26Entry() }
    )
    "ri-24" -> listOf(
        AndroidEntry("Memos", "The sample's Room entity, DAO and ViewModel, unchanged, in a list with Add, Pin and Delete: what the iPhone's Memos does with OneNative's SwiftData.") { com.onenative.ri24.Ri24Memos() }
    )
    "ri-21" -> listOf(
        AndroidEntry("Contacts", "The storyboard and XIB as OneNative converted them to Compose: a navigation host with the Contacts list (a custom cell per row), Detail with the tapped name and the badge view from the XIB.") { com.onenative.ri21.screens.Ri21MainNavScreen() },
    )
    "ri-29" -> listOf(
        AndroidEntry("Notes", "The middle step of the round trip: OneNative's Kotlin for the notes sample, as it wrote it on the way from iOS to Android (B). The iPhone shows the original next to the Swift that came back from this.") { com.onenative.ri29notes.screens.ContentViewScreen() },
        AndroidEntry("Models", "The middle step for the models sample: its screen and the models Message, Server and Kind as Kotlin, as OneNative wrote them.") { com.onenative.ri29models.screens.ContentViewScreen() },
        AndroidEntry("Tabs", "The middle step for the tabs sample: Home and Settings in a bottom bar, as OneNative wrote them. The Settings tab has no icon here: the gear was already lost on this leg.") { com.onenative.ri29tabs.screens.RootViewScreen() },
    )
    "ri-30" -> listOf(
        AndroidEntry("Notes", "OneNative's Compose for the notes sample (OneNative 3a3f5cc), untouched: the Notes list with its Add sheet, and the note's screen with the Liked switch and Share.") {
            com.onenative.ri30notes.ui.theme.Ri30NotesTheme { com.onenative.ri30notes.screens.ContentViewScreen() }
        },
        AndroidEntry("Tabs", "OneNative's Compose for the tabs sample (OneNative 3a3f5cc), untouched: Home and Settings in a bottom bar, Settings with the Notifications switch.") {
            com.onenative.ri30tabs.ui.theme.Ri30TabsTheme { com.onenative.ri30tabs.screens.RootViewScreen() }
        },
    )
    "ri-31" -> listOf(
        AndroidEntry("Run the vectors", "The Kotlin side of the logic vectors the iPhone runs: JetNews's on Google's original models, notes's and models's on OneNative's Kotlin. Each vector builds a model or enum and prints its properties; Copy results gives every line.") { com.onenative.ri31.Ri31LogicScreen() }
    )
    "ri-32" -> listOf(
        AndroidEntry("Recipes", "OneNative's Compose for the recipes list, a project outside the acceptance set, as `OneNative convert --verify` wrote it (OneNative 7f1b078), untouched: the list with its switch and two link rows, and each recipe's screen.") {
            com.onenative.ri32recipes.ui.theme.Ri32RecipesTheme { com.onenative.ri32recipes.screens.Ri32RecipesViewScreen() }
        },
    )
    "ri-33" -> listOf(
        AndroidEntry("Run the forms", "The Kotlin side of the iPhone's run: OneNative's conversion of Ri33Forms.swift (OneNative 90e7d83), untouched, called seventeen times (insert(contentsOf:at:), sort(by:), removeSubrange, Data(count:), Array(xs[a..<b])) and compared with the values Swift gives.") { com.onenative.ri33.Ri33FormsScreen() }
    )
    "ri-45" -> listOf(
        AndroidEntry("Start the stack check", "The fifteen stack, baseline and wrapping cases with OneNative's AutoLayoutContainer in Compose (stacks, a content that wraps), each frame compared with the solver: the iPhone compares the same table with real UIStackViews.") { StackCases(stackCases) },
        AndroidEntry("Show the converted form", "OneNative's Compose for Ri45FormViewController.xib (the iPhone's Original/), untouched: a stack of a title, a text that wraps, three centred steps and two equal buttons, with real Text and Button children, in a 360 x 640 box.") {
            Box(Modifier.fillMaxSize().background(Color(0xFFEEEEEE))) {
                Box(Modifier.size(360.dp, 640.dp).background(Color.White).border(1.dp, Color(0xFF9E9E9E))) { com.onenative.ri45.screens.Ri45FormViewControllerScreen() }
            }
        },
    )
    "ri-50" -> listOf(
        AndroidEntry("Open the list", "OneNative's Compose for Ri50Library.storyboard (the iPhone's Original/), untouched: the flow the show segue joins, Ri50ListViewController in its NavHost; Open detail opens Ri50DetailViewController.") { com.onenative.ri50.screens.Ri50LibraryNavScreen() },
        AndroidEntry("Open About", "The scene no segue joins, a screen of its own: OneNative's Ri50AboutViewControllerScreen, untouched.") { com.onenative.ri50.screens.Ri50AboutViewControllerScreen() },
        AndroidEntry("Show the badge view", "OneNative's Compose for Ri50BadgeView.xib, the view class's own XIB, untouched, at its XIB size (240 x 80) in an outlined box.") {
            Box(Modifier.fillMaxSize().background(Color(0xFFEEEEEE)), contentAlignment = Alignment.Center) {
                Box(Modifier.size(240.dp, 80.dp).background(Color.White).border(1.dp, Color(0xFF9E9E9E))) { com.onenative.ri50.screens.Ri50BadgeViewScreen() }
            }
        },
    )
    "ri-53" -> listOf(AndroidEntry("Start the original animations", "The Compose screen the iPhone runs converted: four animation shapes of compose-samples, each in a colour of its own; everything starts 1.5 s after it opens.") { com.onenative.ri53.AnimationsScreen() })
    "ri-242" -> listOf(AndroidEntry("Read the JSON texts", "The iPhone's JSON texts read through OneNative's converted Kotlin (its models and runtime, untouched apart from their package), each result compared with what it printed on the PC; Copy results gives the differences.") { com.onenative.ri242.Ri242NumbersScreen() })
    "ri-245" -> listOf(AndroidEntry("Formatting", "The iPhone's formatting screen as OneNative converted it (its Kotlin and runtime, untouched): the number field and the texts of ticket 245 in English, Khmer and German. Copy texts gives every row.") { com.onenative.ri245formatting.Ri245CopyTexts() })
    "ri-241" -> listOf(AndroidEntry("Struct changes", "The iPhone's screen as OneNative converted it (Ri241Models.kt and Ri241ChangesViewScreen.kt, untouched apart from their package): each button changes one value; the six rows should read as on the iPhone.") { com.onenative.ri241.screens.Ri241ChangesViewScreen() })
    "ri-253" -> listOf(
        AndroidEntry("Speaker", "OneNative's Kotlin for the speaker screen with ticket 253's change, untouched apart from its package: the screen remembers its speech service, so Stop stops what Say started after Redraw.") { com.onenative.ri253.screens.Ri253SpeakerViewScreen() },
        AndroidEntry("Speaker, before the change", "The same screen converted by OneNative master, untouched apart from its package: a new speech service each time the screen is drawn, so after Redraw Stop does not reach the voice.") { com.onenative.ri253before.screens.Ri253SpeakerViewScreen() },
    )
    "ri-249" -> listOf(AndroidEntry("Devices", "OneNative's Kotlin for the devices screen, untouched apart from its package: the contacts and calendar dialogs, a test contact saved, renamed and deleted, the contact picker for a contact and for one number, and a mail with an attachment.") { com.onenative.ri249.screens.Ri249DevicesViewScreen() })
    "ri-247" -> listOf(AndroidEntry("Services", "OneNative's Kotlin for the services screen, untouched apart from its package: a web socket's ping and state, the network status as a flow, SwiftUI's web login in a Custom Tab of the phone's browser, and a list of closures.") { com.onenative.ri247.ui.theme.Ri247Theme { com.onenative.ri247.screens.Ri247ServicesViewScreen() } })
    "ri-326" -> listOf(AndroidEntry("Delegates", "OneNative's Kotlin for the delegates screen, untouched apart from its package: what a session's delegate is told when a web socket opens, closes or fails, a web socket's own delegate, and an upload's progress and end.") { com.onenative.ri326.ui.theme.Ri326Theme { com.onenative.ri326.screens.Ri326DelegatesViewScreen() } })
    "ri-327" -> listOf(AndroidEntry("UIKit services", "A screen written for the run over OneNative's Kotlin for a UIKit app's service classes, converted in UIKit app mode and untouched: a web socket's messages, ping, state and close, an upload, the network status, and a web login in a Custom Tab of the phone's browser.") { Ri327Lab() })
    "ri-225" -> listOf(AndroidEntry("UIKit screens", "OneNative's Compose for the five UIKit controllers built in code (the iPhone's Original/), untouched: the menu's NavHost, the search over the fruit, the screen of controls, the three pages and the two-column grid.") { com.onenative.ri225.screens.Ri225MenuControllerNavScreen() })
    "ri-329" -> listOf(AndroidEntry("Socket delegates", "A screen written for the run over OneNative's Kotlin for a UIKit app's socket delegates, converted in UIKit app mode and untouched apart from their package: what a session's delegate is told on the main queue when a socket opens, closes or is refused, and a socket's own delegate.") { Ri329Lab() })
    "ri-323" -> listOf(AndroidEntry("Tip screen", "The storyboard as OneNative converted it to Compose, untouched apart from its package: the segment's action runs at the start, Other shows the amount field, the button's title comes from the project's number formatter, Breakdown and the optional fields show and hide.") { com.onenative.ri323.screens.Ri323TipViewControllerScreen() })
    "ri-315" -> listOf(AndroidEntry("Coroutine actions", "The Compose original that the iPhone runs converted (written for the run): buttons that launch coroutines with rememberCoroutineScope, tryOrNull, runCatching, delay and a view model's suspending functions.") { com.onenative.ri315.Ri315Screen() })
    else -> emptyList()
}

// ----- ri-45 -----

/** A content that wraps like the iPhone's Ri45WrappingView: [Wrap.natural] wide on one line; asked its height at a narrower width, it gives the lines that width needs. Laid out at whatever size it is given. */
@Composable
private fun WrapBox(wrap: Wrap, modifier: Modifier) {
    androidx.compose.ui.layout.Layout(content = {}, modifier = modifier, measurePolicy = object : androidx.compose.ui.layout.MeasurePolicy {
        override fun androidx.compose.ui.layout.MeasureScope.measure(measurables: List<androidx.compose.ui.layout.Measurable>, constraints: androidx.compose.ui.unit.Constraints) =
            layout(constraints.minWidth, constraints.minHeight) {}
        private fun androidx.compose.ui.unit.Density.natural() = Math.round(wrap.natural * density).toInt()
        override fun androidx.compose.ui.layout.IntrinsicMeasureScope.maxIntrinsicWidth(measurables: List<androidx.compose.ui.layout.IntrinsicMeasurable>, height: Int) = natural()
        override fun androidx.compose.ui.layout.IntrinsicMeasureScope.minIntrinsicWidth(measurables: List<androidx.compose.ui.layout.IntrinsicMeasurable>, height: Int) = natural()
        override fun androidx.compose.ui.layout.IntrinsicMeasureScope.minIntrinsicHeight(measurables: List<androidx.compose.ui.layout.IntrinsicMeasurable>, width: Int) = Math.round(wrap.heightAt(width / density.toDouble()) * density).toInt()
        override fun androidx.compose.ui.layout.IntrinsicMeasureScope.maxIntrinsicHeight(measurables: List<androidx.compose.ui.layout.IntrinsicMeasurable>, width: Int) = Math.round(wrap.heightAt(width / density.toDouble()) * density).toInt()
    })
}

/** A box of a content's size whose text baseline (first and last) is [baseline] below its top, as the iPhone's Ri45BaselineView. */
@Composable
private fun BaselineBox(width: Double, height: Double, baseline: Double, modifier: Modifier) {
    androidx.compose.ui.layout.Layout(content = {}, modifier = modifier, measurePolicy = object : androidx.compose.ui.layout.MeasurePolicy {
        override fun androidx.compose.ui.layout.MeasureScope.measure(measurables: List<androidx.compose.ui.layout.Measurable>, constraints: androidx.compose.ui.unit.Constraints): androidx.compose.ui.layout.MeasureResult {
            val line = Math.round(baseline * density).toInt()
            return layout(constraints.minWidth, constraints.minHeight, mapOf(androidx.compose.ui.layout.FirstBaseline to line, androidx.compose.ui.layout.LastBaseline to line)) {}
        }
        override fun androidx.compose.ui.layout.IntrinsicMeasureScope.maxIntrinsicWidth(measurables: List<androidx.compose.ui.layout.IntrinsicMeasurable>, height: Int) = Math.round(width * density).toInt()
        override fun androidx.compose.ui.layout.IntrinsicMeasureScope.minIntrinsicWidth(measurables: List<androidx.compose.ui.layout.IntrinsicMeasurable>, height: Int) = Math.round(width * density).toInt()
        override fun androidx.compose.ui.layout.IntrinsicMeasureScope.minIntrinsicHeight(measurables: List<androidx.compose.ui.layout.IntrinsicMeasurable>, width: Int) = Math.round(height * density).toInt()
        override fun androidx.compose.ui.layout.IntrinsicMeasureScope.maxIntrinsicHeight(measurables: List<androidx.compose.ui.layout.IntrinsicMeasurable>, width: Int) = Math.round(height * density).toInt()
    })
}

/** Each case composed with the real AutoLayoutContainer (stacks as Boxes, their arranged views as children) in a 320 x 480 box; the frames Compose gave are compared with OneNative's solver. */
@Composable
private fun StackCases(cases: List<StackCase>) {
    val density = LocalDensity.current.density
    val placed = remember { mutableStateMapOf<String, List<Float>>() }
    val verdicts = cases.associate { case ->
        val expected = AutoLayout.solve(case.views, case.constraints, 320.0, 480.0, stacks = case.stacks)
        val tolerance = 1.2 / density
        case.id to expected.filterKeys { it !in case.notCompared }.all { (name, frame) ->
            val got = placed["${case.id}/$name"] ?: return@all false
            listOf(frame.x, frame.y, frame.width, frame.height).withIndex().all { (i, want) -> Math.abs(got[i] / density - want) <= tolerance }
        }
    }
    val passed = verdicts.values.count { it }
    Column(Modifier.verticalScroll(rememberScrollState()).padding(12.dp)) {
        Text("$passed of ${cases.size} cases match the solver", color = if (passed == cases.size) Color(0xFF2E7D4F) else Color(0xFFB3261E), fontSize = 18.sp, fontWeight = FontWeight.SemiBold)
        for (case in cases) {
            Row(Modifier.padding(top = 16.dp, bottom = 6.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                Text(if (verdicts[case.id] == true) "PASS" else "FAIL", color = if (verdicts[case.id] == true) Color(0xFF2E7D4F) else Color(0xFFB3261E), fontWeight = FontWeight.Bold)
                Column { Text(case.kind, fontWeight = FontWeight.SemiBold, fontSize = 14.sp); Text(case.title, fontSize = 12.sp, color = Color(0xFF6A625A)) }
            }
            val stackNames = case.stacks.map { it.stack }.toSet()
            AutoLayoutContainer(
                modifier = Modifier.size(320.dp, 480.dp).background(Color(0xFFEEEEEE)),
                constraints = case.constraints,
                contentViews = case.views.filter { it.value != null }.keys,
                contentPriorities = case.views.mapNotNull { (name, c) -> c?.let { name to ContentPriorities(it.huggingHorizontal, it.huggingVertical, it.compressionHorizontal, it.compressionVertical) } }.toMap(),
                stacks = case.stacks,
            ) {
                for ((index, entry) in case.views.entries.withIndex()) {
                    val content = entry.value
                    val wrap = case.wraps[entry.key]
                    val base = Modifier.layoutId(entry.key)
                        .onGloballyPositioned { c -> val p = c.positionInParent(); placed["${case.id}/${entry.key}"] = listOf(p.x, p.y, c.size.width.toFloat(), c.size.height.toFloat()) }
                    when {
                        entry.key in stackNames -> Box(base.border(1.dp, Color(0xFF9E9E9E)))
                        wrap != null -> WrapBox(wrap, base.background(palette[index % palette.size].copy(alpha = 0.55f)))
                        content?.firstBaseline != null -> BaselineBox(content.width!!, content.height!!, content.firstBaseline!!, base.background(palette[index % palette.size].copy(alpha = 0.55f)))
                        else -> Box((if (content != null) base.size(content.width!!.dp, content.height!!.dp) else base).background(palette[index % palette.size].copy(alpha = 0.55f))) {
                            Text(entry.key, fontSize = 11.sp, modifier = Modifier.padding(2.dp))
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun Box360x560(content: @Composable () -> Unit) {
    Box(Modifier.fillMaxSize().background(Color(0xFFEEEEEE))) {
        Box(Modifier.size(360.dp, 560.dp).background(Color.White)) { content() }
    }
}

// ----- ri-09, ri-10 -----

private val palette = listOf(Color(0xFF2196F3), Color(0xFFFF9800), Color(0xFF4CAF50), Color(0xFFE91E63))

/** Each case composed with the real AutoLayoutContainer in a 320 x 480 box; the frames Compose gave are compared with OneNative's solver (a pixel's rounding is the tolerance). */
@Composable
private fun AutoLayoutCases(cases: List<DemoCase>) {
    val density = LocalDensity.current.density
    val placed = remember { mutableStateMapOf<String, List<Float>>() }
    val verdicts = cases.associate { case ->
        val expected = AutoLayout.solve(case.views, case.constraints, 320.0, 480.0)
        val tolerance = 1.2 / density
        case.id to expected.all { (name, frame) ->
            val got = placed["${case.id}/$name"] ?: return@all false
            val skipWidth = name in case.sumOfWidths
            listOf(frame.x, frame.y, frame.width, frame.height).withIndex().all { (i, want) -> (skipWidth && (i == 0 || i == 2)) || Math.abs(got[i] / density - want) <= tolerance }
        }
    }
    val passed = verdicts.values.count { it }
    Column(Modifier.verticalScroll(rememberScrollState()).padding(12.dp)) {
        Text("$passed of ${cases.size} cases match the solver", color = if (passed == cases.size) Color(0xFF2E7D4F) else Color(0xFFB3261E), fontSize = 18.sp, fontWeight = FontWeight.SemiBold)
        for (case in cases) {
            Row(Modifier.padding(top = 16.dp, bottom = 6.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                Text(if (verdicts[case.id] == true) "PASS" else "FAIL", color = if (verdicts[case.id] == true) Color(0xFF2E7D4F) else Color(0xFFB3261E), fontWeight = FontWeight.Bold)
                Column { Text(case.kind, fontWeight = FontWeight.SemiBold, fontSize = 14.sp); Text(case.title, fontSize = 12.sp, color = Color(0xFF6A625A)) }
            }
            AutoLayoutContainer(
                modifier = Modifier.size(320.dp, 480.dp).background(Color(0xFFEEEEEE)),
                constraints = case.constraints,
                contentViews = case.views.filter { it.value != null }.keys,
            ) {
                for ((index, entry) in case.views.entries.withIndex()) {
                    val content = entry.value
                    val base = Modifier.layoutId(entry.key)
                        .onGloballyPositioned { c -> val p = c.positionInParent(); placed["${case.id}/${entry.key}"] = listOf(p.x, p.y, c.size.width.toFloat(), c.size.height.toFloat()) }
                        .background(palette[index % palette.size].copy(alpha = 0.55f))
                    Box(if (content != null) base.size(content.width!!.dp, content.height!!.dp) else base) {
                        Text(entry.key, fontSize = 11.sp, modifier = Modifier.padding(2.dp))
                    }
                }
            }
        }
    }
}

// ----- ri-11 -----

private val wikipediaScreens: List<Pair<String, @Composable () -> Unit>> = listOf(
    "Share" to { com.onenative.wikifull.screens.ShareViewControllerScreen() },
    "Share-a-fact card" to { com.onenative.wikifull.screens.ShareAFactViewControllerScreen() },
    "Welcome panel label" to { com.onenative.wikifull.screens.WelcomePanelLabelContentViewControllerScreen() },
    "Insert media preview" to { com.onenative.wikifull.screens.InsertMediaSearchResultPreviewingViewControllerScreen() },
    "Image dimming example" to { com.onenative.wikifull.screens.ImageDimmingExampleViewControllerScreen() },
    "Text size example" to { com.onenative.wikifull.screens.TextSizeChangeExampleViewControllerScreen() },
    "Saved progress (storyboard)" to { com.onenative.wikifull.screens.SavedProgressViewControllerScreen() },
    "Bar button popover (storyboard)" to { com.onenative.wikifull.screens.WMFBarButtonItemPopoverMessageViewControllerScreen() },
    "Reference popover (storyboard)" to { com.onenative.wikifull.screens.WMFReferencePopoverMessageViewControllerScreen() },
    "Today widget (storyboard)" to { com.onenative.wikifull.screens.WMFTodayContinueReadingWidgetViewControllerScreen() },
)

@Composable
private fun WikipediaScreens() {
    var selected by remember { mutableStateOf(0) }
    Column(Modifier.fillMaxSize().background(Color(0xFFEEEEEE))) {
        Row(Modifier.horizontalScroll(rememberScrollState()).padding(8.dp), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
            wikipediaScreens.forEachIndexed { index, (title, _) ->
                Text(title, fontSize = 13.sp, color = if (index == selected) Color.White else Color(0xFF1E1A16),
                    modifier = Modifier.background(if (index == selected) Color(0xFF1E1A16) else Color.White, RoundedCornerShape(8.dp)).clickable { selected = index }.padding(horizontal = 10.dp, vertical = 6.dp))
            }
        }
        Box(Modifier.padding(start = 0.dp).size(360.dp, 640.dp).background(Color.White).border(1.dp, Color(0xFF9E9E9E))) { wikipediaScreens[selected].second() }
    }
}

// ----- ri-12 -----

@Composable
private fun GoogleLayouts() {
    Column(Modifier.verticalScroll(rememberScrollState()).background(Color(0xFFEEEEEE))) {
        for ((title, layout) in listOf("Basic centering (constraint_example_1)" to R.layout.constraint_example_1, "Basic chains (constraint_example_6)" to R.layout.constraint_example_6)) {
            Text(title, fontWeight = FontWeight.SemiBold, modifier = Modifier.padding(12.dp))
            AndroidView(factory = { context -> LayoutInflater.from(context).inflate(layout, FrameLayout(context), false) }, modifier = Modifier.size(360.dp, 640.dp).background(Color.White))
        }
    }
}

// ----- ri-13 -----

/** The sample's layout (ri13_activity_main.xml, unchanged); with a fraction, every View's ValueAnimator is paused at that fraction of its first cycle. */
@Composable
private fun DrawingLayout(fraction: Float?) {
    AndroidView(
        factory = { context -> LayoutInflater.from(context).inflate(R.layout.ri13_activity_main, FrameLayout(context), false) },
        update = { root -> if (fraction != null) root.post { freeze(root, fraction) } },
        modifier = Modifier.size(360.dp, 560.dp),
    )
}

private fun freeze(view: View, fraction: Float) {
    if (view is ViewGroup) for (i in 0 until view.childCount) freeze(view.getChildAt(i), fraction)
    val field = view.javaClass.declaredFields.firstOrNull { ValueAnimator::class.java.isAssignableFrom(it.type) } ?: return
    field.isAccessible = true
    (field.get(view) as ValueAnimator).apply { pause(); setCurrentFraction(fraction) }
}

@Composable
private fun DrawingCheckpoints() {
    var fraction by remember { mutableFloatStateOf(0.25f) }
    Column(Modifier.fillMaxSize().background(Color(0xFFEEEEEE))) {
        Box(Modifier.size(360.dp, 560.dp).background(Color.White)) {
            // A new View per checkpoint, so each starts from its first cycle (as the emulator captures did).
            androidx.compose.runtime.key(fraction) { DrawingLayout(fraction) }
        }
        Row(Modifier.padding(12.dp), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
            listOf(0f, 0.25f, 0.5f, 0.75f, 1f).forEach { f ->
                Text(if (f == 0f || f == 1f) "%.0f".format(f) else "%.2f".format(f), fontSize = 14.sp, color = if (f == fraction) Color.White else Color(0xFF1E1A16),
                    modifier = Modifier.background(if (f == fraction) Color(0xFF1E1A16) else Color.White, RoundedCornerShape(8.dp)).clickable { fraction = f }.padding(horizontal = 12.dp, vertical = 7.dp))
            }
        }
        Text("Checkpoint ${"%.2f".format(fraction)} of the 2 s animators: compare with the iPhone's ri-13 checkpoint screen.", fontSize = 13.sp, modifier = Modifier.padding(horizontal = 12.dp))
    }
}
