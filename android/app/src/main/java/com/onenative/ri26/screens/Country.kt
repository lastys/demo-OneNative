package com.onenative.ri26.screens

fun DBModel_Country.name(locale: java.util.Locale): String {
    val localeId = locale.shortIdentifier
    (translations[localeId])?.let { value ->
    value?.let { localizedName ->
        return localizedName

    }
    }
    return name
}

@kotlinx.serialization.Serializable(with = ApiModel_CountrySerializer::class)
data class ApiModel_Country(val name: String, val translations: Map<String, String?>, val population: Int, val flag: android.net.Uri?, val alpha3Code: String) {
    enum class CodingKeys(val rawValue: String) {
        name_("name"),
        translations("translations"),
        population("population"),
        flag("alpha2Code"),
        alpha3Code("alpha3Code")
    }
    companion object {
    }
}

object ApiModel_CountrySerializer : kotlinx.serialization.KSerializer<ApiModel_Country> {
    override val descriptor = kotlinx.serialization.descriptors.buildClassSerialDescriptor("ApiModel_Country")
    private val json = kotlinx.serialization.json.Json { ignoreUnknownKeys = true }

    private inline fun <reified T> kotlinx.serialization.json.JsonObject.decode(key: ApiModel_Country.CodingKeys): T =
        json.decodeFromJsonElement(kotlinx.serialization.serializer<T>(), this[key.rawValue] ?: throw kotlinx.serialization.SerializationException("missing key ${key.rawValue}"))

    private inline fun <reified T> kotlinx.serialization.json.JsonObject.decodeIfPresent(key: ApiModel_Country.CodingKeys): T? =
        this[key.rawValue]?.takeIf { it !is kotlinx.serialization.json.JsonNull }?.let { json.decodeFromJsonElement(kotlinx.serialization.serializer<T>(), it) }

    private fun element(value: Any?): kotlinx.serialization.json.JsonElement = when (value) {
        null -> kotlinx.serialization.json.JsonNull
        is Boolean -> kotlinx.serialization.json.JsonPrimitive(value)
        is Number -> kotlinx.serialization.json.JsonPrimitive(value)
        is String -> kotlinx.serialization.json.JsonPrimitive(value)
        is Map<*, *> -> kotlinx.serialization.json.JsonObject(value.entries.associate { it.key.toString() to element(it.value) })
        is Iterable<*> -> kotlinx.serialization.json.JsonArray(value.map { element(it) })
        else -> kotlinx.serialization.json.JsonPrimitive(value.toString())
    }

    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): ApiModel_Country {
        val values = (decoder as kotlinx.serialization.json.JsonDecoder).decodeJsonElement() as kotlinx.serialization.json.JsonObject
        val name: String
        val translations: Map<String, String?>
        val population: Int
        val flag: android.net.Uri?
        val alpha3Code: String
        name = values.decode<String>(ApiModel_Country.CodingKeys.name_)
        translations = values.decode<Map<String, String?>>(ApiModel_Country.CodingKeys.translations)
        population = values.decode<Int>(ApiModel_Country.CodingKeys.population)
        if (runCatching({ values.decode<String>(ApiModel_Country.CodingKeys.flag) }).getOrNull() != null) {
        val alpha2orFlagURL = runCatching({ values.decode<String>(ApiModel_Country.CodingKeys.flag) }).getOrNull()!!
        val urlString = if (alpha2orFlagURL.count() == 2) "https://flagcdn.com/w640/${alpha2orFlagURL.lowercase()}.jpg" else alpha2orFlagURL
        flag = swiftUrl(urlString)
        } else { flag = null }
        alpha3Code = values.decode<String>(ApiModel_Country.CodingKeys.alpha3Code)
        return ApiModel_Country(name = name, translations = translations, population = population, flag = flag, alpha3Code = alpha3Code)
    }

    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: ApiModel_Country) {
        (encoder as kotlinx.serialization.json.JsonEncoder).encodeJsonElement(kotlinx.serialization.json.JsonObject(mapOf(
            "name" to element(value.name),
            "translations" to element(value.translations),
            "population" to element(value.population),
            "alpha2Code" to element(value.flag),
            "alpha3Code" to element(value.alpha3Code)
        )))
    }
}

