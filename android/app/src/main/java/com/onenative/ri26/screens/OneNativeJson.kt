package com.onenative.ri26.screens

/** Swift's `JSONDecoder`: kotlinx.serialization, ignoring keys the model does not name, as Swift's decoder does (remaining-issues 26). */
val SwiftJson = kotlinx.serialization.json.Json { ignoreUnknownKeys = true }

/** `JSONDecoder().decode(T.self, from: data)`. */
inline fun <reified T> swiftDecode(data: ByteArray): T = SwiftJson.decodeFromString(data.decodeToString())
