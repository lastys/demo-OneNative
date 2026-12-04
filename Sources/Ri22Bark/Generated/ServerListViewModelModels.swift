import Foundation
import RxCocoa
import RxDataSources

extension ServerListViewModel {
    struct Input {
        let selectServer: Driver<Server>
        let copyServer: Driver<Server>
        let deleteServer: Driver<Server>
        let resetServer: Driver<(Server, String?)>
        let setServerName: Driver<(Server, String?)>
    }

    struct Output {
        let servers: Driver<[SectionModel<String, ServerListTableViewCellViewModel>]>
        let showSnackbar: Driver<String>
        let copy: Driver<String>
    }
}

