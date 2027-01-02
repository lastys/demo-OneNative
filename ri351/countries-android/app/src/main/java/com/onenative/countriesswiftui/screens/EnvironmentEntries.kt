package com.onenative.countriesswiftui.screens

import androidx.compose.runtime.compositionLocalOf

val LocalInjected = compositionLocalOf<DIContainer> { DIContainer(appState = AppState(), interactors = DIContainer_Interactors.stub) }
