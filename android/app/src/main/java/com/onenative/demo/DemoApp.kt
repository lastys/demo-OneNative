package com.onenative.demo

import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.BackHandler
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.automirrored.filled.KeyboardArrowRight
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateMapOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

enum class Direction { IosToAndroid, AndroidToIos, Both }

class StepInfo(val id: String, val whatToDo: String, val whatYouShouldSee: String)

/** A feature of the demo apps (FeatureData.kt, generated from the iOS app by tools/sync-features.js): the same id, steps and run status on both. */
class FeatureInfo(
    val id: String, val title: String, val ticket: String, val summary: String, val direction: Direction,
    /** The date of the passing iPhone run (TESTS.md); null while it waits for one. */
    val passedOn: String?,
    val iosEntries: List<String>, val steps: List<StepInfo>,
)

/** A way into a feature on Android (Entries.kt): what it shows, and the screen that runs as the app's root. */
class AndroidEntry(val title: String, val what: String, val content: @Composable () -> Unit)

// ri-18: a NavHostFragment needs a FragmentActivity (it is a ComponentActivity).
class MainActivity : androidx.fragment.app.FragmentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        // ri-22: the Bark app keeps its settings and messages in its own storage, and takes pictures of codes and files through activity results registered here
        com.onenative.barksrc.support.AppStorage.init(applicationContext)
        com.onenative.barksrc.screens.CodeScanner.attach(this)
        com.onenative.barksrc.screens.DocumentPicker.attach(this)
        // ri-26: the converted countries app reaches app-wide services (its database, the notification center) through the application context
        com.onenative.ri26.screens.OneNativeAppContext.application = applicationContext
        // ri-253: the speech runtime of the two converted speaker screens starts Android's TextToSpeech with the application context
        com.onenative.ri253.screens.OneNativeAppContext.application = applicationContext
        com.onenative.ri253before.screens.OneNativeAppContext.application = applicationContext
        // ri-249: the contacts, calendar and mail runtimes ask for permissions and open other apps through activity results registered here
        com.onenative.ri249.screens.OneNativeAppContext.application = applicationContext
        com.onenative.ri249.screens.OneNativeActivity.attach(this)
        // ri-247: the network monitor reads the connectivity service, and the web login starts its activity, through the application context
        com.onenative.ri247.screens.OneNativeAppContext.application = applicationContext
        // ri-327: the UIKit app's network monitor, web login and refresh requests reach the system through the application context, as in the converted app's Application
        com.onenative.ri327.screens.OneNativeAppContext.application = applicationContext
        // A run on an emulator can open one entry directly: `am start -n com.onenative.demo/.MainActivity --es feature ri-45 --ei entry 0` (ri-45's emulator workflow does).
        val startFeature = intent?.getStringExtra("feature")
        val startEntry = intent?.getIntExtra("entry", -1) ?: -1
        setContent { DemoTheme { DemoApp(startFeature, startEntry) } }
    }
}

/** The launcher, a feature's page, or the entry being run (full screen, with a pill and the back gesture to return to the feature's page). */
@Composable
fun DemoApp(startFeature: String? = null, startEntry: Int = -1) {
    var featureId by rememberSaveable { mutableStateOf(startFeature?.takeIf { id -> features.any { it.id == id } }) }
    var running by remember { mutableStateOf(startFeature?.let { androidEntries(it).getOrNull(startEntry) }) }
    val feature = features.firstOrNull { it.id == featureId }
    val c = LocalDemoColors.current
    val appContext = LocalContext.current.applicationContext
    val run = remember { RunResults(appContext) }

    val entry = running
    when {
        entry != null && feature != null -> {
            BackHandler { running = null }
            Box(Modifier.fillMaxSize().background(Color.White)) {
                Box(Modifier.fillMaxSize().safeDrawingPadding()) { entry.content() }
                Row(
                    Modifier.align(Alignment.BottomStart).safeDrawingPadding().padding(12.dp)
                        .background(Color(0xE01F1C19), CircleShape).clickable { running = null }.padding(horizontal = 11.dp, vertical = 7.dp),
                    verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp),
                ) {
                    OneNativeMark(16.dp, onDark = true)
                    Text(feature.id, color = Color.White, fontSize = 12.sp, fontWeight = FontWeight.SemiBold, fontFamily = FontFamily.Monospace)
                }
            }
        }
        feature != null -> {
            BackHandler { featureId = null }
            FeatureScreen(feature, run, onBack = { featureId = null }, onStart = { running = it })
        }
        else -> Launcher(run, onOpen = { featureId = it })
    }
}

private enum class Filter(val label: String) { All("All"), IosToAndroid("iOS → Android"), AndroidToIos("Android → iOS"), Waiting("Waiting") }

private fun Filter.admits(f: FeatureInfo, status: LiveStatus) = when (this) {
    Filter.All -> true
    Filter.IosToAndroid -> f.direction != Direction.AndroidToIos
    Filter.AndroidToIos -> f.direction != Direction.IosToAndroid
    Filter.Waiting -> status != LiveStatus.Passed
}

@Composable
private fun Launcher(run: RunResults, onOpen: (String) -> Unit) {
    val c = LocalDemoColors.current
    var filter by rememberSaveable { mutableStateOf(Filter.All) }
    val passed = features.count { run.status(it) == LiveStatus.Passed }
    LazyColumn(
        Modifier.fillMaxSize().background(c.paper).safeDrawingPadding(),
        contentPadding = androidx.compose.foundation.layout.PaddingValues(16.dp),
        verticalArrangement = Arrangement.spacedBy(10.dp),
    ) {
        item {
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                OneNativeMark(34.dp)
                Text("OneNative Demo", color = c.ink, fontSize = 24.sp, fontWeight = FontWeight.Medium)
            }
            Text("Android runs of the OneNative tracker. The iPhone demo app has the same features: open the same id there to compare.",
                color = c.inkSoft, fontSize = 14.sp, modifier = Modifier.padding(top = 6.dp, bottom = 4.dp))
        }
        item {
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                StatTile("$passed", "passed on a device", Modifier.weight(1f))
                StatTile("${features.size - passed}", "not passed yet", Modifier.weight(1f))
            }
        }
        item {
            Row(Modifier.horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                Filter.entries.forEach { item ->
                    val on = item == filter
                    Text(item.label, fontSize = 13.sp, color = if (on) c.accent else c.inkSoft, fontWeight = if (on) FontWeight.SemiBold else FontWeight.Normal,
                        modifier = Modifier.background(if (on) c.accentSoft else c.surface, RoundedCornerShape(8.dp))
                            .border(BorderStroke(1.dp, if (on) Color.Transparent else c.hairline), RoundedCornerShape(8.dp))
                            .clickable { filter = item }.padding(horizontal = 12.dp, vertical = 7.dp))
                }
            }
        }
        items(features.reversed().filter { filter.admits(it, run.status(it)) }, key = { it.id }) { f ->
            Card(
                onClick = { onOpen(f.id) }, shape = RoundedCornerShape(16.dp),
                colors = CardDefaults.cardColors(containerColor = c.surface), elevation = CardDefaults.cardElevation(defaultElevation = 1.dp),
            ) {
                Column(Modifier.padding(14.dp)) {
                    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        FeatureIdTag(f.id); DirectionBadge(f.direction); Spacer(Modifier.weight(1f)); StatusPill(run.status(f))
                    }
                    Text(f.title, color = c.ink, fontSize = 17.sp, fontWeight = FontWeight.SemiBold, modifier = Modifier.padding(top = 8.dp))
                    Text("${f.ticket} · ${f.steps.size} steps", color = c.inkSoft, fontSize = 13.sp)
                }
            }
        }
    }
}

@Composable
private fun StatTile(value: String, label: String, modifier: Modifier) {
    val c = LocalDemoColors.current
    Column(modifier.background(c.sunken, RoundedCornerShape(16.dp)).padding(horizontal = 12.dp, vertical = 10.dp)) {
        Text(value, color = c.ink, fontSize = 22.sp, fontWeight = FontWeight.Bold)
        Text(label, color = c.inkSoft, fontSize = 12.sp)
    }
}

/** The status the launcher shows: the step results marked on this device, or the recorded run when none are (RunResults.status). */
sealed interface LiveStatus {
    data object Passed : LiveStatus
    data object Failed : LiveStatus
    data class InProgress(val marked: Int, val steps: Int) : LiveStatus
    data object Waiting : LiveStatus
}

/** The step results on this device (pass / fail per step id, for every feature), kept between launches. Shared, so the launcher's status follows what is marked. */
private class RunResults(private val context: Context) {
    private val byFeature = mutableStateMapOf<String, Map<String, String>>().apply {
        features.forEach { f -> put(f.id, prefs(f.id).all.mapNotNull { (k, v) -> (v as? String)?.let { k to it } }.toMap()) }
    }

    private fun prefs(featureId: String) = context.getSharedPreferences("stepResults.$featureId", Context.MODE_PRIVATE)

    fun results(f: FeatureInfo): Map<String, String> = byFeature[f.id] ?: emptyMap()

    fun toggle(f: FeatureInfo, stepId: String, verdict: String) {
        val results = results(f).toMutableMap()
        if (results[stepId] == verdict) results.remove(stepId) else results[stepId] = verdict
        byFeature[f.id] = results
        prefs(f.id).edit().apply { if (results[stepId] == null) remove(stepId) else putString(stepId, verdict) }.apply()
    }

    /** Every step marked pass is Passed, any fail is Failed, some marked is "n of m"; with nothing marked, the recorded iPhone run (TESTS.md). */
    fun status(f: FeatureInfo): LiveStatus {
        val results = results(f)
        return when {
            results.values.contains("fail") -> LiveStatus.Failed
            f.steps.isNotEmpty() && f.steps.all { results[it.id] == "pass" } -> LiveStatus.Passed
            results.isNotEmpty() -> LiveStatus.InProgress(results.size, f.steps.size)
            f.passedOn != null -> LiveStatus.Passed
            else -> LiveStatus.Waiting
        }
    }
}

@Composable
private fun FeatureScreen(feature: FeatureInfo, run: RunResults, onBack: () -> Unit, onStart: (AndroidEntry) -> Unit) {
    val c = LocalDemoColors.current
    val context = LocalContext.current
    val results = run.results(feature)
    var copied by remember { mutableStateOf(false) }
    val entries = androidEntries(feature.id)

    LazyColumn(
        Modifier.fillMaxSize().background(c.paper).safeDrawingPadding(),
        contentPadding = androidx.compose.foundation.layout.PaddingValues(start = 16.dp, end = 16.dp, bottom = 24.dp),
        verticalArrangement = Arrangement.spacedBy(10.dp),
    ) {
        item {
            Row(Modifier.height(56.dp), verticalAlignment = Alignment.CenterVertically) {
                IconButton(onClick = onBack) { Icon(Icons.AutoMirrored.Filled.ArrowBack, contentDescription = "Back", tint = c.ink) }
                Text(feature.id, color = c.ink, fontSize = 21.sp, fontWeight = FontWeight.Medium)
            }
        }
        item {
            Column(Modifier.fillMaxWidth().background(c.sunken, RoundedCornerShape(18.dp)).padding(14.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    FeatureIdTag(feature.id); DirectionBadge(feature.direction); Spacer(Modifier.weight(1f)); StatusPill(run.status(feature))
                }
                Text(feature.title, color = c.ink, fontSize = 20.sp, fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 8.dp))
                Text(feature.summary, color = c.ink, fontSize = 14.sp, modifier = Modifier.padding(top = 6.dp))
                Row(
                    Modifier.padding(top = 10.dp).fillMaxWidth().background(c.paper, RoundedCornerShape(12.dp)).padding(10.dp),
                    verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(10.dp),
                ) {
                    OneNativeMark(22.dp)
                    Text("Open ${feature.id} in the iPhone demo to compare. The steps are the iPhone run's; on Android each Start says what it shows.", color = c.inkSoft, fontSize = 12.5.sp)
                }
            }
        }
        item { SectionLabel("Start") }
        if (entries.isEmpty()) item { Text("This feature has no Android side yet: the Android app of the round trip (Bark) is not part of this demo, so there is nothing to start here. Run it on the iPhone.", color = c.inkSoft, fontSize = 13.sp) }
        items(entries) { entry ->
            Column(
                Modifier.fillMaxWidth().background(c.accent, RoundedCornerShape(28.dp)).clickable { onStart(entry) }.padding(horizontal = 20.dp, vertical = 12.dp),
            ) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text(entry.title, color = Color.White, fontSize = 16.sp, fontWeight = FontWeight.SemiBold, modifier = Modifier.weight(1f))
                    Icon(Icons.AutoMirrored.Filled.KeyboardArrowRight, contentDescription = null, tint = Color.White)
                }
                Text(entry.what, color = Color.White.copy(alpha = 0.85f), fontSize = 12.5.sp)
            }
        }
        item {
            Row(verticalAlignment = Alignment.CenterVertically) {
                SectionLabel("Steps"); Spacer(Modifier.weight(1f))
                Text("${results.size} of ${feature.steps.size}", color = c.inkSoft, fontSize = 12.sp)
            }
            LinearProgressIndicator(
                progress = { results.size.toFloat() / maxOf(feature.steps.size, 1) },
                modifier = Modifier.fillMaxWidth().padding(top = 6.dp), color = c.pass, trackColor = c.sunken,
            )
        }
        itemsIndexed(feature.steps) { index, step -> StepCard(index + 1, step, results[step.id]) { run.toggle(feature, step.id, it) } }
        item {
            TextButton(
                onClick = {
                    val rows = feature.steps.joinToString("\n") { s -> "| ${s.id.substringBefore(" ")} | ${s.whatToDo} | ${s.whatYouShouldSee} | ${results[s.id] ?: ""} | Android |" }
                    (context.getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager).setPrimaryClip(ClipData.newPlainText("TESTS.md rows", rows))
                    copied = true
                },
                modifier = Modifier.fillMaxWidth().background(c.surface, RoundedCornerShape(14.dp)).border(BorderStroke(1.dp, c.hairline), RoundedCornerShape(14.dp)),
            ) { Text(if (copied) "Copied" else "Copy results for TESTS.md", color = c.accent, fontWeight = FontWeight.SemiBold) }
        }
    }
}

@Composable
private fun SectionLabel(text: String) {
    Text(text.uppercase(), color = LocalDemoColors.current.inkSoft, fontSize = 12.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 0.7.sp, modifier = Modifier.padding(top = 6.dp))
}

@Composable
private fun StepCard(number: Int, step: StepInfo, verdict: String?, mark: (String) -> Unit) {
    val c = LocalDemoColors.current
    Card(shape = RoundedCornerShape(16.dp), colors = CardDefaults.cardColors(containerColor = c.surface), elevation = CardDefaults.cardElevation(defaultElevation = 1.dp)) {
        Column(Modifier.padding(13.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                Box(Modifier.size(22.dp).background(c.ink, CircleShape), contentAlignment = Alignment.Center) {
                    Text("$number", color = c.paper, fontSize = 11.sp, fontWeight = FontWeight.Bold)
                }
                Text(step.id, color = c.ink, fontSize = 14.sp, fontWeight = FontWeight.SemiBold)
            }
            Label("What to do", Modifier.padding(top = 8.dp))
            Text(step.whatToDo, color = c.ink, fontSize = 13.5.sp)
            Label("What you should see", Modifier.padding(top = 7.dp))
            Text(step.whatYouShouldSee, color = c.ink, fontSize = 13.5.sp)
            Row(Modifier.padding(top = 10.dp), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                Verdict("Pass", verdict == "pass", c.pass, c.passSoft, Modifier.weight(1f)) { mark("pass") }
                Verdict("Fail", verdict == "fail", c.fail, c.failSoft, Modifier.weight(1f)) { mark("fail") }
            }
        }
    }
}

@Composable
private fun Label(text: String, modifier: Modifier = Modifier) {
    Text(text.uppercase(), color = LocalDemoColors.current.inkFaint, fontSize = 10.5.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 0.6.sp, modifier = modifier)
}

@Composable
private fun Verdict(title: String, on: Boolean, fore: Color, back: Color, modifier: Modifier, onClick: () -> Unit) {
    val c = LocalDemoColors.current
    Box(modifier.background(if (on) back else c.sunken, RoundedCornerShape(10.dp)).clickable(onClick = onClick).padding(vertical = 8.dp), contentAlignment = Alignment.Center) {
        Text(title, color = if (on) fore else c.inkSoft, fontSize = 13.sp, fontWeight = FontWeight.SemiBold)
    }
}
