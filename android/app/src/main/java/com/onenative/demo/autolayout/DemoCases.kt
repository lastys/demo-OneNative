package com.onenative.demo.autolayout

// The cases of the iPhone run of remaining-issues 09 (the demo app's feature ri-09), and the frames OneNative's solver gives for them.
// Run by generate-demo-cases.ps1, which writes Ri09Cases.swift: the demo app builds the same constraints with real UIKit Auto Layout and compares the frames iOS computes with these.
// Every case lives in a 320 x 480 container, so the numbers do not depend on the phone.

class DemoCase(
    val id: String,
    val title: String,
    val kind: String,
    val views: LinkedHashMap<String, Content?>,
    val constraints: List<LayoutConstraint>,
    /** Views whose widths are compared only as a sum (UIKit's split between equals is not specified). */
    val sumOfWidths: List<String> = emptyList(),
    val note: String = "",
    /** A view's container view, when it is not the case's own container: the iOS side nests the view in it (frames are compared in the container's coordinates). */
    val parents: Map<String, String> = emptyMap(),
)

private fun cn(first: String, a: Anchor, relation: Relation = Relation.Equal, second: String? = null, b: Anchor? = null, multiplier: Double = 1.0, constant: Double = 0.0, priority: Double = 1000.0) =
    LayoutConstraint(first, a, relation, second, b, multiplier, constant, priority)

private fun views(vararg entries: Pair<String, Content?>) = LinkedHashMap<String, Content?>().also { m -> entries.forEach { m[it.first] = it.second } }

private const val P = "parent"

/** The pins every plain view gets so that only the case's own constraints leave anything open: top, height (and width where the case does not set it). */
private fun row(name: String, top: Double, height: Double) = listOf(cn(name, Anchor.Top, Relation.Equal, P, Anchor.Top, 1.0, top), cn(name, Anchor.Height, constant = height))

val demoCases: List<DemoCase> = listOf(
    DemoCase("inequality", "b.leading >= a.trailing + 40, and b.leading == 60 at priority 500", "An inequality between two views",
        views("a" to null, "b" to null),
        row("a", 20.0, 40.0) + row("b", 20.0, 40.0) + listOf(
            cn("a", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 20.0), cn("a", Anchor.Width, constant = 100.0), cn("b", Anchor.Width, constant = 60.0),
            cn("b", Anchor.Leading, Relation.GreaterOrEqual, "a", Anchor.Trailing, 1.0, 40.0), cn("b", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 60.0, 500.0))),
    DemoCase("priority-leading", "leading == 10 at 750 beats centerX == parent's at 500", "A priority below required",
        views("a" to null),
        row("a", 20.0, 40.0) + listOf(cn("a", Anchor.Width, constant = 100.0), cn("a", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 10.0, 750.0), cn("a", Anchor.CenterX, Relation.Equal, P, Anchor.CenterX, 1.0, 0.0, 500.0))),
    DemoCase("priority-centre", "the same two constraints with the priorities swapped: the centre wins", "A priority below required",
        views("a" to null),
        row("a", 20.0, 40.0) + listOf(cn("a", Anchor.Width, constant = 100.0), cn("a", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 10.0, 500.0), cn("a", Anchor.CenterX, Relation.Equal, P, Anchor.CenterX, 1.0, 0.0, 750.0))),
    DemoCase("multiplier", "b.width == parent.width * 0.5, c.width == parent.width * 0.25", "An edge multiplier",
        views("b" to null, "c" to null),
        row("b", 20.0, 40.0) + row("c", 80.0, 40.0) + listOf(
            cn("b", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 10.0), cn("b", Anchor.Width, Relation.Equal, P, Anchor.Width, 0.5),
            cn("c", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 10.0), cn("c", Anchor.Width, Relation.Equal, P, Anchor.Width, 0.25))),
    DemoCase("centre-offset", "a.centerY == b.centerY + 10", "A centre with an offset",
        views("a" to null, "b" to null),
        listOf(cn("b", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 20.0), cn("b", Anchor.Top, Relation.Equal, P, Anchor.Top, 1.0, 100.0), cn("b", Anchor.Width, constant = 80.0), cn("b", Anchor.Height, constant = 60.0),
            cn("a", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 140.0), cn("a", Anchor.Width, constant = 100.0), cn("a", Anchor.Height, constant = 20.0),
            cn("a", Anchor.CenterY, Relation.Equal, "b", Anchor.CenterY, 1.0, 10.0))),
    DemoCase("edge-to-centre", "a.leading == b.centerX", "An edge pointed at a centre",
        views("a" to null, "b" to null),
        row("b", 20.0, 40.0) + row("a", 100.0, 40.0) + listOf(
            cn("b", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 40.0), cn("b", Anchor.Width, constant = 100.0),
            cn("a", Anchor.Width, constant = 50.0), cn("a", Anchor.Leading, Relation.Equal, "b", Anchor.CenterX))),
    DemoCase("size-to-size", "b.width == a.width, and c.width == c.height * 2", "A size related to another size",
        views("a" to null, "b" to null, "c" to null),
        row("a", 20.0, 40.0) + row("b", 80.0, 40.0) + listOf(
            cn("a", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 20.0), cn("a", Anchor.Width, constant = 120.0),
            cn("b", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 20.0), cn("b", Anchor.Width, Relation.Equal, "a", Anchor.Width),
            cn("c", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 20.0), cn("c", Anchor.Top, Relation.Equal, P, Anchor.Top, 1.0, 140.0), cn("c", Anchor.Height, constant = 60.0),
            cn("c", Anchor.Width, Relation.Equal, "c", Anchor.Height, 2.0))),
    DemoCase("hugging-pinned", "a view with a 100 x 20 content, pinned 20 from both sides", "Hugging gives way to required pins",
        views("a" to Content(100.0, 20.0)),
        listOf(cn("a", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 20.0), cn("a", Anchor.Trailing, Relation.Equal, P, Anchor.Trailing, 1.0, -20.0), cn("a", Anchor.Top, Relation.Equal, P, Anchor.Top, 1.0, 20.0))),
    DemoCase("hugging-priorities", "a (hugging 251) and b (hugging 250) side by side across the container: the lower one stretches", "Hugging priorities",
        views("a" to Content(100.0, 20.0, huggingHorizontal = 251.0), "b" to Content(100.0, 20.0, huggingHorizontal = 250.0)),
        listOf(cn("a", Anchor.Leading, Relation.Equal, P, Anchor.Leading), cn("b", Anchor.Leading, Relation.Equal, "a", Anchor.Trailing), cn("b", Anchor.Trailing, Relation.Equal, P, Anchor.Trailing),
            cn("a", Anchor.Top, Relation.Equal, P, Anchor.Top, 1.0, 20.0), cn("b", Anchor.Top, Relation.Equal, P, Anchor.Top, 1.0, 20.0))),
    DemoCase("hugging-tie", "the same with equal hugging: UIKit chooses how to split the extra width", "Equal hugging",
        views("a" to Content(100.0, 20.0), "b" to Content(100.0, 20.0)),
        listOf(cn("a", Anchor.Leading, Relation.Equal, P, Anchor.Leading), cn("b", Anchor.Leading, Relation.Equal, "a", Anchor.Trailing), cn("b", Anchor.Trailing, Relation.Equal, P, Anchor.Trailing),
            cn("a", Anchor.Top, Relation.Equal, P, Anchor.Top, 1.0, 20.0), cn("b", Anchor.Top, Relation.Equal, P, Anchor.Top, 1.0, 20.0)),
        sumOfWidths = listOf("a", "b"),
        note = "Only the two widths' sum (320) and each at least 100 are checked; the split itself is shown, not compared."),
    DemoCase("compression-holds", "content 200 wide, width == 150 at priority 500: compression resistance (750) wins", "Compression resistance",
        views("a" to Content(200.0, 20.0)),
        listOf(cn("a", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 10.0), cn("a", Anchor.Top, Relation.Equal, P, Anchor.Top, 1.0, 20.0), cn("a", Anchor.Width, Relation.Equal, null, null, 1.0, 150.0, 500.0))),
    DemoCase("compression-required", "the same with width == 150 required: the required width wins", "Compression resistance",
        views("a" to Content(200.0, 20.0)),
        listOf(cn("a", Anchor.Leading, Relation.Equal, P, Anchor.Leading, 1.0, 10.0), cn("a", Anchor.Top, Relation.Equal, P, Anchor.Top, 1.0, 20.0), cn("a", Anchor.Width, constant = 150.0))),
)

/**
 * The cases of ri-10 (remaining-issues 10): constraints of real Wikipedia screens (MIT, Wikipedia iOS), with a content size assumed for each label because a label's real size depends on the
 * phone's font. Same container, same comparison.
 */
val realCases: List<DemoCase> = listOf(
    // WMFReferencePopoverMessageViewController.storyboard: a container pinned to the screen (its width 320 at priority 999), a header container with a label and a 1 pt line, a text view below.
    DemoCase("reference-popover", "Wikipedia's reference popover: container views, a width at 999 against pins, a header sized by its label", "Container views (WMFReferencePopoverMessageViewController)",
        views("container1" to null, "headerContainerView" to null, "titleLabel" to Content(110.0, 16.0), "container2" to null, "textView" to null),
        listOf(
            cn("container1", Anchor.Top, Relation.Equal, P, Anchor.Top), cn("container1", Anchor.Bottom, Relation.Equal, P, Anchor.Bottom),
            cn("container1", Anchor.Leading, Relation.Equal, P, Anchor.Leading), cn("container1", Anchor.Trailing, Relation.Equal, P, Anchor.Trailing),
            cn("container1", Anchor.Width, constant = 320.0, priority = 999.0),
            cn("headerContainerView", Anchor.Top, Relation.Equal, "container1", Anchor.Top), cn("headerContainerView", Anchor.Leading, Relation.Equal, "container1", Anchor.Leading),
            cn("headerContainerView", Anchor.Trailing, Relation.Equal, "container1", Anchor.Trailing),
            cn("titleLabel", Anchor.Leading, Relation.Equal, "headerContainerView", Anchor.Leading, 1.0, 16.0), cn("titleLabel", Anchor.Top, Relation.Equal, "headerContainerView", Anchor.Top, 1.0, 18.0),
            cn("titleLabel", Anchor.Bottom, Relation.Equal, "headerContainerView", Anchor.Bottom, 1.0, -13.0),
            cn("container2", Anchor.Leading, Relation.Equal, "headerContainerView", Anchor.Leading), cn("container2", Anchor.Trailing, Relation.Equal, "headerContainerView", Anchor.Trailing),
            cn("container2", Anchor.Bottom, Relation.Equal, "headerContainerView", Anchor.Bottom), cn("container2", Anchor.Height, constant = 1.0),
            cn("textView", Anchor.Leading, Relation.Equal, "container1", Anchor.Leading, 1.0, 11.0), cn("textView", Anchor.Top, Relation.Equal, "headerContainerView", Anchor.Bottom, 1.0, 4.0),
            cn("textView", Anchor.Trailing, Relation.Equal, "container1", Anchor.Trailing, 1.0, -11.0), cn("textView", Anchor.Bottom, Relation.Equal, "container1", Anchor.Bottom, 1.0, -8.0)),
        parents = mapOf("headerContainerView" to "container1", "titleLabel" to "headerContainerView", "container2" to "headerContainerView", "textView" to "container1"),
        note = "The label's size (110 x 16) is assumed; the rest is the file's own constraints."),
    // TextSizeChangeExampleViewController.xib: a label centred, with >= margins on all four sides (the container first on two of them, turned round here as OneNative reads them).
    DemoCase("text-size-example", "Wikipedia's text size example: a label centred with >= margins of 17 / 0 / 17 / 11, content 200 x 40", "Inequalities and centring (TextSizeChangeExampleViewController)",
        views("label" to Content(200.0, 40.0)),
        listOf(
            cn("label", Anchor.CenterX, Relation.Equal, P, Anchor.CenterX), cn("label", Anchor.CenterY, Relation.Equal, P, Anchor.CenterY),
            cn("label", Anchor.Leading, Relation.GreaterOrEqual, P, Anchor.Leading, 1.0, 17.0), cn("label", Anchor.Top, Relation.GreaterOrEqual, P, Anchor.Top),
            cn("label", Anchor.Trailing, Relation.LessOrEqual, P, Anchor.Trailing, 1.0, -17.0), cn("label", Anchor.Bottom, Relation.LessOrEqual, P, Anchor.Bottom, 1.0, -11.0))),
    DemoCase("text-size-wide", "the same with a content 400 wide: the required margins squeeze it (compression resistance gives way to a required inequality)", "Inequalities and centring (TextSizeChangeExampleViewController)",
        views("label" to Content(400.0, 40.0)),
        listOf(
            cn("label", Anchor.CenterX, Relation.Equal, P, Anchor.CenterX), cn("label", Anchor.CenterY, Relation.Equal, P, Anchor.CenterY),
            cn("label", Anchor.Leading, Relation.GreaterOrEqual, P, Anchor.Leading, 1.0, 17.0), cn("label", Anchor.Top, Relation.GreaterOrEqual, P, Anchor.Top),
            cn("label", Anchor.Trailing, Relation.LessOrEqual, P, Anchor.Trailing, 1.0, -17.0), cn("label", Anchor.Bottom, Relation.LessOrEqual, P, Anchor.Bottom, 1.0, -11.0))),
)

