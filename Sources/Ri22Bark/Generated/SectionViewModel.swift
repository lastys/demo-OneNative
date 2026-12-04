import Foundation
import Combine
import RxDataSources
import RxSwift

/// Translated by OneNative from the Kotlin ViewModel `SectionViewModel` (app\src\main\java\com\onenative\barksrc\screens\SectionViewModeliPad.kt).
final class SectionViewModel: ObservableObject {

    init() {
    }

    // TODO(OneNative): `initSectionItems` was not translated — the call `UIImage(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function. The Kotlin it came from:
    //   fun initSectionItems(): Observable<List<SectionModel<String, SectionItem>>> {
    //           val sectionItems = listOf(SectionItem(image = UIImage(named = "baseline_gite_black_24pt"), title = "service".localized), SectionItem(image = Icon.history, title = "historyMessage".localized), SectionItem(image = UIImage(named = "baseline_manage_accounts_black_24pt"), title = "settings".localized))
    //           val section = listOf(SectionModel(model = "", items = sectionItems))
    //           return flowOf(section)
    //       }
    func initSectionItems() -> Observable<[SectionModel<String, SectionItem>]> {
        fatalError("TODO: port initSectionItems from Kotlin")
    }

    func transform(input: Input) -> Output {
        let sectionItems = initSectionItems()
        return Output(items: sectionItems)
    }
}

extension SectionViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> SectionViewModel {
        SectionViewModel()
    }
}
