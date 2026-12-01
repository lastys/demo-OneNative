package com.onenative.ri13

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.Path
import android.graphics.Shader
import android.util.AttributeSet
import android.view.View

class ShapesView(context: Context, attrs: AttributeSet?) : View(context, attrs) {
    private val fill = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = Color.parseColor("#336699") }
    private val red = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = Color.RED }
    private val edge = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = Color.BLACK; style = Paint.Style.STROKE; strokeWidth = 4f }
    private val text = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = Color.BLACK; textSize = 28f }
    private val shade = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        shader = LinearGradient(0f, 0f, 120f, 0f, Color.YELLOW, Color.MAGENTA, Shader.TileMode.CLAMP)
    }
    private val curve = Path().apply {
        moveTo(20f, 180f)
        quadTo(70f, 120f, 120f, 180f)
        cubicTo(150f, 120f, 190f, 240f, 220f, 180f)
    }

    override fun onDraw(canvas: Canvas) {
        super.onDraw(canvas)
        canvas.drawRect(20f, 20f, 120f, 80f, fill)
        canvas.drawCircle(170f, 50f, 30f, red)
        canvas.drawOval(220f, 20f, 320f, 80f, edge)
        canvas.drawRoundRect(20f, 100f, 140f, 150f, 16f, 16f, shade)
        canvas.drawArc(170f, 100f, 230f, 160f, -90f, 270f, true, fill)
        canvas.drawLine(250f, 100f, 330f, 160f, edge)
        canvas.drawPath(curve, edge)
        canvas.drawText("OneNative", 240f, 190f, text)
    }
}
