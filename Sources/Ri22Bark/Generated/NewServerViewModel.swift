import Foundation
import Combine
import RxRelay
import RxSwift

/// Translated by OneNative from the Kotlin ViewModel `NewServerViewModel` (app\src\main\java\com\onenative\barksrc\screens\NewServerViewModel.kt).
final class NewServerViewModel: ObservableObject {
    var url: String = ""
    let pop: PublishRelay<String> = PublishRelay<String>()

    init() {
    }

    func transform(input: Input) -> Output {
        let showKeyboard = PublishRelay<Bool>()
        let urlText = PublishRelay<String>()
        let showSnackbar = PublishRelay<String>()
        let notice = input.noticeClick.map { urlOrNull("deployUrl".localized)! }.asDriver()
        _ = input.viewDidAppear.map { "https://" }.asObservable().take(1).asObservable().subscribe(onNext: { text in
            showKeyboard.accept(true)
            urlText.accept(text)
        })
        _ = input.didScan.compactMap { text in urlOrNull(text) }.asObservable().subscribe(onNext: { url in
            urlText.accept(url.toString())
        })
        _ = input.done.asObservable().flatMapLatest { url in
    showKeyboard.accept(false)
    if (urlOrNull(url) != nil) {
        self.url = url
        return BarkApi.ping(baseURL: url).request().filterResponseError()
    } else {
        showSnackbar.accept("InvalidURL".localized)
        return Observable.empty()
    }
}.asObservable().subscribe(onNext: { response in
            let subject0 = response
            switch subject0 {
            case .success(_):
            let server = Server(address: self.url, key: "")
            ServerManager.shared.addServer(server)
            ServerManager.shared.setCurrentServer(server.id)
            ServerManager.shared.syncAllServers()
            self.pop.accept(urlOrNull(self.url)?.host ?? "")
            showSnackbar.accept("AddedSuccessfully".localized)
            case .failure(let subject0_error):
            let error = subject0_error
            showSnackbar.accept("\("InvalidServer".localized)\(error.rawString())")
            }
        })
        return Output(showKeyboard: showKeyboard.asDriver(), notice: notice, urlText: urlText.asDriver(), showSnackbar: showSnackbar.asDriver(), pop: pop.asDriver())
    }
}

extension NewServerViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> NewServerViewModel {
        NewServerViewModel()
    }
}
