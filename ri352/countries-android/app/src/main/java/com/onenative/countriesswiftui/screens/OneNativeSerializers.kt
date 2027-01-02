// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

/** A `URL` of a `Codable` model, read and written as its text (remaining-issues 26). */
object UriSerializer : kotlinx.serialization.KSerializer<android.net.Uri> {
    override val descriptor = kotlinx.serialization.descriptors.PrimitiveSerialDescriptor("android.net.Uri", kotlinx.serialization.descriptors.PrimitiveKind.STRING)
    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: android.net.Uri) = encoder.encodeString(value.toString())
    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): android.net.Uri = android.net.Uri.parse(decoder.decodeString())
}

/** A `UUID` of a `Codable` model, read and written as its text, upper case as Swift writes it (remaining-issues 113). */
object UuidSerializer : kotlinx.serialization.KSerializer<java.util.UUID> {
    override val descriptor = kotlinx.serialization.descriptors.PrimitiveSerialDescriptor("java.util.UUID", kotlinx.serialization.descriptors.PrimitiveKind.STRING)
    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: java.util.UUID) = encoder.encodeString(value.toString().uppercase())
    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): java.util.UUID = java.util.UUID.fromString(decoder.decodeString())
}

/**
 * A `Date` of a `Codable` model (remaining-issues 113): the seconds since 2001-01-01, as `JSONEncoder` and `JSONDecoder` write and read it by default.
 * Text is read as ISO 8601 (`dateDecodingStrategy = .iso8601`) too; the strategies of a `JSONDecoder` or `JSONEncoder` change the JSON before it is read and after it is written.
 */
object DateSerializer : kotlinx.serialization.KSerializer<java.util.Date> {
    private const val REFERENCE_SECONDS = 978307200.0
    override val descriptor = kotlinx.serialization.descriptors.PrimitiveSerialDescriptor("java.util.Date", kotlinx.serialization.descriptors.PrimitiveKind.DOUBLE)

    fun seconds(value: java.util.Date): Double = value.time / 1000.0 - REFERENCE_SECONDS

    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: java.util.Date) = encoder.encodeDouble(seconds(value))

    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): java.util.Date {
        val json = (decoder as? kotlinx.serialization.json.JsonDecoder)?.decodeJsonElement() as? kotlinx.serialization.json.JsonPrimitive
        if (json != null && json.isString) return iso8601(json.content)
        val seconds = if (json != null) json.content.toDoubleOrNull() ?: throw kotlinx.serialization.SerializationException("not a date: ${json.content}") else decoder.decodeDouble()
        return java.util.Date(Math.round((seconds + REFERENCE_SECONDS) * 1000))
    }

    private fun iso8601(text: String): java.util.Date = try {
        java.text.SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssX", java.util.Locale.US).parse(text.replace(Regex("\\.\\d+"), ""))!!
    } catch (e: java.text.ParseException) {
        throw kotlinx.serialization.SerializationException("not an ISO 8601 date: $text")
    }
}

/** A `Decimal` of a `Codable` model (remaining-issues 230): a JSON number with all its digits, as `JSONEncoder` writes it. */
object DecimalSerializer : kotlinx.serialization.KSerializer<java.math.BigDecimal> {
    override val descriptor = kotlinx.serialization.descriptors.PrimitiveSerialDescriptor("java.math.BigDecimal", kotlinx.serialization.descriptors.PrimitiveKind.DOUBLE)

    @OptIn(kotlinx.serialization.ExperimentalSerializationApi::class)
    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: java.math.BigDecimal) =
        (encoder as? kotlinx.serialization.json.JsonEncoder)?.encodeJsonElement(kotlinx.serialization.json.JsonUnquotedLiteral(value.toPlainString())) ?: encoder.encodeDouble(value.toDouble())

    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): java.math.BigDecimal {
        val json = (decoder as? kotlinx.serialization.json.JsonDecoder)?.decodeJsonElement() ?: return java.math.BigDecimal(decoder.decodeDouble().toString())
        val number = (json as? kotlinx.serialization.json.JsonPrimitive)?.takeIf { !it.isString }?.content?.toBigDecimalOrNull() ?: throw kotlinx.serialization.SerializationException("not a number: $json")
        return number.stripTrailingZeros().let { if (it.scale() < 0) it.setScale(0) else it }
    }
}
