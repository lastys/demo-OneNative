package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class HomeViewModel                           : androidx.lifecycle.ViewModel(), ViewModelType<HomeViewModel.Input, HomeViewModel.Output> {
    data class Input(val exampleType: Driver<ExampleType>, val testExample: Driver<ExampleType>)
    data class Output(val title: Driver<String>, val exampleText: Driver<String>, val showSnackbar: Driver<String>)
    enum class ExampleType(val rawValue: Int) {
        get(0),
        post(1),
        json(2)
    }
    enum class ExampleParams {
        ;

        companion object {
            val title = "title"
            val body = "body"
            val group = "example"
            val ttl = 600
        }
    }

    @OptIn(kotlinx.coroutines.ExperimentalCoroutinesApi::class) override fun transform(input: Input): Output {
        val title = BehaviorRelay(value = ServerManager.shared.currentServer.displayName)
        val selectedExample = BehaviorRelay(value = ExampleType.get)
        val exampleText = BehaviorRelay(value = makeExampleText(`for` = HomeViewModel.ExampleType.get))
        val showSnackbar = PublishRelay<String>()
        input.exampleType.onEach { type ->
            selectedExample.accept(type)
            exampleText.accept(this.makeExampleText(`for` = type))
        }.launchIn(viewModelScope)
        ServerManager.shared.currentServerUpdateRelay.asDriver().onEach { server ->
            title.accept(server.displayName)
            exampleText.accept(this.makeExampleText(`for` = selectedExample.value))
        }.launchIn(viewModelScope)
        input.testExample.asObservable().flatMapLatest { type -> this.sendTestPush(`for` = type) }.onEach { showSnackbar.accept(it) }.launchIn(viewModelScope)
        return Output(title = title.asDriver(), exampleText = exampleText.asDriver(), showSnackbar = showSnackbar.asDriver())
    }
    fun sendTestPush(`for`: ExampleType): Observable<String> {
        val server = ServerManager.shared.currentServer
        if (!(!server.key.isEmpty())) {
            return flowOf("deviceNotRegistered".localized)
        }
        val request = makeTestRequest(`for` = `for`, server = server)
        if (request == null) {
            return flowOf("InvalidServer".localized)
        }
        return callbackFlow {
            val observer = this
            val task = URLSession.shared.dataTask(with = request) { _, response, error ->
                DispatchQueue.main.async() {
                    run {
                        val response0 = if (error == null) response as? HTTPURLResponse else null
                        if (error == null && response0 != null && (200 until 300).contains(response0.statusCode)) {
                            observer.onNext("testPushSent".localized)
                        } else {
                            observer.onNext("testPushFailed".localized("${(response as? HTTPURLResponse)?.statusCode ?: 0} ${error?.localizedDescription ?: ""}"))
                        }
                    }
                    observer.onCompleted()
                }
            }
            task.resume()
            awaitClose(Disposables.create() { task.cancel() })
        }
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Assignment type mismatch: actual type is 'kotlin.collections.List<com.onenative.bark.screens.URLQueryItem>', but 'kotlin.collections.List<com.onenative.bark.support.URLQueryItem>?' was expected. Original Kotlin as generated:
    // fun makeTestRequest(`for`: ExampleType, server: Server): URLRequest? {
    // val components = URLComponents(string = server.address)
    // if (components == null) {
    // return null
    // }
    // when (val subject0 = `for`) {
    // HomeViewModel.ExampleType.get -> {
    // components.path = components.path + "/${server.key}/${ExampleParams.title.urlEncoded()}/${ExampleParams.body.urlEncoded()}"
    // components.queryItems = listOf(URLQueryItem(name = "group", value = ExampleParams.group), URLQueryItem(name = "ttl", value = swiftString(ExampleParams.ttl)))
    // val url = components.url
    // if (url == null) {
    // return null
    // }
    // return URLRequest(url = url)
    // }
    // HomeViewModel.ExampleType.post -> {
    // components.path = components.path + "/${server.key}"
    // val url = components.url
    // if (url == null) {
    // return null
    // }
    // var request = URLRequest(url = url)
    // request.httpMethod = "POST"
    // request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField = "Content-Type")
    // request.httpBody = "title=${ExampleParams.title.urlEncoded()}&body=${ExampleParams.body.urlEncoded()}&group=${ExampleParams.group.urlEncoded()}&ttl=${ExampleParams.ttl}".data(using = Charsets.UTF_8)
    // return request
    // }
    // HomeViewModel.ExampleType.json -> {
    // components.path = components.path + "/push"
    // val url = components.url
    // if (url == null) {
    // return null
    // }
    // var request = URLRequest(url = url)
    // request.httpMethod = "POST"
    // request.setValue("application/json", forHTTPHeaderField = "Content-Type")
    // request.httpBody = runCatching { JSONSerialization.data(withJSONObject = mapOf("device_key" to server.key, "title" to ExampleParams.title, "body" to ExampleParams.body, "group" to ExampleParams.group, "ttl" to ExampleParams.ttl)) }.getOrNull()
    // return request
    // }
    // }
    // }
    fun makeTestRequest(`for`: ExampleType, server: Server): URLRequest? {
        TODO("Port from Swift: makeTestRequest")
    }
    fun makeExampleText(`for`: ExampleType): String {
        val server = ServerManager.shared.currentServer
        val address = server.cleanAddress
        val key = if (server.key.isEmpty()) "YOUR_KEY" else server.key
        when (val subject0 = `for`) {
            HomeViewModel.ExampleType.get -> {
                return "curl -X GET '${address}/${key}/${ExampleParams.title}/${ExampleParams.body}?group=${ExampleParams.group}&ttl=${ExampleParams.ttl}'"
            }
            HomeViewModel.ExampleType.post -> {
                return "curl -X POST ${address}/${key} \\\n  -d \"title=${ExampleParams.title}\" \\\n  -d \"body=${ExampleParams.body}\" \\\n  -d \"group=${ExampleParams.group}\" \\\n  -d \"ttl=${ExampleParams.ttl}\""
            }
            HomeViewModel.ExampleType.json -> {
                return "curl -X POST ${address}/push \\\n  -H \"Content-Type: application/json\" \\\n  -d '{\n    \"device_key\": \"${key}\",\n    \"title\": \"${ExampleParams.title}\",\n    \"body\": \"${ExampleParams.body}\",\n    \"group\": \"${ExampleParams.group}\",\n    \"ttl\": ${ExampleParams.ttl}\n  }'"
            }
        }
    }
}

