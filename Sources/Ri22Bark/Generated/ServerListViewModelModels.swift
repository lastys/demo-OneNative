import Foundation
import RxCocoa

extension ServerListViewModel {
    struct Input {
        let selectServer: Driver<Server>
        let copyServer: Driver<Server>
        let deleteServer: Driver<Server>
        // declined (no iOS form): `String`
        // let resetServer: Driver<Pair<Server, String?>>
        // declined (no iOS form): `String`
        // let setServerName: Driver<Pair<Server, String?>>
    }

    struct Output {
        // declined (no iOS form): `String`
        // let servers: Driver<[SectionModel<String, ServerListTableViewCellViewModel>]>
        // declined (no iOS form): `String`
        // let showSnackbar: Driver<String>
        // declined (no iOS form): `String`
        // let copy: Driver<String>
    }
}

