import Foundation

struct CountriesList_LocaleReader {
    let container: Container

    // from CountriesList_LocaleReader.resolve
    func resolve(environment: EnvironmentValues) -> ViewModifier {
        container.locale = environment.locale
        return DummyViewModifier()
    }
}

