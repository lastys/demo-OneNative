// onenative:generated-runtime
package com.onenative.ri242

/** Swift's `JSONDecoder`: kotlinx.serialization, ignoring keys the model does not name, as Swift's decoder does (remaining-issues 26). */
val SwiftJson = kotlinx.serialization.json.Json { ignoreUnknownKeys = true }

/** `JSONDecoder().decode(T.self, from: data)`: a number and a `Bool` are read as Swift reads them ([swiftValues]). */
inline fun <reified T> swiftDecode(data: ByteArray): T = swiftDecode(data.decodeToString())
inline fun <reified T> swiftDecode(data: String): T = swiftDecode(kotlinx.serialization.serializer<T>(), data)
fun <T> swiftDecode(model: kotlinx.serialization.KSerializer<T>, data: String): T = SwiftJson.decodeFromJsonElement(model, swiftValues(SwiftJson.parseToJsonElement(data), model.descriptor))

/**
 * Swift's `JSONDecoder` as a value (remaining-issues 128), with the strategies it can be given (remaining-issues 218). They change the JSON on its way to the model: `convertFromSnakeCase` names the keys of
 * every model as Swift does (`created_at` is `createdAt`; a dictionary keeps its own keys), and a date in seconds or milliseconds becomes the number `DateSerializer` reads.
 */
class JSONDecoder {
    enum class KeyDecodingStrategy { useDefaultKeys, convertFromSnakeCase }

    object DateDecodingStrategy {
        val deferredToDate = SwiftDateForm.deferredToDate
        val secondsSince1970 = SwiftDateForm.secondsSince1970
        val millisecondsSince1970 = SwiftDateForm.millisecondsSince1970
        val iso8601 = SwiftDateForm.iso8601
        fun formatted(dateFormat: String, timeZone: String = "") = SwiftDateForm.formatted(dateFormat, timeZone)
        inline fun <reified V> custom(crossinline date: (V) -> java.util.Date) = SwiftDateForm.custom(date)
    }

    var keyDecodingStrategy = KeyDecodingStrategy.useDefaultKeys
    var dateDecodingStrategy = DateDecodingStrategy.deferredToDate

    inline fun <reified T> decode(data: ByteArray): T = decode<T>(data.decodeToString())
    inline fun <reified T> decode(data: String): T = decode(kotlinx.serialization.serializer<T>(), data)

    fun <T> decode(model: kotlinx.serialization.KSerializer<T>, data: String): T {
        if (keyDecodingStrategy == KeyDecodingStrategy.useDefaultKeys && dateDecodingStrategy == DateDecodingStrategy.deferredToDate) return swiftDecode(model, data)
        val json = kotlinx.serialization.json.Json(SwiftJson) { serializersModule = kotlinx.serialization.modules.SerializersModule { contextual(JSONDecoder::class, Reading(this@JSONDecoder)) } }
        return json.decodeFromJsonElement(model, swiftValues(adapted(json.parseToJsonElement(data), model.descriptor), model.descriptor))
    }

    /** Tells a type that reads itself (`OneNativeCoding.kt`, remaining-issues 229) which decoder reads it. */
    class Reading(val decoder: JSONDecoder) : kotlinx.serialization.KSerializer<JSONDecoder> {
        override val descriptor = kotlinx.serialization.descriptors.PrimitiveSerialDescriptor("JSONDecoder", kotlinx.serialization.descriptors.PrimitiveKind.STRING)
        override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): JSONDecoder = this.decoder
        override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: JSONDecoder) = encoder.encodeString("JSONDecoder")
    }

    /** The name a key of the JSON has in the model. */
    fun name(key: String): String = if (keyDecodingStrategy == KeyDecodingStrategy.convertFromSnakeCase) SwiftKeyForm.camelCase(key) else key

    fun adapted(element: kotlinx.serialization.json.JsonElement, model: kotlinx.serialization.descriptors.SerialDescriptor): kotlinx.serialization.json.JsonElement =
        swiftShaped(element, model, true, ::name) { if (dateDecodingStrategy == DateDecodingStrategy.deferredToDate) it else swiftDateRead(it, dateDecodingStrategy) }
}
/** How a date is written in JSON: [read] gives its milliseconds since 1970 of a text or a number (a `Double`), or null for a value of another form; [write] gives the value of milliseconds since 1970. */
class SwiftDateForm private constructor(val read: (Any) -> Double?, val write: (Double) -> Any) {
    companion object {
        private const val REFERENCE_SECONDS = 978307200.0

        /** Swift's default: the seconds since 2001-01-01. */
        val deferredToDate = SwiftDateForm({ value -> (value as? Double)?.let { (it + REFERENCE_SECONDS) * 1000 } }, { it / 1000 - REFERENCE_SECONDS })
        val secondsSince1970 = SwiftDateForm({ value -> (value as? Double)?.let { it * 1000 } }, { it / 1000 })
        val millisecondsSince1970 = SwiftDateForm({ value -> value as? Double }, { it })

        /** Swift's `.iso8601` takes no fraction of a second, and writes none. */
        val iso8601 = SwiftDateForm({ value -> (value as? String)?.takeIf { iso.matches(it) }?.let { date(it, "yyyy-MM-dd'T'HH:mm:ssX", "UTC") } }, { text(it, "yyyy-MM-dd'T'HH:mm:ssXXX", "UTC") })

        /** `.formatted(formatter)`: the formatter's `dateFormat` and time zone ("" is the device's). */
        fun formatted(dateFormat: String, timeZone: String = "") = SwiftDateForm({ value -> (value as? String)?.let { date(it, dateFormat, timeZone) } }, { text(it, dateFormat, timeZone) })

        /** `.custom { decoder in … }` of a closure that makes a date of one text or number (remaining-issues 239); it reads only. */
        inline fun <reified V> custom(crossinline date: (V) -> java.util.Date): SwiftDateForm = reading { value ->
            val given: Any? = when (V::class) {
                Int::class -> (value as? Double)?.takeIf { it == Math.rint(it) }?.toInt()
                else -> value
            }
            (given as? V)?.let { date(it).time.toDouble() }
        }

        @PublishedApi internal fun reading(read: (Any) -> Double?) = SwiftDateForm(read) { throw IllegalArgumentException("this form reads dates only") }

        private val iso = Regex("\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}(?:Z|[+-]\\d{2}:?\\d{2})")

        private fun formatter(pattern: String, zone: String) = java.text.SimpleDateFormat(pattern, java.util.Locale.US).also {
            it.isLenient = false
            if (zone.isNotEmpty()) it.timeZone = java.util.TimeZone.getTimeZone(zone)
        }

        /** `ZZZZZ` is `XXX` here; Foundation leaves out what is less than a unit of the pattern, as this does. */
        private fun text(milliseconds: Double, pattern: String, zone: String): String = formatter(pattern.replace("ZZZZZ", "XXX"), zone).format(java.util.Date(Math.floor(milliseconds + 0.0005).toLong()))

        private fun date(text: String, pattern: String, zone: String): Double? {
            // every form of a zone in a pattern (`Z`, `ZZZZZ`, `XXX`) reads both `Z` and `+01:00` here, as Foundation's does
            val format = formatter(pattern.replace(Regex("Z+|X+|x+"), "X"), zone)
            val at = java.text.ParsePosition(0)
            val hours = text.replace(Regex("(?<=:\\d{2}(?:\\.\\d{1,9})?[+-]\\d{2}):?00$"), "").replace(Regex("(?<=:\\d{2}(?:\\.\\d{1,9})?[+-]\\d{2}):(?=\\d{2}$)"), "")
            val whole = if (Regex("[+-]\\d{4}$").containsMatchIn(hours) && 'X' in format.toPattern()) hours.also { format.applyPattern(format.toPattern().replace("X", "XX")) } else hours
            val parsed = format.parse(whole, at) ?: return null
            return if (at.index == whole.length) parsed.time.toDouble() else null
        }
    }
}

/** The names of the keys, as Swift's `convertFromSnakeCase` and `convertToSnakeCase` change them. */
object SwiftKeyForm {
    /** `_user_id` is `_userId`: the underscores at both ends stay, and a key without one between its letters is left as it is. */
    fun camelCase(key: String): String {
        val words = key.split('_').filter { it.isNotEmpty() }
        if (words.size < 2) return key
        val name = words[0].lowercase() + words.drop(1).joinToString("") { word -> word.lowercase().replaceFirstChar { it.uppercase() } }
        return key.takeWhile { it == '_' } + name + key.takeLastWhile { it == '_' }
    }

    /** `userID` is `user_id`, `myURLProperty` is `my_url_property`: a word starts at a capital, and at the last capital of a row that small letters follow. */
    fun snakeCase(key: String): String {
        if (key.isEmpty()) return key
        val words = mutableListOf<String>()
        var start = 0
        var from = 1
        while (true) {
            val capital = (from until key.length).firstOrNull { key[it].isUpperCase() } ?: break
            words += key.substring(start, capital)
            start = capital
            val small = (capital until key.length).firstOrNull { key[it].isLowerCase() } ?: break
            if (small > capital + 1) {
                words += key.substring(capital, small - 1)
                start = small - 1
            }
            from = small + 1
        }
        words += key.substring(start)
        return words.joinToString("_") { it.lowercase() }
    }
}

/** The JSON of [model] with each key named by [name] and each date changed by [date]; a dictionary keeps its own keys. [reading]: the keys of the model are the new ones, not the old. */
@OptIn(kotlinx.serialization.ExperimentalSerializationApi::class)
internal fun swiftShaped(element: kotlinx.serialization.json.JsonElement, model: kotlinx.serialization.descriptors.SerialDescriptor, reading: Boolean, name: (String) -> String,
                         date: (kotlinx.serialization.json.JsonElement) -> kotlinx.serialization.json.JsonElement): kotlinx.serialization.json.JsonElement = when {
    element is kotlinx.serialization.json.JsonNull -> element
    model.serialName.removeSuffix("?") == "java.util.Date" -> date(element)
    element is kotlinx.serialization.json.JsonArray && model.kind == kotlinx.serialization.descriptors.StructureKind.LIST ->
        kotlinx.serialization.json.JsonArray(element.map { swiftShaped(it, model.getElementDescriptor(0), reading, name, date) })
    element is kotlinx.serialization.json.JsonObject && model.kind == kotlinx.serialization.descriptors.StructureKind.MAP ->
        kotlinx.serialization.json.JsonObject(element.mapValues { swiftShaped(it.value, model.getElementDescriptor(1), reading, name, date) })
    element is kotlinx.serialization.json.JsonArray && model.serialName.removeSuffix("?") == "SwiftPairs" ->
        kotlinx.serialization.json.JsonArray(element.mapIndexed { index, item -> swiftShaped(item, model.getElementDescriptor(index % 2), reading, name, date) })
    model.elementsCount == 0 -> element   // a value, or a type that reads and writes itself
    element is kotlinx.serialization.json.JsonObject && model.kind == kotlinx.serialization.descriptors.StructureKind.CLASS ->
        kotlinx.serialization.json.JsonObject(element.entries.associate { (key, value) ->
            val index = model.getElementIndex(if (reading) name(key) else key)
            name(key) to if (index >= 0) swiftShaped(value, model.getElementDescriptor(index), reading, name, date) else value
        })
    else -> element
}

internal fun swiftDateRead(element: kotlinx.serialization.json.JsonElement, form: SwiftDateForm): kotlinx.serialization.json.JsonElement {
    val value = (element as? kotlinx.serialization.json.JsonPrimitive)?.let { if (it.isString) it.content else it.content.toDoubleOrNull() }
    val milliseconds = value?.let(form.read) ?: throw kotlinx.serialization.SerializationException("not a date of the decoder's form: $element")
    return kotlinx.serialization.json.JsonPrimitive(SwiftDateForm.deferredToDate.write(milliseconds) as Double)
}

internal fun swiftDateWritten(element: kotlinx.serialization.json.JsonElement, form: SwiftDateForm): kotlinx.serialization.json.JsonElement {
    val milliseconds = (element as? kotlinx.serialization.json.JsonPrimitive)?.content?.toDoubleOrNull()?.let(SwiftDateForm.deferredToDate.read) ?: return element
    val value = form.write(milliseconds)
    return if (value is Number) kotlinx.serialization.json.JsonPrimitive(value) else kotlinx.serialization.json.JsonPrimitive(value.toString())
}

/** Swift reads `"5"` as a String only, and `5.0` as an Int too; kotlinx.serialization does neither. A plain type's members are read the same way (remaining-issues 242). */
@OptIn(kotlinx.serialization.ExperimentalSerializationApi::class)
fun swiftValues(element: kotlinx.serialization.json.JsonElement, model: kotlinx.serialization.descriptors.SerialDescriptor): kotlinx.serialization.json.JsonElement = when {
    element is kotlinx.serialization.json.JsonNull || model.serialName.removeSuffix("?") == "java.util.Date" -> element
    element is kotlinx.serialization.json.JsonArray && model.kind == kotlinx.serialization.descriptors.StructureKind.LIST -> kotlinx.serialization.json.JsonArray(element.map { swiftValues(it, model.getElementDescriptor(0)) })
    element is kotlinx.serialization.json.JsonArray && model.serialName.removeSuffix("?") == "SwiftPairs" -> kotlinx.serialization.json.JsonArray(element.mapIndexed { index, item -> swiftValues(item, model.getElementDescriptor(index % 2)) })
    element is kotlinx.serialization.json.JsonObject && model.kind == kotlinx.serialization.descriptors.StructureKind.MAP -> kotlinx.serialization.json.JsonObject(element.mapValues { swiftValues(it.value, model.getElementDescriptor(1)) })
    element is kotlinx.serialization.json.JsonObject && model.kind == kotlinx.serialization.descriptors.StructureKind.CLASS && model.elementsCount > 0 ->
        kotlinx.serialization.json.JsonObject(element.mapValues { (key, value) -> model.getElementIndex(key).let { index -> if (index >= 0) swiftValues(value, model.getElementDescriptor(index)) else value } })
    element !is kotlinx.serialization.json.JsonPrimitive || model.kind !is kotlinx.serialization.descriptors.PrimitiveKind || model.kind == kotlinx.serialization.descriptors.PrimitiveKind.STRING -> element
    element.isString -> throw kotlinx.serialization.SerializationException("text instead of a ${model.serialName}: $element")
    model.kind == kotlinx.serialization.descriptors.PrimitiveKind.INT || model.kind == kotlinx.serialization.descriptors.PrimitiveKind.LONG ->
        if (element.content.any { it in ".eE" }) element.content.toBigDecimalOrNull()?.toBigIntegerExactOrNull()?.let { kotlinx.serialization.json.JsonPrimitive(it) } ?: element else element
    else -> element
}

private fun java.math.BigDecimal.toBigIntegerExactOrNull(): java.math.BigInteger? = try { toBigIntegerExact() } catch (e: ArithmeticException) { null }

/** Swift's `JSONEncoder` writes every property, and leaves out an optional one that is nil (remaining-issues 140). */
val SwiftJsonOutput = kotlinx.serialization.json.Json { encodeDefaults = true; explicitNulls = false }

/** `JSONEncoder().encode(value)`. */
inline fun <reified T> swiftEncode(value: T): ByteArray = SwiftJsonOutput.encodeToString(kotlinx.serialization.serializer<T>(), value).encodeToByteArray()

/** Swift's `JSONEncoder` as a value, with the strategies it can be given (remaining-issues 242): the counterpart of [JSONDecoder]. */
class JSONEncoder {
    enum class KeyEncodingStrategy { useDefaultKeys, convertToSnakeCase }

    object DateEncodingStrategy {
        val deferredToDate = SwiftDateForm.deferredToDate
        val secondsSince1970 = SwiftDateForm.secondsSince1970
        val millisecondsSince1970 = SwiftDateForm.millisecondsSince1970
        val iso8601 = SwiftDateForm.iso8601
        fun formatted(dateFormat: String, timeZone: String = "") = SwiftDateForm.formatted(dateFormat, timeZone)
    }

    var keyEncodingStrategy = KeyEncodingStrategy.useDefaultKeys
    var dateEncodingStrategy = DateEncodingStrategy.deferredToDate

    inline fun <reified T> encode(value: T): ByteArray = encode(kotlinx.serialization.serializer<T>(), value)

    fun <T> encode(model: kotlinx.serialization.KSerializer<T>, value: T): ByteArray {
        if (keyEncodingStrategy == KeyEncodingStrategy.useDefaultKeys && dateEncodingStrategy == DateEncodingStrategy.deferredToDate) return SwiftJsonOutput.encodeToString(model, value).encodeToByteArray()
        val json = kotlinx.serialization.json.Json(SwiftJsonOutput) { serializersModule = kotlinx.serialization.modules.SerializersModule { contextual(JSONEncoder::class, Writing(this@JSONEncoder)) } }
        return adapted(json.encodeToJsonElement(model, value), model.descriptor).toString().encodeToByteArray()
    }

    /** Tells a type that writes itself (`OneNativeCoding.kt`) which encoder writes it. */
    class Writing(val encoder: JSONEncoder) : kotlinx.serialization.KSerializer<JSONEncoder> {
        override val descriptor = kotlinx.serialization.descriptors.PrimitiveSerialDescriptor("JSONEncoder", kotlinx.serialization.descriptors.PrimitiveKind.STRING)
        override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): JSONEncoder = encoder
        override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: JSONEncoder) = encoder.encodeString("JSONEncoder")
    }

    /** The name a key of the model has in the JSON. */
    fun name(key: String): String = if (keyEncodingStrategy == KeyEncodingStrategy.convertToSnakeCase) SwiftKeyForm.snakeCase(key) else key

    fun adapted(element: kotlinx.serialization.json.JsonElement, model: kotlinx.serialization.descriptors.SerialDescriptor): kotlinx.serialization.json.JsonElement =
        swiftShaped(element, model, false, ::name) { swiftDateWritten(it, dateEncodingStrategy) }
}
