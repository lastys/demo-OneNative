import Foundation
import Combine
import RxDataSources
import RxSwift
import UIKit

/// Translated by OneNative from the Kotlin ViewModel `SectionViewModel` (app\src\main\java\com\onenative\barksrc\screens\SectionViewModeliPad.kt).
final class SectionViewModel: ObservableObject {

    init() {
    }

    func initSectionItems() -> Observable<[SectionModel<String, SectionItem>]> {
        let sectionItems = [SectionItem(image: UIImage(named: "baseline_gite_black_24pt"), title: "service".localized), SectionItem(image: UIImage(systemName: "clock.arrow.circlepath"), title: "historyMessage".localized), SectionItem(image: UIImage(named: "baseline_manage_accounts_black_24pt"), title: "settings".localized)]
        let section = [SectionModel(model: "", items: sectionItems)]
        return Observable.just(section)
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
