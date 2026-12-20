import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `NewServerViewModel` (app/src/main/java/com/onenative/bark/screens/NewServerViewModel.kt).
final class NewServerViewModel: ObservableObject {
    // declined (no iOS form): `String`
    // var url: String = ""
    // declined (no iOS form): `String`
    // let pop: PublishRelay<String> = PublishRelay<String>()

    init() {
    }

    func transform(input: Input) -> Output {
        // declined (no iOS form): `String` has no iOS counterpart. The Swift that was here:
        // let showKeyboard = PublishRelay<Bool>()
        // let urlText = PublishRelay<String>()
        // let showSnackbar = PublishRelay<String>()
        // let notice = input.noticeClick.map { _ in URL(string: "deployUrl".localized)! }.asDriver(onErrorDriveWith: .empty())
        // _ = input.viewDidAppear.map { _ in "https://" }.asObservable().take(1).asObservable().subscribe(onNext: { text in
        // showKeyboard.accept(true)
        // urlText.accept(text)
        // })
        // _ = input.didScan.compactMap { text in URL(string: text) }.asObservable().subscribe(onNext: { url in
        // urlText.accept(String(describing: url))
        // })
        // _ = input.done.asObservable().flatMapLatest { url in
        // showKeyboard.accept(false)
        // if (URL(string: url) != nil) {
        // self.url = url
        // return BarkApi.ping(url).request().filterResponseError()
        // } else {
        // showSnackbar.accept("InvalidURL".localized)
        // return Observable.empty()
        // }
        // }.asObservable().subscribe(onNext: { response in
        // let subject0 = response
        // switch subject0 {
        // case .success(_):
        // let server = Server(address: self.url, key: "")
        // ServerManager.shared.addServer(server)
        // ServerManager.shared.setCurrentServer(server.id)
        // ServerManager.shared.syncAllServers()
        // self.pop.accept(URL(string: self.url)?.host ?? "")
        // showSnackbar.accept("AddedSuccessfully".localized)
        // case .failure(let subject0_error):
        // let error = subject0_error
        // showSnackbar.accept("\("InvalidServer".localized)\(error.rawString())")
        // }
        // })
        // return Output(showKeyboard: showKeyboard.asDriver(onErrorDriveWith: .empty()), notice: notice, urlText: urlText.asDriver(onErrorDriveWith: .empty()), showSnackbar: showSnackbar.asDriver(onErrorDriveWith: .empty()), pop: pop.asDriver(onErrorDriveWith: .empty()))
        // 
        fatalError("declined (no iOS form): String")
    }
}

extension NewServerViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> NewServerViewModel {
        NewServerViewModel()
    }
}
