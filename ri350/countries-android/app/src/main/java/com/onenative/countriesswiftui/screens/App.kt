package com.onenative.countriesswiftui.screens

val AppEnvironment.onChangeHandler: (EnvironmentValues.Diff) -> Unit
    get() {
        return { diff ->
            if (!diff.isDisjoint(with = EnvironmentValues.Diff(EnvironmentValues.Diff.locale, EnvironmentValues.Diff.sizeCategory))) {
                this.diContainer.appState[WritableKeyPath({ it.routing }, { root, value -> root.copy(routing = value) })] = AppState_ViewRouting()
            }
        }
    }

