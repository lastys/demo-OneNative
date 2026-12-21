package com.onenative.ri26.screens

import androidx.compose.runtime.compositionLocalOf

val LocalInjected = compositionLocalOf<DIContainer> { DIContainer(appState = AppState(), interactors = DIContainer_Interactors.stub) }
