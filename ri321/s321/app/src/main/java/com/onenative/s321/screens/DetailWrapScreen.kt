package com.onenative.s321.screens

import androidx.compose.runtime.Composable

/** `DetailWrap` (App/DetailView.swift): a `UIViewControllerRepresentable`. */
@Composable
fun DetailWrapScreen(name: String, picked: String, onPickedChange: (String) -> Unit) {
    DetailControllerScreen(name = name, onDetailControllerDidPick = { name -> onPickedChange(name) }, onDetailControllerDidCancel = { onPickedChange("") })
}
