// onenative:generated-runtime
package com.onenative.formatskit.autolayout

/**
 * The attributes an Auto Layout constraint relates (`NSLayoutConstraint.Attribute`). Leading / trailing follow the layout direction, left / right do not. A baseline is its view's
 * [Content.firstBaseline] / [Content.lastBaseline] below its top, and its bottom for a view without text (as UIKit's is).
 */
enum class Anchor { Left, Right, Top, Bottom, Leading, Trailing, CenterX, CenterY, Width, Height, FirstBaseline, LastBaseline }

/**
 * One constraint as Auto Layout states it: `first.firstAnchor <relation> second.secondAnchor * multiplier + constant` at [priority] (1000 is required). [second] is null for a size
 * constraint (`width == 100`); "parent" names the screen's own view. A position with a multiplier is measured from the top left of [origin], the view whose coordinates both views are in
 * (null: the screen's own view). The generated code lists these, the runtime solves them.
 */
class LayoutConstraint(
    val first: String,
    val firstAnchor: Anchor,
    val relation: Relation = Relation.Equal,
    val second: String? = null,
    val secondAnchor: Anchor? = null,
    val multiplier: Double = 1.0,
    val constant: Double = 0.0,
    val priority: Double = 1000.0,
    val origin: String? = null,
)

/**
 * What a view brings to the layout besides its constraints: the size of its content when it has one (a label's text, an image), and how strongly it resists being stretched
 * (hugging) and squeezed (compression resistance) on each axis. UIKit's defaults: hugging 250, compression resistance 750.
 */
class Content(
    val width: Double? = null,
    val height: Double? = null,
    val huggingHorizontal: Double = 250.0,
    val huggingVertical: Double = 250.0,
    val compressionHorizontal: Double = 750.0,
    val compressionVertical: Double = 750.0,
    /**
     * The content's height at a given width, for a content that wraps (a label of several lines): [height] is its height at its natural [width]; once the layout gives the view another
     * width, its height is asked again at that width and the layout solved again, as UIKit lays a label out twice when its width changes its intrinsic height. Null for a content whose
     * height does not depend on its width.
     */
    val heightAt: ((Double) -> Double)? = null,
    /** The baselines of the first and last line of its text, below its top; null for a view without text (its baselines are then its bottom). */
    val firstBaseline: Double? = null,
    val lastBaseline: Double? = null,
) {
    fun withHeight(newHeight: Double) = Content(width, newHeight, huggingHorizontal, huggingVertical, compressionHorizontal, compressionVertical, heightAt, firstBaseline, lastBaseline)
    fun withBaselines(first: Double?, last: Double?) = Content(width, height, huggingHorizontal, huggingVertical, compressionHorizontal, compressionVertical, heightAt, first, last)
}

/** A content view's hugging and compression resistance priorities when the source sets them (UIKit's defaults otherwise: 250 and 750). */
class ContentPriorities(
    val huggingHorizontal: Double = 250.0,
    val huggingVertical: Double = 250.0,
    val compressionHorizontal: Double = 750.0,
    val compressionVertical: Double = 750.0,
)

/** How a stack shares its length between its arranged views (`UIStackView.Distribution`). */
enum class Distribution { Fill, FillEqually, FillProportionally, EqualSpacing, EqualCentering }

/** Where a stack puts its arranged views across its axis (`UIStackView.Alignment`): [Leading] is the top in a horizontal stack, [Trailing] the bottom; [Center] centres them; [Fill] stretches them. */
enum class StackAlignment { Fill, Leading, Center, Trailing }

/**
 * A `UIStackView`: [stack] names the stack view, [arranged] its arranged views in order. UIKit lays a stack out with constraints of its own (the `UISV-` ones in a constraint log); the
 * runtime adds the same ones to the system: the first and last views pinned to the stack's ends, a [spacing] between neighbours, the distribution's sizes or gaps, and the alignment
 * across the axis. A view in [hidden] takes no room and no spacing, as a hidden arranged view in UIKit. A horizontal stack runs from the leading edge (right to left flips it).
 */
class StackArrangement(
    val stack: String,
    val arranged: List<String>,
    val vertical: Boolean = false,
    val spacing: Double = 0.0,
    val distribution: Distribution = Distribution.Fill,
    val alignment: StackAlignment = StackAlignment.Fill,
    val hidden: Set<String> = emptySet(),
)

/** The safe area's insets from the screen's own edges, physical (left / right do not flip under right to left), in the same unit as the constraints. */
class Insets(val left: Double = 0.0, val top: Double = 0.0, val right: Double = 0.0, val bottom: Double = 0.0)

class Frame(val x: Double, val y: Double, val width: Double, val height: Double) {
    override fun toString() = "Frame($x, $y, $width, $height)"
}

/** The solved frames of the views, in the order [views] names them. */
object AutoLayout {
    const val PARENT = "parent"
    /** The name a constraint to the screen's safe area uses as its second item. */
    const val SAFE_AREA = "safeArea"

    /** UIKit's `fittingSizeLevel` (50): a stack hugs its arranged views across its axis at this priority; and the priority (25) at which it keeps a view without a content size from growing across. */
    private const val FITTING = 50.0
    private const val AMBIGUITY_SUPPRESSION = 25.0
    /** Below every priority UIKit names: decides only between views whose hugging ties. */
    private const val TIE_BREAK = 1.0

    private class Box(val left: Variable, val top: Variable, val width: Variable, val height: Variable)

    /**
     * Solves a screen's layout. [views] maps each view's name to the content it brings (null for none); [parentWidth] and [parentHeight] are the screen's own size. A view with nothing that
     * decides its position keeps the top-left corner, and a size nothing decides is its content's, as UIKit has it. A constraint that cannot hold at required priority is left out and
     * named in [broken] (UIKit would log the conflict and break one of them; which one is not defined, so neither is guessed).
     *
     * A [parentWidth] or [parentHeight] of `Double.NaN` is not given: the screen's own view is as small as its constraints let it be on that axis (UIKit's `systemLayoutSizeFitting` at
     * the fitting size level, as for a self-sizing table cell or a scroll view's content), and the result then holds its frame under [PARENT] too.
     */
    fun solve(
        views: Map<String, Content?>,
        constraints: List<LayoutConstraint>,
        parentWidth: Double,
        parentHeight: Double,
        rightToLeft: Boolean = false,
        broken: MutableList<LayoutConstraint>? = null,
        stacks: List<StackArrangement> = emptyList(),
        safeArea: Insets? = null,
    ): Map<String, Frame> {
        // A content that wraps is asked its height again at the width it was given, and the layout solved again, until the heights settle (UIKit's second layout pass of a label).
        var current = views
        var frames = solveOnce(current, constraints, parentWidth, parentHeight, rightToLeft, broken, stacks, safeArea)
        repeat(4) {
            var changed = false
            val next = LinkedHashMap<String, Content?>()
            for ((name, content) in current) {
                val heightAt = content?.heightAt
                val frame = frames[name]
                if (heightAt == null || frame == null || content.height == null) { next[name] = content; continue }
                val width = if (content.width != null && Math.abs(frame.width - content.width) < 1e-6) content.width else frame.width
                val height = heightAt(width)
                if (Math.abs(height - content.height) > 1e-6) changed = true
                next[name] = content.withHeight(height)
            }
            if (!changed) return frames
            current = next
            broken?.clear()
            frames = solveOnce(current, constraints, parentWidth, parentHeight, rightToLeft, broken, stacks, safeArea)
        }
        return frames
    }

    /**
     * The constraints UIKit gives a stack's arranged views (its `UISV-` constraints): along the axis, the first view's start and the last view's end on the stack's, the spacing between
     * neighbours (at least the spacing for the two spacing distributions, whose gaps are equal), equal sizes or sizes in proportion to the views' content; across it, the alignment, and
     * for an alignment other than fill the stack no larger than its largest view.
     */
    fun stackConstraints(stack: StackArrangement, views: Map<String, Content?>): List<LayoutConstraint> {
        val s = stack.stack
        val start = if (stack.vertical) Anchor.Top else Anchor.Leading
        val end = if (stack.vertical) Anchor.Bottom else Anchor.Trailing
        val length = if (stack.vertical) Anchor.Height else Anchor.Width
        val centre = if (stack.vertical) Anchor.CenterY else Anchor.CenterX
        val crossStart = if (stack.vertical) Anchor.Leading else Anchor.Top
        val crossEnd = if (stack.vertical) Anchor.Trailing else Anchor.Bottom
        val crossLength = if (stack.vertical) Anchor.Width else Anchor.Height
        val crossCentre = if (stack.vertical) Anchor.CenterX else Anchor.CenterY
        val out = mutableListOf<LayoutConstraint>()
        fun c(first: String, a: Anchor, relation: Relation, second: String?, b: Anchor?, constant: Double = 0.0, multiplier: Double = 1.0, priority: Double = 1000.0) =
            out.add(LayoutConstraint(first, a, relation, second, b, multiplier, constant, priority))

        // a hidden arranged view takes no room along the axis and sits at the stack's start
        for (name in stack.arranged.filter { it in stack.hidden }) {
            c(name, length, Relation.Equal, null, null)
            c(name, start, Relation.Equal, s, start)
            c(name, crossStart, Relation.Equal, s, crossStart)
        }
        val shown = stack.arranged.filter { it !in stack.hidden }
        if (shown.isEmpty()) {
            c(s, length, Relation.Equal, null, null, priority = FITTING)
            c(s, crossLength, Relation.Equal, null, null, priority = FITTING)
            return out
        }

        // along the axis
        c(shown.first(), start, Relation.Equal, s, start)
        c(shown.last(), end, Relation.Equal, s, end)
        val spacingRelation = if (stack.distribution == Distribution.EqualSpacing || stack.distribution == Distribution.EqualCentering) Relation.GreaterOrEqual else Relation.Equal
        for (i in 1 until shown.size) c(shown[i], start, spacingRelation, shown[i - 1], end, constant = stack.spacing)
        when (stack.distribution) {
            Distribution.FillEqually -> for (i in 1 until shown.size) c(shown[i], length, Relation.Equal, shown[0], length)
            Distribution.FillProportionally -> {
                // each view's length is its share of the stack's length less the spacing, in proportion to its content's length along the axis
                val sizes = shown.map { name -> views[name]?.let { if (stack.vertical) it.height else it.width } }
                val total = sizes.filterNotNull().sum()
                if (shown.size > 1 && total > 0 && sizes.all { it != null }) {
                    val spacingTotal = stack.spacing * (shown.size - 1)
                    shown.forEachIndexed { i, name ->
                        val share = sizes[i]!! / total
                        c(name, length, Relation.Equal, s, length, constant = -spacingTotal * share, multiplier = share)
                    }
                }
            }
            Distribution.EqualSpacing, Distribution.EqualCentering -> {
                // the gaps (between edges, or between centres) are equal: a spacer between each pair of neighbours, all of one length, as short as the views and the spacing allow
                val fromAnchor = if (stack.distribution == Distribution.EqualSpacing) end else centre
                val toAnchor = if (stack.distribution == Distribution.EqualSpacing) start else centre
                val spacers = (1 until shown.size).map { "$s.spacer$it" }
                spacers.forEachIndexed { i, spacer ->
                    c(spacer, start, Relation.Equal, shown[i], fromAnchor)
                    c(spacer, end, Relation.Equal, shown[i + 1], toAnchor)
                    c(spacer, crossStart, Relation.Equal, s, crossStart)
                    c(spacer, crossLength, Relation.Equal, null, null)
                    if (i > 0) c(spacer, length, Relation.Equal, spacers[0], length)
                    c(spacer, length, Relation.Equal, null, null, priority = FITTING)
                }
            }
            Distribution.Fill -> {
                // Equal hugging: Auto Layout alone leaves the split of the extra length open; UIKit's stack resolves it by the views' order ("based on their index in the
                // arrangedSubviews array"). The runtime lets the first view take it: every later one holds its content's length at the lowest priority, which decides only a tie.
                for (name in shown.drop(1)) {
                    val content = views[name] ?: continue
                    val size = (if (stack.vertical) content.height else content.width) ?: continue
                    c(name, length, Relation.LessOrEqual, null, null, constant = size, priority = TIE_BREAK)
                }
            }
        }

        // across the axis
        for (name in shown) {
            when (stack.alignment) {
                StackAlignment.Fill -> { c(name, crossStart, Relation.Equal, s, crossStart); c(name, crossEnd, Relation.Equal, s, crossEnd) }
                StackAlignment.Leading -> { c(name, crossStart, Relation.Equal, s, crossStart); c(name, crossEnd, Relation.LessOrEqual, s, crossEnd) }
                StackAlignment.Trailing -> { c(name, crossEnd, Relation.Equal, s, crossEnd); c(name, crossStart, Relation.GreaterOrEqual, s, crossStart) }
                StackAlignment.Center -> { c(name, crossCentre, Relation.Equal, s, crossCentre); c(name, crossStart, Relation.GreaterOrEqual, s, crossStart) }
            }
            if (stack.alignment != StackAlignment.Fill && views[name]?.let { if (stack.vertical) it.width else it.height } == null)
                c(name, crossLength, Relation.Equal, null, null, priority = AMBIGUITY_SUPPRESSION)
        }
        if (stack.alignment != StackAlignment.Fill) c(s, crossLength, Relation.Equal, null, null, priority = FITTING)
        return out
    }

    /** The names of the spacers a stack adds (they are solved like views but have nothing to place). */
    private fun spacerNames(stacks: List<StackArrangement>) = stacks.flatMap { stack ->
        val shown = stack.arranged.count { it !in stack.hidden }
        if (stack.distribution == Distribution.EqualSpacing || stack.distribution == Distribution.EqualCentering) (1 until shown).map { "${stack.stack}.spacer$it" } else emptyList()
    }

    private fun solveOnce(
        views: Map<String, Content?>,
        screenConstraints: List<LayoutConstraint>,
        parentWidth: Double,
        parentHeight: Double,
        rightToLeft: Boolean,
        broken: MutableList<LayoutConstraint>?,
        stacks: List<StackArrangement>,
        safeArea: Insets?,
    ): Map<String, Frame> {
        val constraints = screenConstraints + stacks.flatMap { stackConstraints(it, views) }
        val spacers = spacerNames(stacks)
        val solver = Solver()
        val boxes = LinkedHashMap<String, Box>()
        fun box(name: String) = boxes.getOrPut(name) { Box(Variable("$name.left"), Variable("$name.top"), Variable("$name.width"), Variable("$name.height")) }
        box(PARENT)
        views.keys.forEach { box(it) }
        spacers.forEach { box(it) }
        val fits = parentWidth.isNaN() || parentHeight.isNaN()
        val priority = Strength.ofPriorities(constraints.map { it.priority } + views.values.filterNotNull().flatMap {
            listOf(it.huggingHorizontal, it.huggingVertical, it.compressionHorizontal, it.compressionVertical)
        } + (if (fits) listOf(FITTING) else emptyList()))

        fun add(constraint: Constraint, source: LayoutConstraint? = null) {
            try { solver.addConstraint(constraint) } catch (e: UnsatisfiableConstraintException) { if (source != null) broken?.add(source) else throw e }
        }

        // the screen's own view, and a view's size is never negative
        val parent = box(PARENT)
        add(Expression(parent.left) eq Expression(listOf(), 0.0))
        add(Expression(parent.top) eq Expression(listOf(), 0.0))
        for ((size, given) in listOf(parent.width to parentWidth, parent.height to parentHeight)) {
            if (given.isNaN()) {
                // not given: as small as the constraints allow (a fitting size)
                add(Expression(size) ge Expression(listOf(), 0.0))
                add(Constraint(Expression(size) - Expression(listOf(), 0.0), Relation.Equal, priority(FITTING)))
            } else add(Expression(size) eq Expression(listOf(), given))
        }
        if (safeArea != null) {
            // the safe area: the screen less its insets (measured at run time)
            val safe = box(SAFE_AREA)
            add(Expression(safe.left) eq Expression(listOf(), safeArea.left))
            add(Expression(safe.top) eq Expression(listOf(), safeArea.top))
            add(Expression(safe.width) eq (Expression(parent.width) - (safeArea.left + safeArea.right)))
            add(Expression(safe.height) eq (Expression(parent.height) - (safeArea.top + safeArea.bottom)))
        }
        for (spacer in spacers) {
            val b = box(spacer)
            add(Expression(b.width) ge Expression(listOf(), 0.0))
            add(Expression(b.height) ge Expression(listOf(), 0.0))
        }
        for ((name, content) in views) {
            val b = box(name)
            add(Expression(b.width) ge Expression(listOf(), 0.0))
            add(Expression(b.height) ge Expression(listOf(), 0.0))
            // a position nothing decides: the top-left corner, weaker than any constraint (UIKit would call the layout ambiguous)
            add(Constraint(Expression(b.left) - Expression(listOf(), 0.0), Relation.Equal, Strength.WEAK))
            add(Constraint(Expression(b.top) - Expression(listOf(), 0.0), Relation.Equal, Strength.WEAK))
            if (content != null) {
                // content size: it resists stretching (hugging) and squeezing (compression resistance), each at its own priority
                content.width?.let {
                    add(Constraint(Expression(b.width) - Expression(listOf(), it), Relation.LessOrEqual, priority(content.huggingHorizontal)))
                    add(Constraint(Expression(b.width) - Expression(listOf(), it), Relation.GreaterOrEqual, priority(content.compressionHorizontal)))
                }
                content.height?.let {
                    add(Constraint(Expression(b.height) - Expression(listOf(), it), Relation.LessOrEqual, priority(content.huggingVertical)))
                    add(Constraint(Expression(b.height) - Expression(listOf(), it), Relation.GreaterOrEqual, priority(content.compressionVertical)))
                }
            }
        }

        fun expressionOf(name: String, anchor: Anchor): Expression {
            val b = box(name)
            val left = Expression(b.left)
            val top = Expression(b.top)
            val width = Expression(b.width)
            val height = Expression(b.height)
            return when (anchor) {
                Anchor.Left -> left
                Anchor.Right -> left + width
                Anchor.Top -> top
                Anchor.Bottom -> top + height
                // right to left, UIKit measures leading and trailing from the right: a positive constant on a leading edge moves it left, so `leading == parent.leading + 20` sits 20 inside the right edge
                Anchor.Leading -> if (rightToLeft) (left + width) * -1.0 else left
                Anchor.Trailing -> if (rightToLeft) left * -1.0 else left + width
                Anchor.CenterX -> left + width * 0.5
                Anchor.CenterY -> top + height * 0.5
                Anchor.Width -> width
                Anchor.Height -> height
                Anchor.FirstBaseline -> views[name]?.firstBaseline?.let { top + it } ?: (top + height)
                Anchor.LastBaseline -> views[name]?.lastBaseline?.let { top + it } ?: (top + height)
            }
        }

        /** Where a position is measured from in the view that holds it; null for a size. */
        fun startOf(anchor: Anchor): Anchor? = when (anchor) {
            Anchor.Left, Anchor.Right, Anchor.CenterX -> Anchor.Left
            Anchor.Leading, Anchor.Trailing -> Anchor.Leading
            Anchor.Top, Anchor.Bottom, Anchor.CenterY, Anchor.FirstBaseline, Anchor.LastBaseline -> Anchor.Top
            Anchor.Width, Anchor.Height -> null
        }

        for (c in constraints) {
            val first = expressionOf(c.first, c.firstAnchor)
            var second = if (c.second != null && c.secondAnchor != null) expressionOf(c.second, c.secondAnchor) * c.multiplier + c.constant else Expression(listOf(), c.constant)
            val start = c.secondAnchor?.let { startOf(it) }
            // first - o == (second - o) * multiplier + constant
            if (c.origin != null && start != null) second += expressionOf(c.origin, start) * (1 - c.multiplier)
            add(Constraint(first - second, c.relation, priority(c.priority)), c)
        }
        solver.updateVariables()
        val names = if (fits) views.keys + PARENT else views.keys
        return names.associateWith { name -> box(name).let { Frame(it.left.value, it.top.value, it.width.value, it.height.value) } }
    }
}
