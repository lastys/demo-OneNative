package com.onenative.ri13

import android.animation.ValueAnimator
import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.util.AttributeSet
import android.view.View

class EasingView(context: Context, attrs: AttributeSet?) : View(context, attrs) {
    private val ball = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = Color.RED }
    private var x = 0f
    private val animator = ValueAnimator.ofFloat(20f, 300f).apply {
        duration = 2000
        repeatCount = ValueAnimator.INFINITE
        repeatMode = ValueAnimator.REVERSE
        addUpdateListener { x = it.animatedValue as Float; invalidate() }
    }
    init { animator.start() }
    override fun onDraw(canvas: Canvas) {
        canvas.drawCircle(x, height / 2f, 16f, ball)
    }
}
