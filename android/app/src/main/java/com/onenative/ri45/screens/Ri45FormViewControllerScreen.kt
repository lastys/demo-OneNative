package com.onenative.ri45.screens

import com.onenative.demo.autolayout.*
import androidx.compose.material3.Button
import androidx.compose.material3.Text
import androidx.compose.ui.unit.sp
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.width
import androidx.compose.ui.Alignment
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.constraintlayout.compose.ConstraintLayout
import androidx.compose.ui.layout.layoutId
import androidx.constraintlayout.compose.Dimension

@Composable
fun Ri45FormViewControllerScreen() {
    AutoLayoutContainer(
        modifier = Modifier.fillMaxSize(),
        constraints = listOf(
            LayoutConstraint("stackView1", Anchor.Leading, Relation.Equal, "parent", Anchor.Leading, 1.0, 20.0, 1000.0),
            LayoutConstraint("stackView1", Anchor.Trailing, Relation.Equal, "parent", Anchor.Trailing, 1.0, -20.0, 1000.0),
            LayoutConstraint("stackView1", Anchor.Top, Relation.Equal, "parent", Anchor.Top, 1.0, 40.0, 1000.0),
            LayoutConstraint("label6", Anchor.Leading, Relation.Equal, "parent", Anchor.Leading, 1.0, 20.0, 1000.0),
            LayoutConstraint("label7", Anchor.Top, Relation.Equal, "stackView1", Anchor.Bottom, 1.0, 24.0, 1000.0),
            LayoutConstraint("label7", Anchor.Trailing, Relation.Equal, "parent", Anchor.Trailing, 1.0, -20.0, 1000.0),
            LayoutConstraint("label6", Anchor.FirstBaseline, Relation.Equal, "label7", Anchor.FirstBaseline, 1.0, 0.0, 1000.0),
        ),
        contentViews = setOf("label1", "label2", "label3", "label4", "label5", "button1", "button2", "label6", "label7"),
        contentPriorities = mapOf("label1" to ContentPriorities(251.0, 251.0, 750.0, 750.0), "label2" to ContentPriorities(251.0, 251.0, 750.0, 750.0), "label3" to ContentPriorities(251.0, 251.0, 750.0, 750.0), "label4" to ContentPriorities(251.0, 251.0, 750.0, 750.0), "label5" to ContentPriorities(251.0, 251.0, 750.0, 750.0), "label6" to ContentPriorities(251.0, 251.0, 750.0, 750.0), "label7" to ContentPriorities(251.0, 251.0, 750.0, 750.0)),
        stacks = listOf(
            StackArrangement("stackView1", listOf("label1", "label2", "stackView2", "stackView3"), vertical = true, spacing = 12.0, distribution = Distribution.Fill, alignment = StackAlignment.Fill),
            StackArrangement("stackView2", listOf("label3", "label4", "label5"), vertical = false, spacing = 8.0, distribution = Distribution.EqualCentering, alignment = StackAlignment.Fill),
            StackArrangement("stackView3", listOf("button1", "button2"), vertical = false, spacing = 12.0, distribution = Distribution.FillEqually, alignment = StackAlignment.Fill),
        ),
    ) {
        Box(modifier = Modifier.layoutId("stackView1"))
        Text(
            text = "Confirm your email",
            fontSize = 20.sp,
            fontWeight = FontWeight.Bold,
            modifier = Modifier.layoutId("label1")
        )
        Text(
            text = "We sent a six-digit code to your address. Enter it below within ten minutes, or ask for a new one if it does not arrive.",
            fontSize = 17.sp,
            modifier = Modifier.layoutId("label2")
        )
        Box(modifier = Modifier.layoutId("stackView2"))
        Text(
            text = "1 Email",
            fontSize = 15.sp,
            modifier = Modifier.layoutId("label3")
        )
        Text(
            text = "2 Code",
            fontSize = 15.sp,
            modifier = Modifier.layoutId("label4")
        )
        Text(
            text = "3 Done",
            fontSize = 15.sp,
            modifier = Modifier.layoutId("label5")
        )
        Box(modifier = Modifier.layoutId("stackView3"))
        Button(
            onClick = { /* ONENATIVE-REVIEW: wire up button1's action */ },
            modifier = Modifier.layoutId("button1")
        ) {
            Text("Resend")
        }
        Button(
            onClick = { /* ONENATIVE-REVIEW: wire up button2's action */ },
            modifier = Modifier.layoutId("button2")
        ) {
            Text("Continue")
        }
        Text(
            text = "Total due",
            fontSize = 15.sp,
            modifier = Modifier.layoutId("label6")
        )
        Text(
            text = "12.00",
            fontSize = 28.sp,
            fontWeight = FontWeight.Bold,
            modifier = Modifier.layoutId("label7")
        )
    }
}

