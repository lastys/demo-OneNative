// onenative:generated-runtime
package com.onenative.headerskit.screens

import com.onenative.headerskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.filter
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectHorizontalDragGestures
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.width
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.pulltorefresh.PullToRefreshBox
import androidx.compose.ui.draw.clipToBounds
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.unit.IntOffset
import kotlin.math.roundToInt
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.text.BasicText
import androidx.compose.runtime.Composable
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.getValue
import androidx.compose.runtime.key
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.runtime.snapshots.Snapshot
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlin.reflect.KClass

// Tables and collections whose rows come from a data source, as UIKit has them. Each cell is a view the app's code makes and fills; the ones on the screen are kept until `reloadData()`, and a cell that left the
// screen long ago is made again when it comes back. A row shows its swipe actions when it is dragged across, and a table with a refresh control refreshes when it is pulled down at its top
// (remaining-issues 261). Not carried: editing and moving rows, a full swipe that does the first action by itself, sections that stay at the top while their rows scroll, and the animation of inserted
// and deleted rows.

interface UIScrollViewDelegate {
    fun scrollViewDidScroll(scrollView: UIScrollView) {}
    fun scrollViewWillBeginDragging(scrollView: UIScrollView) {}
    fun scrollViewDidEndDecelerating(scrollView: UIScrollView) {}
}

interface UITableViewDataSource {
    fun numberOfSections(`in`: UITableView): Int = 1
    fun tableViewNumberOfRowsInSection(tableView: UITableView, section: Int): Int
    fun tableViewCellForRowAt(tableView: UITableView, indexPath: IndexPath): UITableViewCell
    fun tableViewTitleForHeaderInSection(tableView: UITableView, section: Int): String? = null
    fun tableViewTitleForFooterInSection(tableView: UITableView, section: Int): String? = null
}

interface UITableViewDelegate  : UIScrollViewDelegate {
    fun tableViewDidSelectRowAt(tableView: UITableView, indexPath: IndexPath) {}
    fun tableViewWillDisplayForRowAt(tableView: UITableView, cell: UITableViewCell, indexPath: IndexPath) {}
    fun tableViewHeightForRowAt(tableView: UITableView, indexPath: IndexPath): Float = tableView.rowHeight
    fun tableViewEstimatedHeightForRowAt(tableView: UITableView, indexPath: IndexPath): Float = tableView.estimatedRowHeight
    fun tableViewHeightForHeaderInSection(tableView: UITableView, section: Int): Float = UITableView.automaticDimension
    fun tableViewHeightForFooterInSection(tableView: UITableView, section: Int): Float = UITableView.automaticDimension
    fun tableViewViewForHeaderInSection(tableView: UITableView, section: Int): UIView? = null
    fun tableViewViewForFooterInSection(tableView: UITableView, section: Int): UIView? = null
    fun tableViewLeadingSwipeActionsConfigurationForRowAt(tableView: UITableView, indexPath: IndexPath): UISwipeActionsConfiguration? = null
    fun tableViewTrailingSwipeActionsConfigurationForRowAt(tableView: UITableView, indexPath: IndexPath): UISwipeActionsConfiguration? = null
}

/** `UIContextualAction`: a button a row shows when it is swiped; its handler is told when the action is done, and the row closes then. */
class UIContextualAction(val style: Style, var title: String?, val handler: (UIContextualAction, UIView, (Boolean) -> Unit) -> Unit) {
    enum class Style { normal, destructive }

    var backgroundColor: UIColor? = null
    var image: UIImage? = null
}

/** `UISwipeActionsConfiguration`: the actions of one side of a row, the first nearest the edge. A full swipe is not carried: a row opens as far as its buttons. */
class UISwipeActionsConfiguration(val actions: List<UIContextualAction>) {
    var performsFirstActionWithFullSwipe: Boolean = true
}

/** `UIRefreshControl`: the spinner at the top of a table. A pull at the top starts it and sends `valueChanged`; the app's code ends it. */
open class UIRefreshControl  : UIControl() {
    var isRefreshing: Boolean by mutableStateOf(false)
        private set
    var attributedTitle: Any? = null

    open fun beginRefreshing() { isRefreshing = true }
    open fun endRefreshing() { isRefreshing = false }
}

/** `UITableViewController`: a controller whose view is its table, and which is the table's data source and delegate. With no rows of its own it has none, as in UIKit. */
open class UITableViewController(val style: UITableView.Style = UITableView.Style.plain) : UIViewController(), UITableViewDataSource, UITableViewDelegate {
    private var table: UITableView? = null
    var tableView: UITableView
        get() = table ?: UITableView(UIWindow.screen(), style).also { made -> table = made; made.dataSource = this; made.delegate = this }
        set(value) { table = value }
    var refreshControl: UIRefreshControl?
        get() = tableView.refreshControl
        set(value) { tableView.refreshControl = value }
    var clearsSelectionOnViewWillAppear: Boolean = true

    override val view: UIView get() { loadIfNeeded(); return tableView }

    override fun viewWillAppear(animated: Boolean) {
        if (clearsSelectionOnViewWillAppear) tableView.indexPathForSelectedRow?.let { tableView.deselectRow(it, animated) }
    }

    override fun tableViewNumberOfRowsInSection(tableView: UITableView, section: Int): Int = 0
    override fun tableViewCellForRowAt(tableView: UITableView, indexPath: IndexPath): UITableViewCell = UITableViewCell()
}

/** How wide one swipe action is (dp). */
private const val swipeButtonWidth = 80f

/** The place of a row or an item: its section, and its number in the section. */
data class IndexPath(val row: Int, val section: Int) {
    val item: Int get() = row
}

/** The cells that are shown, and some that were: by what they stand for. */
private class ShownCells<K, V>(private val limit: Int = 48) {
    private val kept = object : LinkedHashMap<K, V>(16, 0.75f, true) {
        override fun removeEldestEntry(eldest: MutableMap.MutableEntry<K, V>?): Boolean = size > limit
    }

    operator fun get(key: K): V? = kept[key]
    fun of(key: K, make: () -> V): V = kept[key] ?: make().also { kept[key] = it }
    fun entries(): List<Pair<K, V>> = kept.entries.map { it.key to it.value }
    fun clear() = kept.clear()

    /** Keeps each view under the key its thing has now; one whose thing is gone, or is to be filled again, is let go. */
    fun rekey(next: (K) -> K?) {
        val were = entries()
        kept.clear()
        for ((key, value) in were) next(key)?.let { kept[it] = value }
    }
}

/** What `register(X.self, …)` was given, as what makes one: the class's own initializer, called as UIKit calls it. */
internal fun makeView(type: KClass<*>, vararg arguments: Any?): Any {
    val constructor = type.java.constructors.firstOrNull { c ->
        c.parameterTypes.size == arguments.size && c.parameterTypes.zip(arguments).all { (wanted, given) -> given == null || wanted.isInstance(given) }
    } ?: type.java.constructors.first { it.parameterTypes.isEmpty() }
    return if (constructor.parameterTypes.isEmpty()) constructor.newInstance() else constructor.newInstance(*arguments)
}

/**
 * `UITableView`: a header, sections of rows, and a footer. A row is as high as `rowHeight` or the delegate says; with `automaticDimension` as its constraints make it. The rows of a table that RxCocoa fills
 * (`bindItems`) are in [rows].
 */
open class UITableView(frame: CGRect = CGRect(), val style: Style = Style.plain) : UIScrollView(frame), HostedContent {
    enum class Style { plain, grouped, insetGrouped }
    enum class SeparatorStyle { none, singleLine, singleLineEtched }
    enum class RowAnimation { fade, right, left, top, bottom, none, middle, automatic }

    companion object { const val automaticDimension : Float = -1f }

    internal var rows: List<Any?> by mutableStateOf(emptyList())
    internal var fill: ((Int, UITableViewCell) -> Unit)? = null
    internal var filled: Int by mutableStateOf(0)
    internal val selected = kotlinx.coroutines.flow.MutableSharedFlow<IndexPath>(extraBufferCapacity = 16)

    var dataSource: UITableViewDataSource? = null
    var refreshControl: UIRefreshControl? by mutableStateOf(null)
    var rowHeight: Float = automaticDimension
    var estimatedRowHeight: Float = automaticDimension
    var sectionHeaderHeight: Float = automaticDimension
    var sectionFooterHeight: Float = automaticDimension
    var allowsSelection: Boolean = true
    var insetsContentViewsToSafeArea: Boolean = true
    var separatorStyle: SeparatorStyle by mutableStateOf(SeparatorStyle.singleLine)
    var separatorColor: UIColor? by mutableStateOf(null)
    var separatorInset: UIEdgeInsets = UIEdgeInsets(0f, 16f, 0f, 0f)
    private var header: UIView? by mutableStateOf(null)
    private var footer: UIView? by mutableStateOf(null)
    var tableHeaderView: UIView?
        get() = header
        set(value) { header?.superview = null; header = value; value?.superview = this }
    var tableFooterView: UIView?
        get() = footer
        set(value) { footer?.superview = null; footer = value; value?.superview = this }

    private val classes = HashMap<String, KClass<*>>()
    private val cells = ShownCells<IndexPath, UITableViewCell>()
    private val heights = HashMap<IndexPath, Float>()

    fun register(cellClass: KClass<*>?, forCellReuseIdentifier: String) { if (cellClass == null) classes.remove(forCellReuseIdentifier) else classes[forCellReuseIdentifier] = cellClass }

    /** The storyboard's prototype cells by their identifier (remaining-issues 333). */
    internal val prototypes = HashMap<String, () -> UITableViewCell>()
    internal fun prototype(identifier: String): UITableViewCell? = prototypes[identifier]?.invoke()?.also { it.awakeFromNib() }

    /** Every cell is made new: the table itself keeps the ones it shows. Null for an identifier nothing is registered for, as in UIKit. */
    fun dequeueReusableCell(withIdentifier: String): UITableViewCell? = prototype(withIdentifier) ?:
        classes[withIdentifier]?.let { makeView(it, UITableViewCell.CellStyle.default, withIdentifier) as UITableViewCell }

    fun dequeueReusableCell(withIdentifier: String, @Suppress("UNUSED_PARAMETER") `for`: IndexPath): UITableViewCell = dequeueReusableCell(withIdentifier) ?: UITableViewCell(reuseIdentifier = withIdentifier)

    fun reloadData() { cells.clear(); heights.clear(); filled++ }
    fun reloadRows(at: List<IndexPath>, with: Any? = null) = reloadData()
    /** The rows after a snapshot is applied (OneNativeDiffable.kt): [next] says where a row is now, or null for one that is gone or is to be filled again. */
    internal fun rowsMoved(next: (IndexPath) -> IndexPath?) { cells.rekey(next); heights.clear(); chosen = chosen?.let(next); filled++ }
    fun insertRows(at: List<IndexPath>, with: Any? = null) = reloadData()
    fun deleteRows(at: List<IndexPath>, with: Any? = null) = reloadData()
    fun beginUpdates() {}
    fun endUpdates() {}

    val numberOfSections: Int get() = dataSource?.numberOfSections(this) ?: 0
    fun numberOfRows(inSection: Int): Int = dataSource?.tableViewNumberOfRowsInSection(this, inSection) ?: 0
    fun cellForRow(at: IndexPath): UITableViewCell? = cells[at]
    fun indexPath(`for`: UITableViewCell): IndexPath? = cells.entries().firstOrNull { it.second === `for` }?.first
    val visibleCells: List<UITableViewCell> get() = cells.entries().map { it.second }

    private var chosen: IndexPath? = null
    val indexPathForSelectedRow: IndexPath? get() = chosen
    fun deselectRow(at: IndexPath, animated: Boolean = false) { if (chosen == at) chosen = null; cells[at]?.setSelected(false, animated) }
    fun selectRow(at: IndexPath?, animated: Boolean = false, scrollPosition: Any? = null) { chosen = at; at?.let { cells[it]?.setSelected(true, animated) } }

    internal fun tapped(at: IndexPath, cell: UITableViewCell) {
        if (!allowsSelection) return
        chosen?.let { if (it != at) cells[it]?.setSelected(false, false) }
        chosen = at
        cell.setSelected(true, false)
        selected.tryEmit(at)
        (delegate as? UITableViewDelegate)?.tableViewDidSelectRowAt(this, at)
    }

    override fun contentOffsetDidChange() { (delegate as? UIScrollViewDelegate)?.scrollViewDidScroll(this) }
    override fun draggingDidBegin() { (delegate as? UIScrollViewDelegate)?.scrollViewWillBeginDragging(this) }
    override fun scrollingDidEnd() { (delegate as? UIScrollViewDelegate)?.scrollViewDidEndDecelerating(this) }

    /** One thing of the table's column: its header or footer, a section's, or a row. */
    private class Piece(val id: Any, val row: IndexPath? = null, val view: UIView? = null, val title: String? = null, val isFooter: Boolean = false, val height: Float)

    private fun pieces(): List<Piece> {
        filled   // read, so that a reload lays the table out again
        val source = dataSource
        val rules = delegate as? UITableViewDelegate
        return buildList {
            header?.let { add(Piece("header", view = it, height = automaticDimension)) }
            for (section in 0 until (source?.numberOfSections(this@UITableView) ?: 0)) {
                fun edge(id: String, view: UIView?, title: String?, height: Float, isFooter: Boolean) {
                    if (view != null || title != null) add(Piece("$id$section", view = view, title = title, isFooter = isFooter, height = if (height >= 0f) height else if (view == null) 28f else automaticDimension))
                    else if (height > 0f) add(Piece("$id$section", height = height))
                }
                edge("top", rules?.tableViewViewForHeaderInSection(this@UITableView, section), source!!.tableViewTitleForHeaderInSection(this@UITableView, section), rules?.tableViewHeightForHeaderInSection(this@UITableView, section) ?: sectionHeaderHeight, false)
                for (row in 0 until source.tableViewNumberOfRowsInSection(this@UITableView, section)) {
                    val at = IndexPath(row, section)
                    add(Piece(at, row = at, height = rules?.tableViewHeightForRowAt(this@UITableView, at) ?: rowHeight))
                }
                edge("bottom", rules?.tableViewViewForFooterInSection(this@UITableView, section), source.tableViewTitleForFooterInSection(this@UITableView, section), rules?.tableViewHeightForFooterInSection(this@UITableView, section) ?: sectionFooterHeight, true)
            }
            footer?.let { add(Piece("footer", view = it, height = automaticDimension)) }
        }
    }



    @OptIn(ExperimentalMaterial3Api::class) @Composable override fun Content(size: CGSize) {
        if (size.width <= 0f) return
        val refresh = refreshControl
        if (refresh == null) Pieces(pieces(), size)
        else PullToRefreshBox(isRefreshing = refresh.isRefreshing, onRefresh = { refresh.beginRefreshing(); refresh.sendActions(UIControl.Event.valueChanged) }, modifier = Modifier.fillMaxSize()) {
            Pieces(pieces(), size)
        }
    }


    @Composable private fun Pieces(pieces: List<Piece>, size: CGSize) {
        val sizes = rememberViewSizes()
        val estimate = if (estimatedRowHeight > 0f) estimatedRowHeight else 44f
        val measured = remember(pieces, size.width) { HashMap<Any, Float>() }
        fun heightOf(piece: Piece, exactly: Boolean): Float = when {
            piece.height >= 0f -> piece.height
            !exactly -> measured[piece.id] ?: (piece.view?.frame?.height?.takeIf { it > 0f } ?: estimate)
            else -> measured.getOrPut(piece.id) {
                val view = piece.view ?: cell(piece.row!!)
                sizes.heightOf(view, size.width).takeIf { it > 0f } ?: view.frame.height.takeIf { it > 0f && piece.view != null } ?: 44f
            }
        }
        // What is on the screen, from the top: the heights above are known by the time they have scrolled away.
        val top = contentOffset.y
        var height = 0f
        val visible = buildList {
            for (piece in pieces) {
                val isVisible = height < top + size.height + 100f && height + heightOf(piece, false) > top - 100f
                val pieceHeight = heightOf(piece, isVisible)
                if (isVisible) add(Triple(piece, height, pieceHeight))
                height += pieceHeight
            }
        }
        ScrolledContent(this, size, CGSize(size.width, height)) {
            for ((piece, y, rowHeight) in visible) key(piece.id) {
                val frame = CGRect(0f, y, size.width, rowHeight)
                when {
                    piece.row != null -> Row(piece.row, cell(piece.row), frame)
                    piece.view != null -> UIViewHost(piece.view, Modifier.atFrame(frame))
                    piece.title != null -> SectionTitle(piece.title, piece.isFooter, frame)
                }
            }
        }
    }

    internal fun cell(at: IndexPath): UITableViewCell = cells.of(at) { Snapshot.withoutReadObservation { dataSource!!.tableViewCellForRowAt(this, at) } }


    @Composable private fun Row(at: IndexPath, cell: UITableViewCell, frame: CGRect) {
        val density = LocalDensity.current.density
        val rules = delegate as? UITableViewDelegate
        // how far the row is dragged across (dp): to the left it shows the trailing actions, to the right the leading ones
        var shift by remember(at) { mutableStateOf(0f) }
        var trailing by remember(at) { mutableStateOf<UISwipeActionsConfiguration?>(null) }
        var leading by remember(at) { mutableStateOf<UISwipeActionsConfiguration?>(null) }
        val trailingWidth = (trailing?.actions?.size ?: 0) * swipeButtonWidth
        val leadingWidth = (leading?.actions?.size ?: 0) * swipeButtonWidth
        Box(Modifier.atFrame(frame).clipToBounds()) {
            val shown = if (shift < 0f) trailing else if (shift > 0f) leading else null
            if (shown != null)
                androidx.compose.foundation.layout.Row(Modifier.align(if (shift < 0f) Alignment.CenterEnd else Alignment.CenterStart).fillMaxHeight()) {
                    // UIKit puts the first action nearest the edge
                    for (action in if (shift < 0f) shown.actions.asReversed() else shown.actions) SwipeButton(action, cell) { shift = 0f }
                }
            Box(
                Modifier.fillMaxSize().offset { IntOffset((shift * density).roundToInt(), 0) }
                    .pointerInput(at) {
                        detectHorizontalDragGestures(
                            onDragStart = {
                                if (trailing == null) trailing = rules?.tableViewTrailingSwipeActionsConfigurationForRowAt(this@UITableView, at)?.takeIf { it.actions.isNotEmpty() }
                                if (leading == null) leading = rules?.tableViewLeadingSwipeActionsConfigurationForRowAt(this@UITableView, at)?.takeIf { it.actions.isNotEmpty() }
                            },
                            onDragEnd = { shift = if (shift < -trailingWidth / 2f) -trailingWidth else if (shift > leadingWidth / 2f) leadingWidth else 0f },
                            onDragCancel = { shift = 0f },
                        ) { change, amount ->
                            if (trailingWidth > 0f || leadingWidth > 0f) {
                                shift = (shift + amount / density).coerceIn(-trailingWidth, leadingWidth)
                                change.consume()
                            }
                        }
                    }
                    .clickable(interactionSource = remember { MutableInteractionSource() }, indication = null, enabled = allowsSelection) { if (shift != 0f) shift = 0f else tapped(at, cell) },
            ) {
                UIViewHost(cell, Modifier.fillMaxSize())
                cell.textLabel?.text?.let { text ->
                    BasicText(text, Modifier.align(Alignment.CenterStart).padding(horizontal = 16.dp), style = TextStyle(fontSize = 17.sp, color = (cell.textLabel.textColor ?: UIColor.label).toCompose()))
                }
                if (separatorStyle != SeparatorStyle.none)
                    Box(Modifier.align(Alignment.BottomStart).padding(start = separatorInset.left.dp).fillMaxWidth().height(0.5.dp).background((separatorColor ?: UIColor.separator).toCompose()))
            }
        }
    }

    /** One swipe action: its colour, its title, and its handler, after which the row closes. */

    @Composable private fun SwipeButton(action: UIContextualAction, cell: UITableViewCell, close: () -> Unit) {
        val color = action.backgroundColor ?: if (action.style == UIContextualAction.Style.destructive) UIColor.systemRed else UIColor.systemGray
        Box(
            Modifier.fillMaxHeight().width(swipeButtonWidth.dp).background(color.toCompose()).clickable { action.handler(action, cell) { close() } },
            contentAlignment = Alignment.Center,
        ) {
            BasicText(action.title ?: "", style = TextStyle(fontSize = 15.sp, color = UIColor.white.toCompose()))
        }
    }


    @Composable private fun SectionTitle(title: String, isFooter: Boolean, frame: CGRect) {
        Box(Modifier.atFrame(frame), contentAlignment = Alignment.CenterStart) {
            BasicText(title, Modifier.padding(horizontal = 16.dp), style = TextStyle(fontSize = if (isFooter) 13.sp else 17.sp, fontWeight = if (isFooter) null else FontWeight.SemiBold, color = UIColor.label.toCompose()))
        }
    }
}

// -- collections --

interface UICollectionViewDataSource {
    fun numberOfSections(`in`: UICollectionView): Int = 1
    fun collectionViewNumberOfItemsInSection(collectionView: UICollectionView, section: Int): Int
    fun collectionViewCellForItemAt(collectionView: UICollectionView, indexPath: IndexPath): UICollectionViewCell
    fun collectionViewViewForSupplementaryElementOfKindAt(collectionView: UICollectionView, kind: String, indexPath: IndexPath): UICollectionReusableView = UICollectionReusableView()
}

interface UICollectionViewDelegate  : UIScrollViewDelegate {
    fun collectionViewDidSelectItemAt(collectionView: UICollectionView, indexPath: IndexPath) {}
    fun collectionViewDidDeselectItemAt(collectionView: UICollectionView, indexPath: IndexPath) {}
}

interface UICollectionViewDelegateFlowLayout  : UICollectionViewDelegate {
    private fun flow(layout: UICollectionViewLayout) = layout as UICollectionViewFlowLayout
    fun collectionViewLayoutSizeForItemAt(collectionView: UICollectionView, collectionViewLayout: UICollectionViewLayout, indexPath: IndexPath): CGSize = flow(collectionViewLayout).itemSize
    fun collectionViewLayoutInsetForSectionAt(collectionView: UICollectionView, collectionViewLayout: UICollectionViewLayout, section: Int): UIEdgeInsets = flow(collectionViewLayout).sectionInset
    fun collectionViewLayoutMinimumLineSpacingForSectionAt(collectionView: UICollectionView, collectionViewLayout: UICollectionViewLayout, section: Int): Float = flow(collectionViewLayout).minimumLineSpacing
    fun collectionViewLayoutMinimumInteritemSpacingForSectionAt(collectionView: UICollectionView, collectionViewLayout: UICollectionViewLayout, section: Int): Float = flow(collectionViewLayout).minimumInteritemSpacing
    fun collectionViewLayoutReferenceSizeForHeaderInSection(collectionView: UICollectionView, collectionViewLayout: UICollectionViewLayout, section: Int): CGSize = flow(collectionViewLayout).headerReferenceSize
    fun collectionViewLayoutReferenceSizeForFooterInSection(collectionView: UICollectionView, collectionViewLayout: UICollectionViewLayout, section: Int): CGSize = flow(collectionViewLayout).footerReferenceSize
}

open class UICollectionViewLayout {
    internal var collection: UICollectionView? = null
    open fun invalidateLayout() { collection?.layoutChanged() }

    internal open val scrollsAcross: Boolean get() = false

    /** Where this layout puts the items of [sections] in [room], and how large they are together; [measure] is how large the constraints of an item, header or footer make it in a width. Null for a layout with no rule of its own. */
    internal open fun place(sections: Int, items: (Int) -> Int, room: CGSize, measure: (IndexPath, String?, Float?) -> CGSize): Pair<List<PlacedItem>, CGSize>? = null

    /** What the layout draws behind an item and over it (a list's row and its separator). */

    @Composable internal open fun Behind(item: PlacedItem) {}


    @Composable internal open fun Over(item: PlacedItem) {}
}

/** `UICollectionViewFlowLayout`: items in lines, the lines one after the other in [scrollDirection]. */
open class UICollectionViewFlowLayout  : UICollectionViewLayout() {
    var scrollDirection: UICollectionView.ScrollDirection by mutableStateOf(UICollectionView.ScrollDirection.vertical)
    var itemSize: CGSize by mutableStateOf(CGSize(50f, 50f))
    /** Not zero, or [itemSize] is [automaticSize]: each item is as large as its constraints make it. */
    var estimatedItemSize: CGSize by mutableStateOf(CGSize())
    var minimumInteritemSpacing: Float by mutableStateOf(10f)
    var minimumLineSpacing: Float by mutableStateOf(10f)
    var sectionInset: UIEdgeInsets by mutableStateOf(UIEdgeInsets())
    var headerReferenceSize: CGSize by mutableStateOf(CGSize())
    var footerReferenceSize: CGSize by mutableStateOf(CGSize())

    override val scrollsAcross: Boolean get() = scrollDirection == UICollectionView.ScrollDirection.horizontal

    companion object { val automaticSize : CGSize = CGSize(-1f, -1f) }
}

/** Where a collection puts one item, header or footer. */
internal data class PlacedItem(val at: IndexPath, val kind: String?, val frame: CGRect)

/**
 * The frames UICollectionViewFlowLayout gives: along the scrolling axis the section's header, its inset, the lines and its footer; in a line the items as far apart as fills it, except in the last line, which keeps
 * the distance of the lines before it. A line of one item that has room for no second one has it in the middle.
 */
internal fun flowFrames(
    sections: Int, items: (Int) -> Int, room: CGSize, vertical: Boolean, size: (IndexPath) -> CGSize, inset: (Int) -> UIEdgeInsets, lineSpacing: (Int) -> Float, itemSpacing: (Int) -> Float,
    header: (Int) -> CGSize, footer: (Int) -> CGSize,
): Pair<List<PlacedItem>, CGSize> {
    val placed = mutableListOf<PlacedItem>()
    fun along(it: CGSize) = if (vertical) it.height else it.width
    fun across(it: CGSize) = if (vertical) it.width else it.height
    fun frame(along: Float, across: Float, size: CGSize) = if (vertical) CGRect(across, along, size.width, size.height) else CGRect(along, across, size.width, size.height)
    val breadth = across(room)
    var position = 0f
    for (section in 0 until sections) {
        val top = along(header(section))
        if (top > 0f) placed += PlacedItem(IndexPath(0, section), UICollectionView.elementKindSectionHeader, if (vertical) CGRect(0f, position, breadth, top) else CGRect(position, 0f, top, breadth))
        position += top
        val insets = inset(section)
        val (before, after) = if (vertical) insets.top to insets.bottom else insets.left to insets.right
        val (near, far) = if (vertical) insets.left to insets.right else insets.top to insets.bottom
        position += before
        val width = breadth - near - far
        val least = itemSpacing(section)
        val lines = mutableListOf<List<Pair<IndexPath, CGSize>>>()
        var line = mutableListOf<Pair<IndexPath, CGSize>>()
        var used = 0f
        for (row in 0 until items(section)) {
            val at = IndexPath(row, section)
            val itemSize = size(at)
            if (line.isNotEmpty() && used + least + across(itemSize) > width + 0.01f) { lines += line; line = mutableListOf(); used = 0f }
            used += (if (line.isEmpty()) 0f else least) + across(itemSize)
            line += at to itemSize
        }
        if (line.isNotEmpty()) lines += line
        var gap = least
        lines.forEachIndexed { index, each ->
            val taken = each.sumOf { across(it.second).toDouble() }.toFloat()
            val isLast = index == lines.lastIndex
            if (!isLast && each.size > 1) gap = (width - taken) / (each.size - 1)
            val alone = each.size == 1 && taken * 2 + least > width
            var x = near + if (alone) (width - taken) / 2f else 0f
            val height = each.maxOf { along(it.second) }
            for ((at, itemSize) in each) {
                placed += PlacedItem(at, null, frame(position + (height - along(itemSize)) / 2f, x, itemSize))
                x += across(itemSize) + gap
            }
            position += height + if (isLast) 0f else lineSpacing(section)
        }
        position += after
        val bottom = along(footer(section))
        if (bottom > 0f) placed += PlacedItem(IndexPath(0, section), UICollectionView.elementKindSectionFooter, if (vertical) CGRect(0f, position, breadth, bottom) else CGRect(position, 0f, bottom, breadth))
        position += bottom
    }
    return placed to if (vertical) CGSize(breadth, position) else CGSize(position, breadth)
}

open class UICollectionView(frame: CGRect = CGRect(), collectionViewLayout: UICollectionViewLayout) : UIScrollView(frame), HostedContent {
    enum class ScrollDirection { vertical, horizontal }

    companion object {
        const val elementKindSectionHeader = "UICollectionElementKindSectionHeader"
        const val elementKindSectionFooter = "UICollectionElementKindSectionFooter"
    }

    var collectionViewLayout: UICollectionViewLayout = collectionViewLayout
        set(value) { field = value; value.collection = this; layoutChanged() }
    var dataSource: UICollectionViewDataSource? = null
    var allowsSelection: Boolean = true
    var allowsMultipleSelection: Boolean = false
    private var version: Int by mutableStateOf(0)
    private val classes = HashMap<String, KClass<*>>()
    private val cells = ShownCells<Pair<IndexPath, String?>, UICollectionReusableView>()
    private val chosen = LinkedHashSet<IndexPath>()

    init { collectionViewLayout.collection = this }

    internal fun layoutChanged() { version++ }

    fun register(cellClass: KClass<*>?, forCellWithReuseIdentifier: String) { if (cellClass != null) classes[forCellWithReuseIdentifier] = cellClass }
    fun register(viewClass: KClass<*>?, forSupplementaryViewOfKind: String, withReuseIdentifier: String) { if (viewClass != null) classes["$forSupplementaryViewOfKind/$withReuseIdentifier"] = viewClass }

    fun dequeueReusableCell(withReuseIdentifier: String, @Suppress("UNUSED_PARAMETER") `for`: IndexPath): UICollectionViewCell =
        classes[withReuseIdentifier]?.let { makeView(it, CGRect()) as UICollectionViewCell } ?: UICollectionViewCell()

    fun dequeueReusableSupplementaryView(ofKind: String, withReuseIdentifier: String, @Suppress("UNUSED_PARAMETER") `for`: IndexPath): UICollectionReusableView =
        classes["$ofKind/$withReuseIdentifier"]?.let { makeView(it, CGRect()) as UICollectionReusableView } ?: UICollectionReusableView()

    fun reloadData() { cells.clear(); chosen.clear(); version++ }
    fun reloadItems(at: List<IndexPath>) = reloadData()
    /** The items after a snapshot is applied, as [UITableView.rowsMoved]; headers and footers are made again. */
    internal fun itemsMoved(next: (IndexPath) -> IndexPath?) {
        cells.rekey { (at, kind) -> if (kind == null) next(at)?.let { it to null } else null }
        val were = chosen.toList()
        chosen.clear()
        were.mapNotNullTo(chosen, next)
        version++
    }
    fun insertItems(at: List<IndexPath>) = reloadData()
    fun deleteItems(at: List<IndexPath>) = reloadData()

    val numberOfSections: Int get() = dataSource?.numberOfSections(this) ?: 0
    fun numberOfItems(inSection: Int): Int = dataSource?.collectionViewNumberOfItemsInSection(this, inSection) ?: 0
    fun cellForItem(at: IndexPath): UICollectionViewCell? = cells[at to null] as? UICollectionViewCell
    fun indexPath(`for`: UICollectionViewCell): IndexPath? = cells.entries().firstOrNull { it.second === `for` }?.first?.first
    val visibleCells: List<UICollectionViewCell> get() = cells.entries().mapNotNull { it.second as? UICollectionViewCell }
    val indexPathsForSelectedItems: List<IndexPath>? get() = chosen.toList()

    fun selectItem(at: IndexPath?, animated: Boolean = false, scrollPosition: Any? = null) { if (at != null) { if (!allowsMultipleSelection) chosen.clear(); chosen += at; cellForItem(at)?.isSelected = true } }
    fun deselectItem(at: IndexPath, animated: Boolean = false) { chosen -= at; cellForItem(at)?.isSelected = false }

    private fun tapped(at: IndexPath) {
        if (!allowsSelection) return
        val rules = delegate as? UICollectionViewDelegate
        if (allowsMultipleSelection && at in chosen) { deselectItem(at); rules?.collectionViewDidDeselectItemAt(this, at); return }
        if (!allowsMultipleSelection) for (other in chosen.filter { it != at }) { deselectItem(other); rules?.collectionViewDidDeselectItemAt(this, other) }
        selectItem(at)
        rules?.collectionViewDidSelectItemAt(this, at)
    }

    override val scrollsAcross: Boolean get() = collectionViewLayout.scrollsAcross
    override fun contentOffsetDidChange() { (delegate as? UIScrollViewDelegate)?.scrollViewDidScroll(this) }
    override fun draggingDidBegin() { (delegate as? UIScrollViewDelegate)?.scrollViewWillBeginDragging(this) }
    override fun scrollingDidEnd() { (delegate as? UIScrollViewDelegate)?.scrollViewDidEndDecelerating(this) }

    private fun cell(at: IndexPath, kind: String?): UICollectionReusableView = cells.of(at to kind) {
        // what the code reads while it fills a cell does not make the whole collection fill again
        Snapshot.withoutReadObservation { if (kind == null) dataSource!!.collectionViewCellForItemAt(this, at) else dataSource!!.collectionViewViewForSupplementaryElementOfKindAt(this, kind, at) }
    }


    @Composable override fun Content(size: CGSize) {
        val layout = collectionViewLayout
        if (dataSource == null || size.width <= 0f || size.height <= 0f) return
        val sizes = rememberViewSizes()
        version   // read, so that a reload lays the items out again
        val insets = adjustedContentInset
        val room = CGSize(size.width - insets.left - insets.right, size.height - insets.top - insets.bottom)
        val (placed, content) = layout.place(numberOfSections, { numberOfItems(it) }, room) { at, kind, width ->
            val view = cell(at, kind)
            if (width == null) sizes.sizeOf(view) else CGSize(width, sizes.heightOf(view, width))
        } ?: flow(layout as? UICollectionViewFlowLayout ?: return, size, room, sizes)
        val shown by remember(placed, size) { derivedStateOf { CGRect(contentOffset.x - 50f, contentOffset.y - 50f, size.width + 100f, size.height + 100f).let { window -> placed.filter { it.frame.intersects(window) } } } }
        ScrolledContent(this, size, content) {
            for (item in shown) key(item.at, item.kind) {
                val tap = if (item.kind == null) Modifier.clickable(interactionSource = remember { MutableInteractionSource() }, indication = null, enabled = allowsSelection) { tapped(item.at) } else Modifier
                layout.Behind(item)
                UIViewHost(cell(item.at, item.kind), Modifier.atFrame(item.frame).then(tap))
                layout.Over(item)
            }
        }
    }

    private fun flow(layout: UICollectionViewFlowLayout, size: CGSize, room: CGSize, sizes: ViewSizes): Pair<List<PlacedItem>, CGSize> {
        val rules = delegate as? UICollectionViewDelegateFlowLayout
        val selfSizing = layout.estimatedItemSize != CGSize() || layout.itemSize == UICollectionViewFlowLayout.automaticSize
        return flowFrames(
            numberOfSections, { numberOfItems(it) }, if (scrollsAcross) CGSize(size.width, room.height) else CGSize(room.width, size.height), !scrollsAcross,
            size = { at -> if (selfSizing) sizes.sizeOf(cell(at, null)) else rules?.collectionViewLayoutSizeForItemAt(this, layout, at) ?: layout.itemSize },
            inset = { rules?.collectionViewLayoutInsetForSectionAt(this, layout, it) ?: layout.sectionInset },
            lineSpacing = { rules?.collectionViewLayoutMinimumLineSpacingForSectionAt(this, layout, it) ?: layout.minimumLineSpacing },
            itemSpacing = { rules?.collectionViewLayoutMinimumInteritemSpacingForSectionAt(this, layout, it) ?: layout.minimumInteritemSpacing },
            header = { rules?.collectionViewLayoutReferenceSizeForHeaderInSection(this, layout, it) ?: layout.headerReferenceSize },
            footer = { rules?.collectionViewLayoutReferenceSizeForFooterInSection(this, layout, it) ?: layout.footerReferenceSize },
        )
    }
}
