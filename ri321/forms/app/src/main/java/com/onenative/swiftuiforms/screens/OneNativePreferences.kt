// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.FocusManager
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.layout.positionInWindow
import androidx.compose.ui.node.CompositionLocalConsumerModifierNode
import androidx.compose.ui.node.GlobalPositionAwareModifierNode
import androidx.compose.ui.node.ModifierNodeElement
import androidx.compose.ui.node.TraversableNode
import androidx.compose.ui.node.TraversableNode.Companion.TraverseDescendantsAction
import androidx.compose.ui.node.currentValueOf
import androidx.compose.ui.node.requireDensity
import androidx.compose.ui.node.traverseAncestors
import androidx.compose.ui.node.traverseDescendants
import androidx.compose.ui.platform.LocalFocusManager
import kotlinx.coroutines.launch

/** SwiftUI's `PreferenceKey`: a value views hand up to the views around them. [reduce] joins what several of them hand up, in the order they are in. */
interface PreferenceKey<V> {
    val defaultValue: V

    fun reduce(value: V, nextValue: () -> V): V
}

/** What a `GeometryReader` behind or over the view would read, in dp. */
class MeasuredGeometry internal constructor(private val coordinates: LayoutCoordinates, private val density: Float, private val space: (String) -> LayoutCoordinates?) {
    val size: CGSize get() = CGSize(coordinates.size.width / density, coordinates.size.height / density)
    val localFrame: CGRect get() = CGRect(CGPoint.zero, size)
    val globalFrame: CGRect get() = at(coordinates.positionInWindow())

    /** `frame(in: .named(name))`; the global frame when no view around has the name, as in SwiftUI. */
    fun namedFrame(name: String): CGRect = space(name)?.let { at(it.localPositionOf(coordinates, Offset.Zero)) } ?: globalFrame

    private fun at(corner: Offset) = CGRect(CGPoint(corner.x / density, corner.y / density), size)
}

private object Reports
private object Readers
private object Spaces

/** SwiftUI's `.preference(key:value:)`. It stands for what the views inside hand up under the key. */
fun <V> Modifier.preference(key: PreferenceKey<V>, value: V): Modifier = this then ReportElement(key, value, null)

/** `.preference(key:value:)` on a clear view in a `GeometryReader` behind this one: a value read from where this view is and how large. */
fun <V> Modifier.measuredPreference(key: PreferenceKey<V>, value: (geometry: MeasuredGeometry) -> V): Modifier = this then ReportElement(key, null, value)

/** SwiftUI's `.onPreferenceChange(_:perform:)`: [action] gets the value once and then each time it is another. */
fun <V> Modifier.onPreferenceChange(key: PreferenceKey<V>, action: PreferenceReader.(V) -> Unit): Modifier = this then ReaderElement(key, action)

/** SwiftUI's `.coordinateSpace(name:)`. */
fun Modifier.coordinateSpace(name: String): Modifier = this then SpaceElement(name)

private data class ReportElement<V>(val key: PreferenceKey<V>, val constant: V?, val measured: ((MeasuredGeometry) -> V)?) : ModifierNodeElement<ReportNode<V>>() {
    override fun create() = ReportNode(key, constant, measured)
    override fun update(node: ReportNode<V>) = node.become(key, constant, measured)
}

private class ReportNode<V>(var key: PreferenceKey<V>, private var constant: V?, private var measured: ((MeasuredGeometry) -> V)?) : Modifier.Node(), TraversableNode, GlobalPositionAwareModifierNode {
    override val traverseKey: Any get() = Reports
    private var place: LayoutCoordinates? = null
    private var held: List<V> = emptyList()   // one value, or none before it is measured

    val value: List<V> get() = held

    override fun onAttach() = read()

    override fun onDetach() {
        held = emptyList()
        place = null
        tell()
    }

    override fun onGloballyPositioned(coordinates: LayoutCoordinates) {
        place = coordinates
        if (measured != null) read()
    }

    fun become(key: PreferenceKey<V>, constant: V?, measured: ((MeasuredGeometry) -> V)?) {
        val another = key != this.key
        if (another) { held = emptyList(); tell() }
        this.key = key
        this.constant = constant
        this.measured = measured
        read()
    }

    @Suppress("UNCHECKED_CAST")
    private fun read() {
        val from = measured
        val now = if (from == null) constant as V else {
            val coordinates = place?.takeIf { it.isAttached } ?: return
            from(MeasuredGeometry(coordinates, requireDensity().density, ::space))
        }
        if (held.isNotEmpty() && held[0] == now) return
        held = listOf(now)
        tell()
    }

    private fun space(name: String): LayoutCoordinates? {
        var found: LayoutCoordinates? = null
        traverseAncestors(Spaces) { node -> (node as SpaceNode).name != name || run { found = node.place?.takeIf { it.isAttached }; false } }
        return found
    }

    private fun tell() = traverseAncestors(Readers) { reader ->
        (reader as ReaderNode<*>).let { if (it.key == key) it.changed() }
        true
    }
}

/** What the action of `onPreferenceChange` may ask for. */
class PreferenceReader internal constructor(private val focus: () -> FocusManager) {
    fun hideKeyboard() = focus().clearFocus()
}

private data class ReaderElement<V>(val key: PreferenceKey<V>, val action: PreferenceReader.(V) -> Unit) : ModifierNodeElement<ReaderNode<V>>() {
    override fun create() = ReaderNode(key, action)
    override fun update(node: ReaderNode<V>) = node.become(key, action)
}

private class ReaderNode<V>(var key: PreferenceKey<V>, private var action: PreferenceReader.(V) -> Unit) : Modifier.Node(), TraversableNode, CompositionLocalConsumerModifierNode {
    private val reader = PreferenceReader { currentValueOf(LocalFocusManager) }
    override val traverseKey: Any get() = Readers
    private var given: List<V> = emptyList()
    private var asked = false

    override fun onAttach() {
        given = emptyList()
        asked = false
        changed()
    }

    fun become(key: PreferenceKey<V>, action: PreferenceReader.(V) -> Unit) {
        this.action = action
        if (this.key == key) return
        this.key = key
        given = emptyList()
        changed()
    }

    /** The values are joined after the pass that changed them, so views that change together are read once. */
    fun changed() {
        if (asked) return
        asked = true
        coroutineScope.launch {
            asked = false
            val now = joined()
            if (given.isNotEmpty() && given[0] == now) return@launch
            given = listOf(now)
            reader.action(now)
        }
    }

    @Suppress("UNCHECKED_CAST")
    private fun joined(): V {
        val values = mutableListOf<V>()
        traverseDescendants(Reports) { node ->
            node as ReportNode<*>
            if (node.key == key) {
                values += node.value as List<V>
                TraverseDescendantsAction.SkipSubtreeAndContinueTraversal
            } else TraverseDescendantsAction.ContinueTraversal
        }
        return if (values.isEmpty()) key.defaultValue else values.reduce { value, next -> key.reduce(value) { next } }
    }
}

private data class SpaceElement(val name: String) : ModifierNodeElement<SpaceNode>() {
    override fun create() = SpaceNode(name)
    override fun update(node: SpaceNode) { node.name = name }
}

private class SpaceNode(var name: String) : Modifier.Node(), TraversableNode, GlobalPositionAwareModifierNode {
    override val traverseKey: Any get() = Spaces
    var place: LayoutCoordinates? = null

    override fun onGloballyPositioned(coordinates: LayoutCoordinates) { place = coordinates }
    override fun onDetach() { place = null }
}
