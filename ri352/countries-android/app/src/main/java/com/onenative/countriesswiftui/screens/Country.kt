package com.onenative.countriesswiftui.screens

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
    fun encode(to: SwiftEncoder) {
        var container = to.container()
        container.encode(name, "name")
        container.encode(translations, "translations")
        container.encode(population, "population")
        container.encodeIfPresent(flag, "alpha2Code")
        container.encode(alpha3Code, "alpha3Code")
    }
    enum class CodingKeys(val rawValue: String) {
        name_("name"),
        translations("translations"),
        population("population"),
        flag("alpha2Code"),
        alpha3Code("alpha3Code")
    }
    companion object {
        fun decode(from: SwiftDecoder): ApiModel_Country {
            val name: String
            val translations: Map<String, String?>
            val population: Int
            val flag: android.net.Uri?
            val alpha3Code: String
            val values = from.container()
            name = values.decode<String>("name")
            translations = values.decode<Map<String, String?>>("translations")
            population = values.decode<Int>("population")
            val alpha2orFlagURLFound = runCatching { values.decode<String>("alpha2Code") }.getOrNull()
            if (alpha2orFlagURLFound != null) {
                val alpha2orFlagURL = alpha2orFlagURLFound!!
                val urlString = if (alpha2orFlagURL.count() == 2) "https://flagcdn.com/w640/${alpha2orFlagURL.lowercase()}.jpg" else alpha2orFlagURL
                flag = swiftUrl(urlString)
            } else { flag = null }
            alpha3Code = values.decode<String>("alpha3Code")
            return ApiModel_Country(name = name, translations = translations, population = population, flag = flag, alpha3Code = alpha3Code)
        }
    }
}

object ApiModel_CountrySerializer : kotlinx.serialization.KSerializer<ApiModel_Country> {
    override val descriptor: kotlinx.serialization.descriptors.SerialDescriptor = kotlinx.serialization.descriptors.buildClassSerialDescriptor("ApiModel_Country")
    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): ApiModel_Country =
        ApiModel_Country.decode(SwiftDecoder(decoder))
    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: ApiModel_Country) =
        SwiftEncoder.write(encoder) { value.encode(it) }
}

