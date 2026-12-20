import Foundation
import RxCocoa

extension NewServerViewModel {
    struct Input {
        let noticeClick: Driver<Void>
        // declined (no iOS form): `String`
        // let done: Driver<String>
        let viewDidAppear: Driver<Void>
        // declined (no iOS form): `String`
        // let didScan: Driver<String>
    }

    struct Output {
        let showKeyboard: Driver<Bool>
        let notice: Driver<URL>
        // declined (no iOS form): `String`
        // let urlText: Driver<String>
        // declined (no iOS form): `String`
        // let showSnackbar: Driver<String>
        // declined (no iOS form): `String`
        // let pop: Driver<String>
    }
}

