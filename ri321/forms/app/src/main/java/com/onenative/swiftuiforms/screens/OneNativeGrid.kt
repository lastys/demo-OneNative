// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.foundation.layout.Box
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.compositionLocalOf
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.layout.Layout
import androidx.compose.ui.layout.layoutId
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.dp

private class GridPlace(val row: Any, val columns: Int)

private val LocalGridRow = compositionLocalOf<Any?> { null }

/** SwiftUI's `Grid`: every column is as wide as its widest cell. A view that is in no row takes the whole width. */
@Composable
fun OneNativeGrid(modifier: Modifier = Modifier, alignment: Alignment = Alignment.Center, horizontalSpacing: Number = 8, verticalSpacing: Number = 8, content: @Composable () -> Unit) {
    Layout(content, modifier) { measurables, constraints ->
        val between = horizontalSpacing.toFloat().dp.roundToPx()
        val rows = measurables.groupBy { (it.layoutId as? GridPlace)?.row ?: it }.values.toList()
        fun columns(index: Int, row: Int) = (rows[row][index].layoutId as? GridPlace)?.columns ?: Int.MAX_VALUE
        val count = rows.maxOfOrNull { row -> row.sumOf { (it.layoutId as? GridPlace)?.columns ?: 1 } } ?: 0
        val widths = IntArray(count)
        val room = Constraints(maxWidth = constraints.maxWidth)
        val cells = rows.map { row -> row.map { it.measure(room) } }
        // the cells of one column first; one over several columns then widens the last of them
        for (several in listOf(false, true)) rows.indices.forEach { r ->
            var column = 0
            rows[r].indices.forEach { c ->
                val span = columns(c, r).coerceAtMost(count - column)
                if (several == span > 1 && span > 0) {
                    val missing = cells[r][c].width - (column until column + span).sumOf { widths[it] } - between * (span - 1)
                    if (missing > 0) widths[column + span - 1] += missing
                }
                column += span
            }
        }
        val heights = cells.map { row -> row.maxOf { it.height } }
        val width = (widths.sum() + between * (count - 1).coerceAtLeast(0)).coerceIn(constraints.minWidth, constraints.maxWidth)
        val height = heights.sum() + verticalSpacing.toFloat().dp.roundToPx() * (rows.size - 1).coerceAtLeast(0)
        layout(width, height.coerceIn(constraints.minHeight, constraints.maxHeight)) {
            var y = 0
            rows.indices.forEach { r ->
                var x = 0
                var column = 0
                rows[r].indices.forEach { c ->
                    val span = columns(c, r).coerceAtMost(count - column)
                    val cell = (column until column + span).sumOf { widths[it] } + between * (span - 1).coerceAtLeast(0)
                    val placeable = cells[r][c]
                    val at = alignment.align(IntSize(placeable.width, placeable.height), IntSize(cell, heights[r]), layoutDirection)
                    placeable.place(x + at.x, y + at.y)
                    x += cell + between
                    column += span
                }
                y += heights[r] + verticalSpacing.toFloat().dp.roundToPx()
            }
        }
    }
}

/** SwiftUI's `GridRow`. */
@Composable
fun OneNativeGridRow(content: @Composable () -> Unit) {
    val row = remember { Any() }
    CompositionLocalProvider(LocalGridRow provides row, content = content)
}

/** One cell; [columns] is SwiftUI's `.gridCellColumns(n)`. */
@Composable
fun OneNativeGridCell(columns: Int = 1, content: @Composable () -> Unit) {
    val row = LocalGridRow.current ?: remember { Any() }
    Box(Modifier.layoutId(GridPlace(row, columns))) { content() }
}
