package com.onenative.countriesswiftui.screens

enum class ApiModel {
    
}

interface WebRepository {
    val session: URLSession
    val baseURL: String
}

suspend inline fun <reified Value> WebRepository.call(endpoint: APICall, httpCodes: HTTPCodes = HTTPCodes_success): Value {
    val request = endpoint.urlRequest(baseURL = baseURL)
    val (data, response) = session.data(request)
    val code = (response as? HTTPURLResponse)?.statusCode ?: throw APIError.unexpectedResponse
    if (!(httpCodes.contains(code))) { throw APIError.httpCode(code) }
    try {
        return swiftDecode<Value>(data)
    } catch (error: Exception) {
        throw APIError.unexpectedResponse
    }
}

interface APICall {
    val path: String
    val method: String
    val headers: Map<String, String>?
    fun body(): ByteArray?
}

sealed class APIError : Exception() {
    object invalidURL : APIError()
    data class httpCode(val value: HTTPCode) : APIError()
    object unexpectedResponse : APIError()
    object imageDeserialization : APIError()
    override val message: String? get() = errorDescription
}

val APIError.errorDescription: String?
    get() {
        return when (this) {
            APIError.invalidURL -> "Invalid URL"
            is APIError.httpCode -> {
                val code = (this as APIError.httpCode).value
                "Unexpected HTTP code: ${code}"
            }
            APIError.unexpectedResponse -> "Unexpected response from the server"
            APIError.imageDeserialization -> "Cannot deserialize image from Data"
        }
    }

fun APICall.urlRequest(baseURL: String): URLRequest {
    val url = swiftUrl(baseURL + path) ?: throw APIError.invalidURL
    var request = URLRequest(url = url)
    request.httpMethod = method
    request.allHTTPHeaderFields = headers
    request.httpBodyBytes = body()
    return request
}

val HTTPCodes_success by lazy { 200 ..< 300 }

typealias HTTPCode = Int
typealias HTTPCodes = OpenEndRange<HTTPCode>

