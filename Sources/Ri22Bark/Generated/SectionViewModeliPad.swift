import Foundation
import RxDataSources
import RxSwift
import UIKit

struct SectionItem {
    let image: UIImage?
    let title: String
}

extension SectionViewModel {
    struct Input: Hashable {
    }

    struct Output {
        let items: Observable<[SectionModel<String, SectionItem>]>
    }
}

