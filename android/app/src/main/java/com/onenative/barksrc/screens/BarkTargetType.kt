package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class ProviderCache {
    // ONENATIVE-REVIEW (confidence: low): not translated — it uses `NSLock`, which has no Android counterpart in this project. Original Kotlin as generated:
    // val lock = NSLock()
    val lock: Any?
        get() = TODO("Port from Swift: lock")
    var providers: MutableMap<String, Any> = mutableMapOf()
    // ONENATIVE-REVIEW (confidence: low): not translated — its signature uses a generic method. Original Swift:
    // func provider(for key: String, create: () -> T) -> T {
    //     lock.lock()
    //     defer { lock.unlock() }
    //     if let provider = providers[key] as? T { return provider }
    //     let provider = create()
    //     providers[key] = provider
    //     return provider
    // }
    fun <T> provider(`for`: String, create: () -> T): T {
        TODO("Port from Swift: provider")
    }
    companion object {
        val shared = ProviderCache()
    }
}

interface BarkTargetType {
    val parameters: Map<String, Any>?
}

val BarkTargetType.headers: Map<String, String>?
    get() = null
// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Cannot access 'constructor(): Uri': it is package-private in 'android/net/Uri'. Original Kotlin as generated:
// val BarkTargetType.baseURL: android.net.Uri
// get() = URL(string = ServerManager.shared.currentServer.address)!!
val BarkTargetType.baseURL: android.net.Uri
    get() = TODO("Port from Swift: baseURL")
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `Moya`, which has no Android counterpart in this project. Original Kotlin as generated:
// val BarkTargetType.method: Moya.Method
// get() = HomeViewModel.ExampleType.get
val BarkTargetType.method: Any?
    get() = TODO("Port from Swift: method")
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `ParameterEncoding`, which has no Android counterpart in this project. Original Kotlin as generated:
// val BarkTargetType.parameterEncoding: ParameterEncoding
// get() = URLEncoding.default
val BarkTargetType.parameterEncoding: Any?
    get() = TODO("Port from Swift: parameterEncoding")
val BarkTargetType.sampleData: Data
    get() = Data()
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `Task`, which has no Android counterpart in this project. Original Kotlin as generated:
// val BarkTargetType.task: Task
// get() = requestTaskWithParameters
val BarkTargetType.task: Any?
    get() = TODO("Port from Swift: task")
// ONENATIVE-REVIEW (confidence: low): not translated — the body uses a destructuring `for`; also not translatable as an expression tree: a tuple-destructuring `for` - `for (key, value) in parameters {                 defaultParameters[key] = value           ...`. Original Swift:
// var requestTaskWithParameters: Task {
//     var defaultParameters: [String: Any] = [:]
//     // 协议参数
//     if let parameters = self.parameters {
//         for (key, value) in parameters {
//             defaultParameters[key] = value
//         }
//     }
//     return Task.requestParameters(parameters: defaultParameters, encoding: parameterEncoding)
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `Task`, which has no Android counterpart in this project. Original Kotlin as generated:
// val BarkTargetType.requestTaskWithParameters: Task
// get() = TODO("Port from Swift: requestTaskWithParameters")
val BarkTargetType.requestTaskWithParameters: Any?
    get() = TODO("Port from Swift: requestTaskWithParameters")

class LogPlugin {
    // ONENATIVE-REVIEW (confidence: low): not translated — it uses `RequestType`, which has no Android counterpart in this project. Original Kotlin as generated:
    // fun willSend(request: RequestType, target: TargetType) {
    // println("\n-------------------\n准备请求: ${target.path}")
    // println("请求方式: ${target.method.rawValue}")
    // ((target as? BarkTargetType)?.parameters)?.let { params ->
    // println(params)
    // }
    // println("\n")
    // }
    fun willSend(request: Any?, target: Any?) {
        TODO("Port from Swift: willSend")
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — it uses `TargetType`, which has no Android counterpart in this project. Original Kotlin as generated:
    // fun didReceive(result: Result<Response, MoyaError>, target: TargetType) {
    // print("\n-------------------\n请求结束: ${target.path}")
    // run {
    // val data = runCatching { result.get().data }.getOrNull()
    // if (data != null) {
    // val resutl = String(data = data, encoding = String.Encoding.utf8)
    // if (resutl != null) {
    // print("请求结果: ${resutl}")
    // }
    // }
    // }
    // print("\n")
    // }
    fun didReceive(result: Any?, target: Any?) {
        TODO("Port from Swift: didReceive")
    }
}

