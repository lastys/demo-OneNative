import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `ServerListViewModel` (app/src/main/java/com/onenative/bark/screens/ServerListViewModel.kt).
final class ServerListViewModel: ObservableObject {
    // declined (no iOS form): `String`
    // var serverStates: [String: Bool] = [:]

    init() {
    }

    func transform(input: Input) -> Output {
        // declined (no iOS form): `String` has no iOS counterpart. The Swift that was here:
        // let showSnackbar = PublishRelay<String>()
        // let copy = input.copyServer.map { server in "\(server.address)/\(server.key)/" }
        // _ = input.setServerName.asObservable().subscribe(onNext: { pair in
        // let (server, name) = (pair.first, pair.second)
        // ServerManager.shared.setServerName(server, name)
        // })
        // let deleteCheck = input.deleteServer.map { server in
        // if (ServerManager.shared.servers.count > 1) {
        // return Optional(server)
        // }
        // return nil
        // }.asObservable()
        // _ = deleteCheck.filter { $0 == nil }.map { _ in "deleteFailed".localized }.asObservable().subscribe(onNext: { it in
        // showSnackbar.accept(it)
        // })
        // let delete = deleteCheck.compactMap { $0 }.flatMapLatest { server in
        // if (server.key.count > 0) {
        // return BarkApi.register(server.address, server.key, "deleted").request().filterResponseError()
        // }
        // return Observable.just(Result.success(JSON())).delay(.milliseconds(300), scheduler: MainScheduler.instance)
        // }
        // let serverDeleted = delete.withLatestFrom(input.deleteServer).map { server in ServerManager.shared.removeServer(server) }
        // _ = serverDeleted.map { _ in "deletedSuccessfully".localized }.asObservable().subscribe(onNext: { it in
        // showSnackbar.accept(it)
        // })
        // let resetServer = input.resetServer.map { Triple($0.first, $0.second, Client.shared.deviceToken.value) }.asObservable()
        // _ = resetServer.filter { ($0.third?.count ?? 0) <= 0 }.map { _ in "resetFailed2".localized }.asObservable().subscribe(onNext: { it in
        // showSnackbar.accept(it)
        // })
        // _ = resetServer.filter { ($0.third?.count ?? 0) > 0 && $0.first.key.count > 0 }.flatMapLatest { BarkApi.register($0.first.address, $0.first.key, "deleted").request().filterResponseError() }.asObservable().subscribe()
        // let serverReseted = resetServer.filter { ($0.third?.count ?? 0) > 0 }.flatMapLatest { r in
        // let server = r.first
        // let newKey = r.second
        // let deviceToken = r.third!
        // return BarkApi.register(server.address, newKey, deviceToken).request().filterResponseError()
        // }.map { result in
        // let subject0 = result
        // switch subject0 {
        // case .success(let subject0_value):
        // let json = subject0_value
        // return json["data", "key"].rawString()
        // case .failure(_):
        // return nil
        // }
        // }
        // let serverResetSuccess = serverReseted.compactMap { $0 }.withLatestFrom(input.resetServer) { newKey, r in
        // let server = r.first
        // server.key = newKey
        // ServerManager.shared.updateServerKey(server)
        // }
        // _ = serverReseted.filter { $0 == nil }.map { _ in "resetFailed".localized }.asObservable().subscribe(onNext: { it in
        // showSnackbar.accept(it)
        // })
        // let serverStateChanged = PublishRelay<Void>()
        // _ = ServerManager.shared.servers.map { server in
        // return BarkApi.ping(server.address).request().filterResponseError().map { result in
        // let subject1 = result
        // switch subject1 {
        // case .success(_):
        // self.serverStates[server.id] = true
        // case .failure(_):
        // self.serverStates[server.id] = false
        // }
        // }
        // }.merge().asObservable().subscribe(onNext: { it in
        // serverStateChanged.accept(())
        // })
        // let servers = Observable.merge(Observable.just(()), serverDeleted.asObservable(), serverResetSuccess.asObservable(), input.setServerName.map { _ in () }.asObservable(), serverStateChanged.asObservable()).map { [SectionModel(model: "servers", items: ServerManager.shared.servers.map { ServerListTableViewCellViewModel(server: $0, state: self.serverStates[$0.id]) })] }.asDriver(onErrorDriveWith: .empty())
        // _ = input.selectServer.asObservable().subscribe(onNext: { server in
        // ServerManager.shared.setCurrentServer(server.id)
        // showSnackbar.accept("setSuccessfully".localized)
        // })
        // return Output(servers: servers.asDriver(onErrorDriveWith: .empty()), showSnackbar: showSnackbar.asDriver(onErrorDriveWith: .empty()), copy: copy)
        // 
        fatalError("declined (no iOS form): String")
    }
}

extension ServerListViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> ServerListViewModel {
        ServerListViewModel()
    }
}
