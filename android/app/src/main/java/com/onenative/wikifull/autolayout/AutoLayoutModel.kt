package com.onenative.wikifull.autolayout

/** The attributes an Auto Layout constraint relates (`NSLayoutConstraint.Attribute`). Leading / trailing follow the layout direction, left / right do not. */
enum class Anchor { Left, Right, Top, Bottom, Leading, Trailing, CenterX, CenterY, Width, Height }

/**
 * One constraint as Auto Layout states it: `first.firstAnchor <relation> second.secondAnchor * multiplier + constant` at [priority] (1000 is required). [second] is null for a size
 * constraint (`width == 100`); "parent" names the screen's own view. The generated code lists these, the runtime solves them.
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
)

class Frame(val x: Double, val y: Double, val width: Double, val height: Double) {
    override fun toString() = "Frame($x, $y, $width, $height)"
}

/** The solved frames of the views, in the order [views] names them. */
object AutoLayout {
    const val PARENT = "parent"

    private class Box(val left: Variable, val top: Variable, val width: Variable, val height: Variable)

    /**
     * Solves a screen's layout. [views] maps each view's name to the content it brings (null for none); [parentWidth] and [parentHeight] are the screen's own size. A view with nothing that
     * decides its position keeps the top-left corner, and a size nothing decides is its content's, as UIKit has it. A constraint that cannot hold at required priority is left out and
     * named in [broken] (UIKit would log the conflict and break one of them; which one is not defined, so neither is guessed).
     */
    fun solve(
        views: Map<String, Content?>,
        constraints: List<LayoutConstraint>,
        parentWidth: Double,
        parentHeight: Double,
        rightToLeft: Boolean = false,
        broken: MutableList<LayoutConstraint>? = null,
    ): Map<String, Frame> {
        val solver = Solver()
        val boxes = LinkedHashMap<String, Box>()
        fun box(name: String) = boxes.getOrPut(name) { Box(Variable("$name.left"), Variable("$name.top"), Variable("$name.width"), Variable("$name.height")) }
        box(PARENT)
        views.keys.forEach { box(it) }
        val priority = Strength.ofPriorities(constraints.map { it.priority } + views.values.filterNotNull().flatMap {
            listOf(it.huggingHorizontal, it.huggingVertical, it.compressionHorizontal, it.compressionVertical)
        })

        fun add(constraint: Constraint, source: LayoutConstraint? = null) {
            try { solver.addConstraint(constraint) } catch (e: UnsatisfiableConstraintException) { if (source != null) broken?.add(source) else throw e }
        }

        // the screen's own view, and a view's size is never negative
        val parent = box(PARENT)
        add(Expression(parent.left) eq Expression(listOf(), 0.0))
        add(Expression(parent.top) eq Expression(listOf(), 0.0))
        add(Expression(parent.width) eq Expression(listOf(), parentWidth))
        add(Expression(parent.height) eq Expression(listOf(), parentHeight))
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
                Anchor.Leading -> if (rightToLeft) left + width else left
                Anchor.Trailing -> if (rightToLeft) left else left + width
                Anchor.CenterX -> left + width * 0.5
                Anchor.CenterY -> top + height * 0.5
                Anchor.Width -> width
                Anchor.Height -> height
            }
        }

        for (c in constraints) {
            val first = expressionOf(c.first, c.firstAnchor)
            val second = if (c.second != null && c.secondAnchor != null) expressionOf(c.second, c.secondAnchor) * c.multiplier + c.constant else Expression(listOf(), c.constant)
            add(Constraint(first - second, c.relation, priority(c.priority)), c)
        }
        solver.updateVariables()
        return views.keys.associateWith { name -> box(name).let { Frame(it.left.value, it.top.value, it.width.value, it.height.value) } }
    }
}
