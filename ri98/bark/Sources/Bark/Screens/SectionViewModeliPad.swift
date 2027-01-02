import Foundation
import RxDataSources
import RxSwift

extension SectionViewModel {
    struct Input: Hashable {
    }

    struct Output {
        let items: Observable<[SectionModel<String, SectionItem>]>
    }
}

