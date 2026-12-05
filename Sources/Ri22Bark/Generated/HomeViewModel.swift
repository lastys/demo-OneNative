import Foundation
import Combine
import RxRelay
import RxSwift

/// Translated by OneNative from the Kotlin ViewModel `HomeViewModel` (app\src\main\java\com\onenative\barksrc\screens\HomeViewModel.kt).
final class HomeViewModel: ObservableObject {

    init() {
    }

    func transform(input: Input) -> Output {
        let title = BehaviorRelay(value: ServerManager.shared.currentServer.displayName)
        let selectedExample = BehaviorRelay(value: ExampleType.get)
        let exampleText = BehaviorRelay(value: makeExampleText(HomeViewModel.ExampleType.get))
        let showSnackbar = PublishRelay<String>()
        _ = input.exampleType.asObservable().subscribe(onNext: { type in
            selectedExample.accept(type)
            exampleText.accept(self.makeExampleText(type))
        })
        _ = ServerManager.shared.currentServerUpdateRelay.asDriver(onErrorDriveWith: .empty()).asObservable().subscribe(onNext: { server in
            title.accept(server.displayName)
            exampleText.accept(self.makeExampleText(selectedExample.value))
        })
        _ = input.testExample.asObservable().flatMapLatest { type in self.sendTestPush(type) }.asObservable().subscribe(onNext: { it in
            showSnackbar.accept(it)
        })
        return Output(title: title.asDriver(onErrorDriveWith: .empty()), exampleText: exampleText.asDriver(onErrorDriveWith: .empty()), showSnackbar: showSnackbar.asDriver(onErrorDriveWith: .empty()))
    }

    // TODO(OneNative): `sendTestPush` was not translated — unexpected keyword `for`. The Kotlin it came from:
    //   fun sendTestPush(`for`: ExampleType): Observable<String> {
    //           val server = ServerManager.shared.currentServer
    //           if (!(!server.key.isEmpty())) {
    //               return flowOf("deviceNotRegistered".localized)
    //           }
    //           val request = makeTestRequest(`for` = `for`, server = server)
    //           if (request == null) {
    //               return flowOf("InvalidServer".localized)
    //           }
    //           return callbackFlow {
    //               val observer = this
    //               val task = URLSession.shared.dataTask(with = request) { _, response, error ->
    //                   DispatchQueue.main.async() {
    //                       run {
    //                           val response0 = if (error == null) response as? HTTPURLResponse else null
    //                           if (error == null && response0 != null && (200 until 300).contains(response0.statusCode)) {
    //                               observer.onNext("testPushSent".localized)
    //                           } else {
    //                               observer.onNext("testPushFailed".localized("${(response as? HTTPURLResponse)?.statusCode ?: 0} ${error?.localizedDescription ?: ""}"))
    //                           }
    //                       }
    //                       observer.onCompleted()
    //                   }
    //               }
    //               task.resume()
    //               awaitClose(Disposables.create() { task.cancel() })
    //           }
    //       }
    func sendTestPush(_ `for`: ExampleType) -> Observable<String> {
        fatalError("TODO: port sendTestPush from Kotlin")
    }

    // TODO(OneNative): `makeTestRequest` was not translated — a `when` subject that declares a variable. The Kotlin it came from:
    //   fun makeTestRequest(`for`: ExampleType, server: Server): URLRequest? {
    //           val components = URLComponents(string = server.address)
    //           if (components == null) {
    //               return null
    //           }
    //           when (val subject0 = `for`) {
    //               HomeViewModel.ExampleType.get -> {
    //                   components.path = components.path + "/${server.key}/${ExampleParams.title.urlEncoded()}/${ExampleParams.body.urlEncoded()}"
    //                   components.queryItems = listOf(URLQueryItem(name = "group", value = ExampleParams.group), URLQueryItem(name = "ttl", value = swiftString(ExampleParams.ttl)))
    //                   val url = components.url
    //                   if (url == null) {
    //                       return null
    //                   }
    //                   return URLRequest(url = url)
    //               }
    //               HomeViewModel.ExampleType.post -> {
    //                   components.path = components.path + "/${server.key}"
    //                   val url = components.url
    //                   if (url == null) {
    //                       return null
    //                   }
    //                   var request = URLRequest(url = url)
    //                   request.httpMethod = "POST"
    //                   request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField = "Content-Type")
    //                   request.httpBody = "title=${ExampleParams.title.urlEncoded()}&body=${ExampleParams.body.urlEncoded()}&group=${ExampleParams.group.urlEncoded()}&ttl=${ExampleParams.ttl}".data(using = Charsets.UTF_8)
    //                   return request
    //               }
    //               HomeViewModel.ExampleType.json -> {
    //                   components.path = components.path + "/push"
    //                   val url = components.url
    //                   if (url == null) {
    //                       return null
    //                   }
    //                   var request = URLRequest(url = url)
    //                   request.httpMethod = "POST"
    //                   request.setValue("application/json", forHTTPHeaderField = "Content-Type")
    //                   request.httpBody = runCatching { JSONSerialization.data(withJSONObject = mapOf("device_key" to server.key, "title" to ExampleParams.title, "body" to ExampleParams.body, "group" to ExampleParams.group, "ttl" to ExampleParams.ttl)) }.getOrNull()
    //                   return request
    //               }
    //           }
    //       }
    func makeTestRequest(_ `for`: ExampleType, _ server: Server) -> URLRequest? {
        fatalError("TODO: port makeTestRequest from Kotlin")
    }

    // TODO(OneNative): `makeExampleText` was not translated — a `when` subject that declares a variable. The Kotlin it came from:
    //   fun makeExampleText(`for`: ExampleType): String {
    //           val server = ServerManager.shared.currentServer
    //           val address = server.cleanAddress
    //           val key = if (server.key.isEmpty()) "YOUR_KEY" else server.key
    //           when (val subject0 = `for`) {
    //               HomeViewModel.ExampleType.get -> {
    //                   return "curl -X GET '${address}/${key}/${ExampleParams.title}/${ExampleParams.body}?group=${ExampleParams.group}&ttl=${ExampleParams.ttl}'"
    //               }
    //               HomeViewModel.ExampleType.post -> {
    //                   return "curl -X POST ${address}/${key} \\\n  -d \"title=${ExampleParams.title}\" \\\n  -d \"body=${ExampleParams.body}\" \\\n  -d \"group=${ExampleParams.group}\" \\\n  -d \"ttl=${ExampleParams.ttl}\""
    //               }
    //               HomeViewModel.ExampleType.json -> {
    //                   return "curl -X POST ${address}/push \\\n  -H \"Content-Type: application/json\" \\\n  -d '{\n    \"device_key\": \"${key}\",\n    \"title\": \"${ExampleParams.title}\",\n    \"body\": \"${ExampleParams.body}\",\n    \"group\": \"${ExampleParams.group}\",\n    \"ttl\": ${ExampleParams.ttl}\n  }'"
    //               }
    //           }
    //       }
    func makeExampleText(_ `for`: ExampleType) -> String {
        fatalError("TODO: port makeExampleText from Kotlin")
    }
}

extension HomeViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> HomeViewModel {
        HomeViewModel()
    }
}
