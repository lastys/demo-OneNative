// onenative:generated-runtime
package com.onenative.formatskit.screens

import com.onenative.formatskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxScope
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyListScope
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.Job
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.FlowCollector
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.emitAll
import kotlinx.coroutines.flow.filter
import kotlinx.coroutines.flow.flow
import kotlinx.coroutines.flow.launchIn
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.onEach

// The outlets of a controller whose own code runs: views that hold what the code sets, which the controller's screen shows, and that send what the user does on the screen.

/** `UIActivityIndicatorView`: whether it turns. */
class UIActivityIndicatorView(style: Any? = null) : UIView() {
    enum class Style { medium, large, gray, white, whiteLarge }

    var style: Any? = style
    var color: UIColor? by mutableStateOf(null)
    var hidesWhenStopped: Boolean = true
    var isAnimating: Boolean by mutableStateOf(false)

    fun startAnimating() { isAnimating = true }
    fun stopAnimating() { isAnimating = false }
}

/** RxCocoa's `ControlProperty`: what a control holds, now and after each change by the user; and a sink that sets it. */
class ControlProperty<T>(private val read: () -> T, private val write: (T) -> Unit, private val changes: Flow<Any?>) : Flow<T> {
    override suspend fun collect(collector: FlowCollector<T>) {
        collector.emit(read())
        changes.collect { collector.emit(read()) }
    }

    fun onNext(value: T) = write(value)
    fun accept(value: T) = write(value)
}

private fun UIControl.changes(): Flow<Any?> = events.filter { it == UIControl.Event.editingChanged || it == UIControl.Event.valueChanged }


@get:JvmName("textFieldText") val Reactive<UITextField>.text: ControlProperty<String?> get() = ControlProperty({ base.text ?: "" }, { base.text = it }, base.changes())

fun <T> Flow<T>.bind(to: ControlProperty<T>): Job = onEach { to.onNext(it) }.launchIn(AppScope)

val ControlProperty<String?>.orEmpty: Flow<String> get() = map { it ?: "" }


@get:JvmName("switchIsOn") val Reactive<UISwitch>.isOn: ControlProperty<Boolean> get() = ControlProperty({ base.isOn }, { base.isOn = it }, base.changes())


@get:JvmName("sliderValue") val Reactive<UISlider>.value: ControlProperty<Float> get() = ControlProperty({ base.value }, { base.value = it }, base.changes())


@get:JvmName("indicatorIsAnimating") val Reactive<UIActivityIndicatorView>.isAnimating: Binder<Boolean> get() = Binder { base.isAnimating = it }


@get:JvmName("tableItemSelected") val Reactive<UITableView>.itemSelected: Flow<IndexPath> get() = base.selected

/** `items.bind(to: tableView.rx.items(cellIdentifier: "cell")) { row, item, cell in … }`. */

@Suppress("UNCHECKED_CAST") fun <T> Flow<List<T>>.bindItems(table: UITableView, configure: (Int, T, UITableViewCell) -> Unit): Job = onEach { items ->
    table.fill = { row, cell -> configure(row, table.rows[row] as T, cell) }
    table.rows = items
    table.reloadData()
}.launchIn(AppScope)

// -- layout anchors --

class NSLayoutAnchor(internal val view: UIView, internal val attribute: ConstraintAttribute) {
    private fun to(other: NSLayoutAnchor, relation: ConstraintRelation, constant: Number, multiplier: Number) =
        Constraint(view, listOf(attribute), relation, ConstraintItem(other.view, listOf(other.attribute))).change { it.constant = constant; it.multiplier = multiplier.toFloat() }

    fun constraint(equalTo: NSLayoutAnchor, constant: Number = 0, multiplier: Number = 1): Constraint = to(equalTo, ConstraintRelation.equal, constant, multiplier)

    @JvmName("atLeast") fun constraint(greaterThanOrEqualTo: NSLayoutAnchor, constant: Number = 0): Constraint = to(greaterThanOrEqualTo, ConstraintRelation.greaterThanOrEqual, constant, 1)

    @JvmName("atMost") fun constraint(lessThanOrEqualTo: NSLayoutAnchor, constant: Number = 0, @Suppress("UNUSED_PARAMETER") unused: Unit = Unit): Constraint = to(lessThanOrEqualTo, ConstraintRelation.lessThanOrEqual, constant, 1)
    fun constraint(equalToConstant: Number): Constraint = Constraint(view, listOf(attribute), ConstraintRelation.equal, equalToConstant)
}

/** An anchor's constraint is a constraint of SnapKit.kt: `NSLayoutConstraint.activate([...])` makes each one its view's, and it lays the view out from then on (remaining-issues 261). */
typealias NSLayoutConstraint = Constraint

val UIView.leadingAnchor get() = NSLayoutAnchor(this, ConstraintAttribute.leading)
val UIView.trailingAnchor get() = NSLayoutAnchor(this, ConstraintAttribute.trailing)
val UIView.leftAnchor get() = NSLayoutAnchor(this, ConstraintAttribute.left)
val UIView.rightAnchor get() = NSLayoutAnchor(this, ConstraintAttribute.right)
val UIView.topAnchor get() = NSLayoutAnchor(this, ConstraintAttribute.top)
val UIView.bottomAnchor get() = NSLayoutAnchor(this, ConstraintAttribute.bottom)
val UIView.centerXAnchor get() = NSLayoutAnchor(this, ConstraintAttribute.centerX)
val UIView.centerYAnchor get() = NSLayoutAnchor(this, ConstraintAttribute.centerY)
val UIView.widthAnchor get() = NSLayoutAnchor(this, ConstraintAttribute.width)
val UIView.heightAnchor get() = NSLayoutAnchor(this, ConstraintAttribute.height)

// -- what a screen reads and writes --

/** The text of a field as its screen shows it; the user's typing sends `editingChanged`. */
var UITextField.typed: String
    get() = text ?: ""
    set(value) { text = value; sendActions(UIControl.Event.editingChanged) }

var UISwitch.switched: Boolean
    get() = isOn
    set(value) { isOn = value; sendActions(UIControl.Event.valueChanged) }

var UISlider.slid: Float
    get() = value
    set(value) { this.value = value; sendActions(UIControl.Event.valueChanged) }

val UILabel.shown: String get() = text ?: ""
val UIButton.shownTitle: String get() = title(UIControl.State.normal) ?: ""

/** The keyboard's action key: UIKit sends both, and closes the keyboard. */
fun UITextField.endOnExit() {
    sendActions(UIControl.Event.editingDidEndOnExit)
    sendActions(UIControl.Event.editingDidEnd)
}

/** What the controller's code does to any of its views: how opaque it is, whether it is hidden, and the swipes and pans it adds (remaining-issues 336). */
fun Modifier.outlet(view: UIView): Modifier = if (view.isHidden) alpha(0f).clearAndSetSemantics { } else alpha(view.alpha).drags(view)

/** The touches on the controller's own view, for the recognizers its code adds (a tap beside the fields closes the keyboard; a swipe or a pan, remaining-issues 336). */

@Composable fun Modifier.controllerView(controller: UIViewController): Modifier {
    val focus = LocalFocusManager.current
    return pointerInput(controller) {
        detectTapGestures { controller.view.gestureRecognizers.filterIsInstance<UITapGestureRecognizer>().forEach { it.fire(); focus.clearFocus() } }
    }.drags(controller.view)
}

/** The views the class of a button adds to itself (a progress indicator over its title). */

@Composable fun BoxScope.OutletSubviews(view: UIView) {
    for (added in view.subviews) {
        if (added.isHidden) continue
        Box(Modifier.matchParentSize().alpha(added.alpha).background(added.backgroundColor?.toCompose() ?: Color.Transparent), contentAlignment = Alignment.Center) {
            if (added is UIActivityIndicatorView && added.isAnimating) CircularProgressIndicator(Modifier.padding(4.dp))
            OutletSubviews(added)
        }
    }
}

/** `items.bind(to: tableView.rx.items(cellIdentifier: "note", cellType: NoteCell.self)) { row, item, cell in … }`: the storyboard's cells. */

@Suppress("UNCHECKED_CAST") fun <T, C : UITableViewCell> Flow<List<T>>.bindItems(table: UITableView, cellType: kotlin.reflect.KClass<C>, configure: (Int, T, C) -> Unit): Job = bindItems(table) { row, item: T, cell -> configure(row, item, cell as C) }

/** What the cell's class sets on a view behind what the view shows (remaining-issues 333). */
fun Modifier.outletBackground(view: UIView): Modifier = view.backgroundColor?.let { background(it.toCompose()) } ?: this

/**
 * The rows of a table outlet whose prototype cell has a class of the project (remaining-issues 333): each cell is an object of that class, made by [make], which the table's data source (or the closure RxCocoa
 * fills it with) sets, and [row] is the storyboard's cell showing its outlets. A cell of another class is its text.
 */
fun LazyListScope.outletRows(table: UITableView, identifier: String, make: () -> UITableViewCell, row: @Composable (UITableViewCell) -> Unit) {
    val filled = table.filled
    table.prototypes[identifier] = make
    val source = table.dataSource
    if (source == null) {
        items(table.rows.size) { index ->
            OutletRow(table, IndexPath(row = index, section = 0), remember(filled, index) { table.prototype(identifier)!!.also { table.fill?.invoke(index, it) } }, row)
        }
        return
    }
    for (section in 0 until source.numberOfSections(table)) {
        source.tableViewTitleForHeaderInSection(table, section)?.let { title -> item { OutletSectionTitle(title) } }
        items(source.tableViewNumberOfRowsInSection(table, section)) { index ->
            val at = IndexPath(row = index, section = section)
            OutletRow(table, at, remember(filled, at) { table.cell(at) }, row)
        }
        source.tableViewTitleForFooterInSection(table, section)?.let { title -> item { OutletSectionTitle(title) } }
    }
}


@Composable private fun OutletSectionTitle(title: String) = Text(title, Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 6.dp), fontWeight = androidx.compose.ui.text.font.FontWeight.SemiBold)


@Composable private fun OutletRow(table: UITableView, at: IndexPath, cell: UITableViewCell, row: @Composable (UITableViewCell) -> Unit) {
    val height = (table.delegate as? UITableViewDelegate)?.tableViewHeightForRowAt(table, at) ?: table.rowHeight
    Box(
        (if (height > 0f) Modifier.fillMaxWidth().height(height.dp) else Modifier.fillMaxWidth().heightIn(min = 44.dp))
            .background((cell.contentView.backgroundColor ?: cell.backgroundColor)?.toCompose() ?: Color.Transparent)
            .clickable(enabled = table.allowsSelection) { table.tapped(at, cell) },
        contentAlignment = Alignment.CenterStart, propagateMinConstraints = true,
    ) {
        row(cell)
    }
}

/** The rows of a table outlet: the text of each cell in the colours its code gave it. */
fun LazyListScope.outletRows(table: UITableView) {
    val filled = table.filled
    items(table.rows.size) { row ->
        val cell = remember(filled, row) { UITableViewCell().also { table.fill?.invoke(row, it) } }
        Column(
            Modifier.fillMaxWidth().background(cell.backgroundColor?.toCompose() ?: Color.Transparent)
                .clickable(enabled = table.allowsSelection) { table.selected.tryEmit(IndexPath(row = row, section = 0)) }
                .heightIn(min = (if (table.rowHeight > 0f) table.rowHeight else 44f).dp).padding(horizontal = 16.dp, vertical = 12.dp),
        ) {
            cell.textLabel?.let { label -> Text(label.text ?: "", color = label.textColor?.toCompose() ?: Color.Unspecified) }
            cell.detailTextLabel?.text?.let { Text(it, color = cell.detailTextLabel?.textColor?.toCompose() ?: Color.Unspecified) }
        }
    }
}
