package com.onenative.swiftuiforms.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color

/** `RedController` (Forms/Views/RedView.swift): a `UIViewControllerRepresentable`. */
@Composable
fun RedControllerScreen() {
    Box(modifier = Modifier.fillMaxSize().background(Color.Red))
}
