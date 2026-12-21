package com.onenative.ri26.screens

import okhttp3.Interceptor
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.Protocol
import okhttp3.Response
import okhttp3.ResponseBody.Companion.toResponseBody

/**
 * ri-26: restcountries.com v2, the backend of the original countries app, no longer answers (every v2 and v3 call returns "This API version has been deprecated"; v5 needs an API key).
 * This stands in for it, the same way as the iPhone demo's `Ri26FixtureProtocol`: `assets/ri26/countries.json` and `details.json` (written by `tools/ri26-fixtures.js`, in v2's shape) answer
 * `GET /v2/all?...` and `GET /v2/name/<name>`. Everything else (the flag images from flagcdn.com) goes to the network. Written for the run; the converted code is otherwise as OneNative wrote it
 * (one line of HttpSupport.kt adds this interceptor).
 */
object Ri26Fixtures : Interceptor {
    private fun asset(name: String): String =
        OneNativeAppContext.application.assets.open("ri26/$name").bufferedReader().use { it.readText() }

    private val details: org.json.JSONObject by lazy { org.json.JSONObject(asset("details.json")) }

    override fun intercept(chain: Interceptor.Chain): Response {
        val request = chain.request()
        if (request.url.host != "restcountries.com") return chain.proceed(request)
        val parts = request.url.pathSegments   // ["v2", "all"] or ["v2", "name", "Afghanistan"]
        val body = when {
            parts.size == 2 && parts[1] == "all" -> asset("countries.json")
            parts.size == 3 && parts[1] == "name" -> details.optJSONObject(parts[2])?.let { "[$it]" }
            else -> null
        }
        return Response.Builder().request(request).protocol(Protocol.HTTP_1_1)
            .code(if (body != null) 200 else 404).message(if (body != null) "OK" else "Not Found")
            .body((body ?: "").toResponseBody("application/json".toMediaType())).build()
    }
}
