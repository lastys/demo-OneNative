package com.onenative.swiftuiforms.screens

/** `HeightKey` (Forms/Views/MeasuredView.swift): a `PreferenceKey` of the app. */
object HeightKey : PreferenceKey<Double> {
    override val defaultValue: Double = 0.0

    override fun reduce(value: Double, nextValue: () -> Double): Double {
        var joined = value
        joined = maxOf(joined, nextValue())
        return joined
    }
}
