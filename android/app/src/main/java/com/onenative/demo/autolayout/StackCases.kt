package com.onenative.demo.autolayout

// remaining-issues 45: the cases of the demo app's feature ri-45 (stacks and a content that wraps), and the frames OneNative's solver gives for them in a 320 x 480 container.
// A copy of OneNative's tools/autolayout-runtime/StackCases.kt (the Swift writer left out). generate-ri45-cases.sh (or .ps1) compiles this with the runtime and writes Ri45Cases.swift: the iPhone builds the same stacks with real UIStackViews and compares UIKit's frames with these.
// The demo's Android app compiles this file too (package changed) and lays the cases out with the real AutoLayoutContainer.

/** A view whose content wraps: [natural] wide on one line of [line] height; at a narrower width it takes as many lines as its natural width needs (as a label of equal words would). */
class Wrap(val natural: Double, val line: Double) {
    fun heightAt(width: Double): Double = Math.ceil(natural / Math.max(width, 1.0) - 1e-9) * line
    fun content(huggingHorizontal: Double = 250.0, huggingVertical: Double = 250.0) = Content(natural, line, huggingHorizontal, huggingVertical, heightAt = ::heightAt)
}

class StackCase(
    val id: String,
    val title: String,
    val kind: String,
    val views: LinkedHashMap<String, Content?>,
    val constraints: List<LayoutConstraint>,
    val stacks: List<StackArrangement> = emptyList(),
    val wraps: Map<String, Wrap> = emptyMap(),
    /** Views whose frame is not compared (a hidden arranged view: UIKit's frame for it is not specified). */
    val notCompared: Set<String> = emptySet(),
    val note: String = "",
)

private fun lc(first: String, a: Anchor, relation: Relation = Relation.Equal, second: String? = null, b: Anchor? = null, multiplier: Double = 1.0, constant: Double = 0.0, priority: Double = 1000.0) =
    LayoutConstraint(first, a, relation, second, b, multiplier, constant, priority)

private fun views(vararg entries: Pair<String, Content?>) = LinkedHashMap<String, Content?>().also { m -> entries.forEach { m[it.first] = it.second } }

private const val P = "parent"
private fun at(name: String, x: Double, y: Double) = listOf(lc(name, Anchor.Leading, second = P, b = Anchor.Leading, constant = x), lc(name, Anchor.Top, second = P, b = Anchor.Top, constant = y))

private val wide = Wrap(500.0, 20.0)
private val wider = Wrap(600.0, 20.0)

val stackCases: List<StackCase> = listOf(
    StackCase("fill-sized", "a horizontal fill stack with nothing setting its size: as wide as its views and the spacing, as tall as the taller view", "Fill, sized by its views",
        views("s" to null, "a" to Content(60.0, 20.0), "b" to Content(80.0, 30.0)), at("s", 20.0, 20.0),
        listOf(StackArrangement("s", listOf("a", "b"), spacing = 10.0))),
    StackCase("fill-hugging", "the same in a stack 280 wide: the view that hugs less (b, 250 against a's 251) takes the extra width", "Fill, hugging decides",
        views("s" to null, "a" to Content(60.0, 20.0, huggingHorizontal = 251.0), "b" to Content(80.0, 20.0)), at("s", 20.0, 20.0) + lc("s", Anchor.Width, constant = 280.0),
        listOf(StackArrangement("s", listOf("a", "b"), spacing = 10.0))),
    StackCase("fill-tie", "the same with equal hugging (both 250): iOS's stack picks a view by its order; the solver stretches the first", "Fill, equal hugging",
        views("s" to null, "a" to Content(60.0, 20.0), "b" to Content(80.0, 20.0)), at("s", 20.0, 20.0) + lc("s", Anchor.Width, constant = 280.0),
        listOf(StackArrangement("s", listOf("a", "b"), spacing = 10.0)),
        note = "If this card fails with b the wider one, UIKit stretches the last view: tell Claude, and the solver follows it."),
    StackCase("fill-equally", "three plain views in a stack 300 x 40 with spacing 10: each a third of what the spacing leaves", "Fill equally",
        views("s" to null, "a" to null, "b" to null, "c" to null), at("s", 10.0, 20.0) + lc("s", Anchor.Width, constant = 300.0) + lc("s", Anchor.Height, constant = 40.0),
        listOf(StackArrangement("s", listOf("a", "b", "c"), spacing = 10.0, distribution = Distribution.FillEqually))),
    StackCase("fill-proportionally", "contents 50 and 100 wide in a stack 300 wide with spacing 10: widths in proportion to the content", "Fill proportionally",
        views("s" to null, "a" to Content(50.0, 20.0), "b" to Content(100.0, 20.0)), at("s", 10.0, 20.0) + lc("s", Anchor.Width, constant = 300.0),
        listOf(StackArrangement("s", listOf("a", "b"), spacing = 10.0, distribution = Distribution.FillProportionally))),
    StackCase("equal-spacing", "contents 60, 80 and 40 wide in a stack 300 wide: the views keep their widths, the two gaps are equal", "Equal spacing",
        views("s" to null, "a" to Content(60.0, 20.0), "b" to Content(80.0, 20.0), "c" to Content(40.0, 20.0)), at("s", 10.0, 20.0) + lc("s", Anchor.Width, constant = 300.0),
        listOf(StackArrangement("s", listOf("a", "b", "c"), spacing = 10.0, distribution = Distribution.EqualSpacing))),
    StackCase("equal-centering", "the same with equal centering: the distances between the views' centres are equal", "Equal centering",
        views("s" to null, "a" to Content(60.0, 20.0), "b" to Content(80.0, 20.0), "c" to Content(40.0, 20.0)), at("s", 10.0, 20.0) + lc("s", Anchor.Width, constant = 300.0),
        listOf(StackArrangement("s", listOf("a", "b", "c"), spacing = 10.0, distribution = Distribution.EqualCentering))),
    StackCase("vertical-center", "a vertical stack 200 wide, its views centred across it, spacing 8", "Alignment centre",
        views("s" to null, "a" to Content(60.0, 20.0), "b" to Content(100.0, 30.0)), at("s", 20.0, 20.0) + lc("s", Anchor.Width, constant = 200.0),
        listOf(StackArrangement("s", listOf("a", "b"), vertical = true, spacing = 8.0, alignment = StackAlignment.Center))),
    StackCase("vertical-leading", "a vertical stack with nothing setting its width, views at its leading edge: as wide as its widest view", "Alignment leading",
        views("s" to null, "a" to Content(60.0, 20.0), "b" to Content(100.0, 30.0)), at("s", 20.0, 20.0),
        listOf(StackArrangement("s", listOf("a", "b"), vertical = true, alignment = StackAlignment.Leading))),
    StackCase("horizontal-bottom", "a horizontal stack 50 high, its views at the bottom", "Alignment bottom",
        views("s" to null, "a" to Content(60.0, 20.0), "b" to Content(40.0, 30.0)), at("s", 20.0, 20.0) + lc("s", Anchor.Height, constant = 50.0),
        listOf(StackArrangement("s", listOf("a", "b"), alignment = StackAlignment.Trailing))),
    StackCase("hidden", "three views, the middle one hidden: it takes no room and no spacing", "A hidden arranged view",
        views("s" to null, "a" to Content(60.0, 20.0), "b" to Content(50.0, 20.0), "c" to Content(80.0, 20.0)), at("s", 20.0, 20.0),
        listOf(StackArrangement("s", listOf("a", "b", "c"), spacing = 10.0, hidden = setOf("b"))), notCompared = setOf("b"),
        note = "The hidden view's own frame is not compared."),
    StackCase("nested", "a vertical stack (a title, then a row of two views, a hugging 251) pinned 20 from both sides", "A stack in a stack",
        views("outer" to null, "title" to Content(120.0, 24.0), "row" to null, "a" to Content(60.0, 20.0, huggingHorizontal = 251.0), "b" to Content(80.0, 20.0)),
        at("outer", 20.0, 20.0) + lc("outer", Anchor.Trailing, second = P, b = Anchor.Trailing, constant = -20.0),
        listOf(StackArrangement("outer", listOf("title", "row"), vertical = true, spacing = 12.0), StackArrangement("row", listOf("a", "b"), spacing = 8.0))),
    StackCase("baseline", "b.firstBaseline == a.firstBaseline: a's baseline 24 below its top at y 40, b's 16 below its own, so b's top is at 48", "A text baseline",
        views("a" to Content(100.0, 30.0, firstBaseline = 24.0, lastBaseline = 24.0), "b" to Content(60.0, 20.0, firstBaseline = 16.0, lastBaseline = 16.0)),
        at("a", 20.0, 40.0) + listOf(lc("b", Anchor.Leading, second = "a", b = Anchor.Trailing, constant = 8.0), lc("b", Anchor.FirstBaseline, second = "a", b = Anchor.FirstBaseline))),
    StackCase("wrap-pinned", "a text 500 wide on one line, pinned 20 from both sides: it wraps to two lines at 280, and the view below follows it", "A text that wraps",
        views("label" to wide.content(), "below" to null),
        listOf(lc("label", Anchor.Leading, second = P, b = Anchor.Leading, constant = 20.0), lc("label", Anchor.Trailing, second = P, b = Anchor.Trailing, constant = -20.0), lc("label", Anchor.Top, second = P, b = Anchor.Top, constant = 20.0),
            lc("below", Anchor.Top, second = "label", b = Anchor.Bottom, constant = 8.0), lc("below", Anchor.Leading, second = P, b = Anchor.Leading, constant = 20.0), lc("below", Anchor.Width, constant = 100.0), lc("below", Anchor.Height, constant = 10.0)),
        wraps = mapOf("label" to wide)),
    StackCase("wrap-in-stack", "a text 600 wide over a 80 x 44 view in a vertical stack pinned 20 from both sides: three lines, the view below them", "A text that wraps, in a stack",
        views("s" to null, "label" to wider.content(), "button" to Content(80.0, 44.0)),
        at("s", 20.0, 20.0) + lc("s", Anchor.Trailing, second = P, b = Anchor.Trailing, constant = -20.0),
        listOf(StackArrangement("s", listOf("label", "button"), vertical = true, spacing = 8.0, alignment = StackAlignment.Leading)), wraps = mapOf("label" to wider)),
)

