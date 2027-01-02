package com.onenative.countriesswiftui.screens

data class CountriesList_LocaleReader(val container: Container) {
    fun resolve(environment: EnvironmentValues): ViewModifier {
        container.locale = environment.locale
        return DummyViewModifier()
    }
    class Container {
        var locale: java.util.Locale = Locale_backendDefault
    }
    class DummyViewModifier : ViewModifier
}

