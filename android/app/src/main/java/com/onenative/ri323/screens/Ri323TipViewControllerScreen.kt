package com.onenative.ri323.screens

import com.onenative.ri323.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.material3.OutlinedTextField
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.layout.layout
import androidx.compose.ui.unit.sp
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.material3.SegmentedButton
import androidx.compose.material3.SegmentedButtonDefaults
import androidx.compose.material3.SingleChoiceSegmentedButtonRow
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.width
import androidx.compose.ui.Alignment
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.displayCutout
import androidx.compose.foundation.layout.systemBars
import androidx.compose.foundation.layout.union
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.constraintlayout.compose.Dimension



@OptIn(ExperimentalMaterial3Api::class) @Composable fun Ri323TipViewControllerScreen() {
    var tipValueFieldValue by remember { mutableStateOf("") }
    val tipValueFieldFocus = remember { FocusRequester() }
    var tipValueSegmentSelectedIndex by remember { mutableStateOf(0) }
    var tipButtonText by remember { mutableStateOf("Tip") }
    var moreLabelText by remember { mutableStateOf("more") }
    var toggleOptionalFieldsButtonText by remember { mutableStateOf("Show optional fields") }
    var tipValueFieldHidden by remember { mutableStateOf(true) }
    var breakdownLabelHidden by remember { mutableStateOf(true) }
    var optionalFieldsContainerHidden by remember { mutableStateOf(true) }
    var breakdownVisible by androidx.compose.runtime.saveable.rememberSaveable { mutableStateOf(false) }
    var tipCreditAmount by androidx.compose.runtime.saveable.rememberSaveable { mutableStateOf(java.math.BigDecimal("5")) }
    fun segmentValueChanged() {
        val custom = tipValueSegmentSelectedIndex.toLong() == 3L
        tipValueFieldHidden = !custom
        if (!custom) {
            tipValueFieldValue = ""
        }
        when (tipValueSegmentSelectedIndex.toLong()) {
            0L -> {
                tipCreditAmount = java.math.BigDecimal("5")
            }
            1L -> {
                tipCreditAmount = java.math.BigDecimal("25")
            }
            2L -> {
                tipCreditAmount = java.math.BigDecimal("1000")
            }
            else -> {
                tipCreditAmount = java.math.BigDecimal("0")
                runCatching { tipValueFieldFocus.requestFocus() }
            }
        }
        if (tipCreditAmount.compareTo(java.math.BigDecimal("0")) == 0) {
            tipButtonText = "Tip credits"
            return
        }
        tipButtonText = "Tip " + (Ri323Helper.currencyFormatter.string(tipCreditAmount) ?: "") + " credits"
    }
    fun tipFieldTextChanged() {
        if (tipValueSegmentSelectedIndex.toLong() != 3L) {
            return
        }
        run {
            val tipString = tipValueFieldValue
            val inputAmount = Regex("^\\s*[+-]?(\\d+\\.?\\d*|\\.\\d+)([eE][+-]?\\d+)?").find(tipString)?.value?.trim()?.removePrefix("+")?.toBigDecimalOrNull()
            if (inputAmount != null) {
                tipButtonText = (if (inputAmount.compareTo(java.math.BigDecimal("1")) == 0) "Tip " + (Ri323Helper.currencyFormatter.string(inputAmount) ?: "") + " credit" else "Tip " + (Ri323Helper.currencyFormatter.string(inputAmount) ?: "") + " credits")
            }
        }
    }
    fun moreTapped() {
        breakdownVisible = !breakdownVisible
        breakdownLabelHidden = !breakdownVisible
        moreLabelText = (if (breakdownVisible) "less" else "more")
    }
    fun toggleOptionalFieldsTapped() {
        if (optionalFieldsContainerHidden) {
            optionalFieldsContainerHidden = false
            toggleOptionalFieldsButtonText = "Hide optional fields"
        } else {
            optionalFieldsContainerHidden = true
            toggleOptionalFieldsButtonText = "Show optional fields"
        }
    }
    LaunchedEffect(Unit) {
        fun viewDidLoad() {
            segmentValueChanged()
        }
        viewDidLoad()
    }
    val safeInsets = WindowInsets.systemBars.union(WindowInsets.displayCutout).asPaddingValues()
    val layoutDirection = LocalLayoutDirection.current
    val safeStart = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateLeftPadding(layoutDirection) else safeInsets.calculateRightPadding(layoutDirection)
    val safeEnd = if (layoutDirection == LayoutDirection.Ltr) safeInsets.calculateRightPadding(layoutDirection) else safeInsets.calculateLeftPadding(layoutDirection)
    ConstraintLayout(modifier = Modifier.fillMaxSize()) {
        val (label1, tipValueSegment, tipValueField, tipButton, button1, moreLabel, breakdownLabel, toggleOptionalFieldsButton, stackView1) = createRefs()
        Text(
            text = "Tip the creator",
            fontSize = 17.sp,
            modifier = Modifier.constrainAs(label1) {
            top.linkTo(parent.top, margin = (safeInsets.calculateTopPadding() + 20.dp))
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }
        )
        SingleChoiceSegmentedButtonRow(modifier = Modifier.constrainAs(tipValueSegment) {
            top.linkTo(label1.bottom, margin = 16.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }) {
            listOf("5", "25", "1000", "Other").forEachIndexed { index, label ->
                SegmentedButton(
                    selected = index == tipValueSegmentSelectedIndex,
                    onClick = { if (index != tipValueSegmentSelectedIndex) { tipValueSegmentSelectedIndex = index; segmentValueChanged() } },
                    shape = SegmentedButtonDefaults.itemShape(index = index, count = 4)
                ) { Text(label) }
            }
        }
        OutlinedTextField(
            value = tipValueFieldValue,
            onValueChange = { tipValueFieldValue = it; tipFieldTextChanged() },
            keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal),
            textStyle = androidx.compose.ui.text.TextStyle(fontSize = 14.sp),
            modifier = Modifier.constrainAs(tipValueField) {
            top.linkTo(tipValueSegment.bottom, margin = 16.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }.focusRequester(tipValueFieldFocus).then(if (tipValueFieldHidden) Modifier.layout { measurable, constraints -> measurable.measure(constraints).run { layout(width, height) { } } } else Modifier)
        )
        Button(
            onClick = { /* ONENATIVE-REVIEW: wire up tipButton's action */ },
            modifier = Modifier.constrainAs(tipButton) {
            top.linkTo(tipValueField.bottom, margin = 16.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }
        ) {
            Text(tipButtonText)
        }
        Button(
            onClick = { moreTapped() },
            modifier = Modifier.constrainAs(button1) {
            top.linkTo(tipButton.bottom, margin = 16.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }
        ) {
            Text("Breakdown")
        }
        Text(
            text = moreLabelText,
            fontSize = 17.sp,
            modifier = Modifier.constrainAs(moreLabel) {
            top.linkTo(button1.bottom, margin = 16.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }
        )
        Text(
            text = "Breakdown: 70% to the creator, 30% to the network",
            fontSize = 17.sp,
            modifier = Modifier.constrainAs(breakdownLabel) {
            top.linkTo(moreLabel.bottom, margin = 16.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }.then(if (breakdownLabelHidden) Modifier.layout { measurable, constraints -> measurable.measure(constraints).run { layout(width, height) { } } } else Modifier)
        )
        Button(
            onClick = { toggleOptionalFieldsTapped() },
            modifier = Modifier.constrainAs(toggleOptionalFieldsButton) {
            top.linkTo(breakdownLabel.bottom, margin = 16.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }
        ) {
            Text(toggleOptionalFieldsButtonText)
        }
        Column(modifier = Modifier.constrainAs(stackView1) {
            top.linkTo(toggleOptionalFieldsButton.bottom, margin = 16.dp)
            start.linkTo(parent.start, margin = (safeStart + 20.dp))
            end.linkTo(parent.end, margin = (safeEnd + 20.dp))
            width = Dimension.fillToConstraints
        }, verticalArrangement = Arrangement.spacedBy(8.dp)) {
            if (!optionalFieldsContainerHidden) {
                Text(
                    text = "Optional field: a note to the creator",
                    fontSize = 17.sp,
                    modifier = Modifier.fillMaxWidth()
                )
            }
            Text(
                text = "After the optional fields",
                fontSize = 17.sp,
                modifier = Modifier.fillMaxWidth()
            )
        }
    }
}
