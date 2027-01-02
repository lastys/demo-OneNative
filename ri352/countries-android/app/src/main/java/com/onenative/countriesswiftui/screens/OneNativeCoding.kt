// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

import kotlinx.serialization.serializer
import kotlinx.serialization.serializerOrNull

/** The JSON of a type that codes itself (its own `init(from:)` and `encode(to:)`, remaining-issues 229): unknown keys are ignored, and a `Date`, a `UUID` and a `URL` have a form, as in Swift. */
val SwiftCodingJson = kotlinx.serialization.json.Json {
    ignoreUnknownKeys = true
    encodeDefaults = true
    explicitNulls = false
    serializersModule = kotlinx.serialization.modules.SerializersModule {
        contextual(java.util.Date::class, DateSerializer)
        contextual(java.util.UUID::class, UuidSerializer)
        contextual(android.net.Uri::class, UriSerializer)
        contextual(java.math.BigDecimal::class, DecimalSerializer)
    }
}

inline fun <reified T> swiftSerializer(): kotlinx.serialization.KSerializer<T> {
    val serializer = SwiftCodingJson.serializersModule.serializer(kotlin.reflect.typeOf<T>())
    @Suppress("UNCHECKED_CAST")
    return serializer as kotlinx.serialization.KSerializer<T>
}

/** Swift's `dictionary[key] = value`, which takes the key out for nil. */
fun <K, V : Any> Map<K, V>.swiftSetting(key: K, value: V?): Map<K, V> = if (value == null) this - key else this + (key to value)

/** Swift's `array.append(value)`. */
fun <T> List<T>.swiftAppending(value: T): List<T> = this + listOf(value)

/** Swift's `Dictionary(pairs, uniquingKeysWith:)`; without [combine] a key that comes twice stops the program, as in Swift. */
fun <K, V> Iterable<Pair<K, V>>.swiftDictionary(combine: ((V, V) -> V)? = null): Map<K, V> {
    val made = LinkedHashMap<K, V>()
    for ((key, value) in this) made[key] = if (key !in made) value else @Suppress("UNCHECKED_CAST") (combine ?: throw IllegalStateException("a key comes twice: $key"))(made[key] as V, value)
    return made
}

/** remaining-issues 242: the JSON a coder of the app's own writes (OwnCoders). */
typealias SwiftJSONElement = kotlinx.serialization.json.JsonElement

/** A key of Swift's `codingPath`: a key's text, or the place of a value in an array (`Index 2`). */
class SwiftCodingKey(val stringValue: String, val intValue: Int? = null) {
    override fun toString() = stringValue
    override fun equals(other: Any?) = other is SwiftCodingKey && other.stringValue == stringValue && other.intValue == intValue
    override fun hashCode() = stringValue.hashCode()
}

/** Swift's `DecodingError`, with its cases (remaining-issues 242: `catch DecodingError.keyNotFound(let key, let context)`); a body's own `throw` keeps the text of its `debugDescription`. */
open class DecodingError(message: String, val context: Context = Context(emptyList(), message)) : kotlinx.serialization.SerializationException(message) {
    class Context(val codingPath: List<SwiftCodingKey>, val debugDescription: String)

    /** [type] is the name of the type that was expected. */
    class typeMismatch(val type: Any, context: Context) : DecodingError(context.debugDescription, context) { constructor(message: String) : this("", Context(emptyList(), message)) }
    class valueNotFound(val type: Any, context: Context) : DecodingError(context.debugDescription, context) { constructor(message: String) : this("", Context(emptyList(), message)) }
    class keyNotFound(val key: SwiftCodingKey, context: Context) : DecodingError(context.debugDescription, context) { constructor(message: String) : this(SwiftCodingKey(""), Context(emptyList(), message)) }
    class dataCorrupted(context: Context) : DecodingError(context.debugDescription, context) { constructor(message: String) : this(Context(emptyList(), message)) }
}

/** Swift's `EncodingError`. */
open class EncodingError(message: String) : kotlinx.serialization.SerializationException(message) {
    class Context(val codingPath: List<SwiftCodingKey>, val debugDescription: String)
    class invalidValue(val value: Any?, val context: Context) : EncodingError(context.debugDescription) { constructor(message: String) : this(null, Context(emptyList(), message)) }
}

/** Swift's `Decoder`: one JSON value, where it is ([codingPath]), and the containers it is read through. */
class SwiftDecoder(val element: kotlinx.serialization.json.JsonElement, private val json: kotlinx.serialization.json.Json, val codingPath: List<SwiftCodingKey> = emptyList()) {
    constructor(decoder: kotlinx.serialization.encoding.Decoder) : this(
        (decoder as? kotlinx.serialization.json.JsonDecoder ?: throw DecodingError.dataCorrupted("only JSON is read")).decodeJsonElement(), decoder.json)

    fun container(): SwiftKeyedDecodingContainer = SwiftKeyedDecodingContainer(element as? kotlinx.serialization.json.JsonObject
        ?: throw DecodingError.typeMismatch("Dictionary", DecodingError.Context(codingPath, "Expected to decode Dictionary but found $element instead.")), json, codingPath)
    fun unkeyedContainer(): SwiftUnkeyedDecodingContainer = SwiftUnkeyedDecodingContainer(element as? kotlinx.serialization.json.JsonArray
        ?: throw DecodingError.typeMismatch("Array", DecodingError.Context(codingPath, "Expected to decode Array but found $element instead.")), json, codingPath)
    fun singleValueContainer(): SwiftDecoder = this

    inline fun <reified T> decode(): T = decode(swiftSerializer<T>())
    fun <T> decode(serializer: kotlinx.serialization.KSerializer<T>): T = swiftDecode(serializer, element, json, codingPath)
    fun decodeNil(): Boolean = element is kotlinx.serialization.json.JsonNull

    companion object {
        /** remaining-issues 242: what a decoder of the app's own (`QueryItemsDecoder`) reads: each key its container names, with the text it reads for it. */
        fun flatObject(keys: List<SwiftCodingKey>, read: (SwiftCodingKey) -> String): kotlinx.serialization.json.JsonElement =
            kotlinx.serialization.json.JsonObject(keys.associate { it.stringValue to kotlinx.serialization.json.JsonPrimitive(read(it)) })

        /** remaining-issues 242: `T(from: decoder)` of such a decoder: the value of what it read. */
        inline fun <reified T> decode(from: kotlinx.serialization.json.JsonElement): T = SwiftDecoder(from, SwiftCodingJson).decode()
    }
}

/** Swift's `KeyedDecodingContainer`: a key is its text. */
class SwiftKeyedDecodingContainer(members: kotlinx.serialization.json.JsonObject, private val json: kotlinx.serialization.json.Json, val codingPath: List<SwiftCodingKey> = emptyList()) {
    private val members: Map<String, kotlinx.serialization.json.JsonElement> = swiftKeys(members, json)

    val allKeys: List<String> get() = members.keys.toList()
    fun contains(key: String): Boolean = key in members
    fun element(key: String): kotlinx.serialization.json.JsonElement = members[key]
        ?: throw DecodingError.keyNotFound(SwiftCodingKey(key), DecodingError.Context(codingPath, "No value associated with key $key."))

    inline fun <reified T> decode(key: String): T = decode(swiftSerializer<T>(), key)
    fun <T> decode(serializer: kotlinx.serialization.KSerializer<T>, key: String): T = superDecoder(key).decode(serializer)

    /** Null for a missing key and for `null`. */
    inline fun <reified T> decodeIfPresent(key: String): T? = decodeIfPresent(swiftSerializer<T>(), key)
    fun <T> decodeIfPresent(serializer: kotlinx.serialization.KSerializer<T>, key: String): T? = if (!contains(key) || decodeNil(key)) null else decode(serializer, key)

    fun decodeNil(key: String): Boolean = element(key) is kotlinx.serialization.json.JsonNull
    fun nestedContainer(key: String): SwiftKeyedDecodingContainer = superDecoder(key).container()
    fun nestedUnkeyedContainer(key: String): SwiftUnkeyedDecodingContainer = superDecoder(key).unkeyedContainer()
    fun superDecoder(key: String = "super"): SwiftDecoder = SwiftDecoder(element(key), json, codingPath + SwiftCodingKey(key))
}

/** Swift's `UnkeyedDecodingContainer`: a value that is not read stays the next one. */
class SwiftUnkeyedDecodingContainer(private val items: List<kotlinx.serialization.json.JsonElement>, private val json: kotlinx.serialization.json.Json, val codingPath: List<SwiftCodingKey> = emptyList()) {
    var currentIndex = 0
        private set
    val count: Int get() = items.size
    val isAtEnd: Boolean get() = currentIndex >= items.size

    private fun <T> next(read: (SwiftDecoder) -> T): T {
        if (isAtEnd) throw DecodingError.valueNotFound("", DecodingError.Context(codingPath + SwiftCodingKey("Index $currentIndex", currentIndex), "Unkeyed container is at end."))
        return read(SwiftDecoder(items[currentIndex], json, codingPath + SwiftCodingKey("Index $currentIndex", currentIndex))).also { currentIndex += 1 }
    }

    inline fun <reified T> decode(): T = decode(swiftSerializer<T>())
    fun <T> decode(serializer: kotlinx.serialization.KSerializer<T>): T = next { it.decode(serializer) }
    inline fun <reified T> decodeIfPresent(): T? = decodeIfPresent(swiftSerializer<T>())
    fun <T> decodeIfPresent(serializer: kotlinx.serialization.KSerializer<T>): T? = if (isAtEnd || decodeNil()) null else decode(serializer)
    fun decodeNil(): Boolean = (next { it } .element is kotlinx.serialization.json.JsonNull).also { if (!it) currentIndex -= 1 }
    fun nestedContainer(): SwiftKeyedDecodingContainer = next { it.container() }
    fun nestedUnkeyedContainer(): SwiftUnkeyedDecodingContainer = next { it.unkeyedContainer() }
    fun superDecoder(): SwiftDecoder = next { it }
}

/** Swift's `Encoder`: the containers a value is written through, where it is ([codingPath]), and the JSON they make. */
class SwiftEncoder(private val json: kotlinx.serialization.json.Json, val codingPath: List<SwiftCodingKey> = emptyList()) {
    private var written: Any? = null
    val element: kotlinx.serialization.json.JsonElement get() = swiftElement(written)

    fun container(): SwiftKeyedEncodingContainer = written as? SwiftKeyedEncodingContainer ?: SwiftKeyedEncodingContainer(json, codingPath).also { written = it }
    fun unkeyedContainer(): SwiftUnkeyedEncodingContainer = written as? SwiftUnkeyedEncodingContainer ?: SwiftUnkeyedEncodingContainer(json, codingPath).also { written = it }
    fun singleValueContainer(): SwiftEncoder = this

    inline fun <reified T> encode(value: T) = encode(swiftSerializer<T>(), value)
    fun <T> encode(serializer: kotlinx.serialization.KSerializer<T>, value: T) { written = swiftEncoded(serializer, value, json) }
    fun encodeNil() { written = kotlinx.serialization.json.JsonNull }

    companion object {
        /** What the serializer of a type does with its `encode(to:)`. */
        fun write(encoder: kotlinx.serialization.encoding.Encoder, encode: (SwiftEncoder) -> Unit) =
            (encoder as? kotlinx.serialization.json.JsonEncoder ?: throw EncodingError("only JSON is written")).encodeJsonElement(SwiftEncoder(encoder.json).also(encode).element)

        /** remaining-issues 242: the JSON of any value a coder of the app's own writes (`QueryItemsEncoder`), by the serializer of its class. */
        @OptIn(kotlinx.serialization.ExperimentalSerializationApi::class)
        fun json(of: Any?): kotlinx.serialization.json.JsonElement {
            if (of == null) return kotlinx.serialization.json.JsonNull
            @Suppress("UNCHECKED_CAST")
            val serializer = (SwiftCodingJson.serializersModule.serializerOrNull(of.javaClass as java.lang.reflect.Type) ?: throw EncodingError("${of.javaClass.simpleName} has no serializer")) as kotlinx.serialization.KSerializer<Any>
            return SwiftCodingJson.encodeToJsonElement(serializer, of)
        }

        /** remaining-issues 242: what an app's own `Encoder` with a flat keyed container does: [write] gets each member's key and its text. A nil is left out, as Swift's `encodeIfPresent` leaves it; a value of another form fails with what the app's container failed with. */
        fun eachFlatValue(element: kotlinx.serialization.json.JsonElement, nested: String, write: (SwiftCodingKey, String) -> Unit) {
            val members = element as? kotlinx.serialization.json.JsonObject ?: throw EncodingError(nested)
            for ((key, value) in members) {
                if (value is kotlinx.serialization.json.JsonNull) continue
                val text = (value as? kotlinx.serialization.json.JsonPrimitive)?.content ?: throw EncodingError(nested)
                write(SwiftCodingKey(key), text)
            }
        }

        /** Swift's `convertToSnakeCase`: `userID` is `user_id`, `myURLProperty` is `my_url_property`. */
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
}

/** Swift's `KeyedEncodingContainer`. */
class SwiftKeyedEncodingContainer(private val json: kotlinx.serialization.json.Json, val codingPath: List<SwiftCodingKey> = emptyList()) {
    internal val members = LinkedHashMap<String, Any?>()

    /** Writes `null` for nil, which `encodeIfPresent` leaves out. */
    inline fun <reified T> encode(value: T, key: String) = encode(swiftSerializer<T>(), value, key)
    fun <T> encode(serializer: kotlinx.serialization.KSerializer<T>, value: T, key: String) { members[swiftWrittenKey(key, json)] = swiftEncoded(serializer, value, json) }
    inline fun <reified T : Any> encodeIfPresent(value: T?, key: String) = encodeIfPresent(swiftSerializer<T>(), value, key)
    fun <T : Any> encodeIfPresent(serializer: kotlinx.serialization.KSerializer<T>, value: T?, key: String) { if (value != null) encode(serializer, value, key) }
    fun encodeNil(key: String) { members[swiftWrittenKey(key, json)] = kotlinx.serialization.json.JsonNull }
    fun nestedContainer(key: String): SwiftKeyedEncodingContainer = members[swiftWrittenKey(key, json)] as? SwiftKeyedEncodingContainer ?: SwiftKeyedEncodingContainer(json, codingPath + SwiftCodingKey(key)).also { members[swiftWrittenKey(key, json)] = it }
    fun nestedUnkeyedContainer(key: String): SwiftUnkeyedEncodingContainer = members[swiftWrittenKey(key, json)] as? SwiftUnkeyedEncodingContainer ?: SwiftUnkeyedEncodingContainer(json, codingPath + SwiftCodingKey(key)).also { members[swiftWrittenKey(key, json)] = it }
    fun superEncoder(key: String = "super"): SwiftEncoder = SwiftEncoder(json, codingPath + SwiftCodingKey(key)).also { members[swiftWrittenKey(key, json)] = it }
}

/** Swift's `UnkeyedEncodingContainer`. */
class SwiftUnkeyedEncodingContainer(private val json: kotlinx.serialization.json.Json, val codingPath: List<SwiftCodingKey> = emptyList()) {
    internal val items = mutableListOf<Any?>()
    val count: Int get() = items.size

    inline fun <reified T> encode(value: T) = encode(swiftSerializer<T>(), value)
    fun <T> encode(serializer: kotlinx.serialization.KSerializer<T>, value: T) { items += swiftEncoded(serializer, value, json) }
    inline fun <reified T> encodeAll(values: Iterable<T>) = values.forEach { encode(it) }
    fun encodeNil() { items += kotlinx.serialization.json.JsonNull }
    private fun next() = codingPath + SwiftCodingKey("Index ${items.size}", items.size)
    fun nestedContainer(): SwiftKeyedEncodingContainer = SwiftKeyedEncodingContainer(json, next()).also { items += it }
    fun nestedUnkeyedContainer(): SwiftUnkeyedEncodingContainer = SwiftUnkeyedEncodingContainer(json, next()).also { items += it }
    fun superEncoder(): SwiftEncoder = SwiftEncoder(json, next()).also { items += it }
}

private fun swiftElement(written: Any?): kotlinx.serialization.json.JsonElement = when (written) {
    is kotlinx.serialization.json.JsonElement -> written
    is SwiftKeyedEncodingContainer -> kotlinx.serialization.json.JsonObject(written.members.mapValues { swiftElement(it.value) })
    is SwiftUnkeyedEncodingContainer -> kotlinx.serialization.json.JsonArray(written.items.map { swiftElement(it) })
    is SwiftEncoder -> written.element
    else -> kotlinx.serialization.json.JsonObject(emptyMap())   // nothing was written
}

private fun <T> swiftEncoded(serializer: kotlinx.serialization.KSerializer<T>, value: T, json: kotlinx.serialization.json.Json): kotlinx.serialization.json.JsonElement =
    swiftWritten(SwiftCodingJson.encodeToJsonElement(serializer, value), serializer.descriptor, json)

/** A failure of kotlinx.serialization is a case of Swift's `DecodingError`: a missing key is `keyNotFound`, anything else `dataCorrupted`. */
@OptIn(kotlinx.serialization.ExperimentalSerializationApi::class)
private fun <T> swiftDecode(serializer: kotlinx.serialization.KSerializer<T>, element: kotlinx.serialization.json.JsonElement, json: kotlinx.serialization.json.Json, codingPath: List<SwiftCodingKey> = emptyList()): T {
    if (element is kotlinx.serialization.json.JsonNull && !serializer.descriptor.isNullable)
        throw DecodingError.valueNotFound(serializer.descriptor.serialName, DecodingError.Context(codingPath, "Expected ${serializer.descriptor.serialName} value but found null instead."))
    return try {
        (if (reading(json) != null) json else SwiftCodingJson).decodeFromJsonElement(serializer, swiftNumbers(swiftRead(element, serializer.descriptor, json), serializer.descriptor))
    } catch (e: DecodingError) {
        throw e
    } catch (e: kotlinx.serialization.MissingFieldException) {
        throw DecodingError.keyNotFound(SwiftCodingKey(e.missingFields.firstOrNull() ?: ""), DecodingError.Context(codingPath, e.message ?: "a key is missing"))
    } catch (e: kotlinx.serialization.SerializationException) {
        throw DecodingError.dataCorrupted(DecodingError.Context(codingPath, e.message ?: "The given data was not valid JSON."))
    } catch (e: IllegalArgumentException) {
        throw DecodingError.dataCorrupted(DecodingError.Context(codingPath, e.message ?: "The given data was not valid JSON."))
    }
}

/** Swift reads `"5"` as a String only, and `5.0` as an Int too; kotlinx.serialization does neither. A plain type's members are read the same way (remaining-issues 242). */
@OptIn(kotlinx.serialization.ExperimentalSerializationApi::class)
private fun swiftNumbers(element: kotlinx.serialization.json.JsonElement, model: kotlinx.serialization.descriptors.SerialDescriptor): kotlinx.serialization.json.JsonElement = when {
    element is kotlinx.serialization.json.JsonNull || model.serialName.removeSuffix("?") == "java.util.Date" -> element
    element is kotlinx.serialization.json.JsonArray && model.kind == kotlinx.serialization.descriptors.StructureKind.LIST -> kotlinx.serialization.json.JsonArray(element.map { swiftNumbers(it, model.getElementDescriptor(0)) })
    element is kotlinx.serialization.json.JsonArray && model.serialName.removeSuffix("?") == "SwiftPairs" -> kotlinx.serialization.json.JsonArray(element.mapIndexed { index, item -> swiftNumbers(item, model.getElementDescriptor(index % 2)) })
    element is kotlinx.serialization.json.JsonObject && model.kind == kotlinx.serialization.descriptors.StructureKind.MAP -> kotlinx.serialization.json.JsonObject(element.mapValues { swiftNumbers(it.value, model.getElementDescriptor(1)) })
    element is kotlinx.serialization.json.JsonObject && model.kind == kotlinx.serialization.descriptors.StructureKind.CLASS && model.elementsCount > 0 ->
        kotlinx.serialization.json.JsonObject(element.mapValues { (key, value) -> model.getElementIndex(key).let { index -> if (index >= 0) swiftNumbers(value, model.getElementDescriptor(index)) else value } })
    element !is kotlinx.serialization.json.JsonPrimitive || model.kind !is kotlinx.serialization.descriptors.PrimitiveKind || model.kind == kotlinx.serialization.descriptors.PrimitiveKind.STRING -> element
    element.isString -> throw DecodingError.typeMismatch("text instead of a ${model.serialName}: $element")
    model.kind == kotlinx.serialization.descriptors.PrimitiveKind.INT || model.kind == kotlinx.serialization.descriptors.PrimitiveKind.LONG ->
        if (element.content.any { it in ".eE" }) element.content.toBigDecimalOrNull()?.toBigIntegerExactOrNull()?.let { kotlinx.serialization.json.JsonPrimitive(it) } ?: element else element
    else -> element
}

private fun java.math.BigDecimal.toBigIntegerExactOrNull(): java.math.BigInteger? = try { toBigIntegerExact() } catch (e: ArithmeticException) { null }
/** The strategies of the `JSONDecoder` that reads (OneNativeJson.kt) also act on what a type reads itself. */
@OptIn(kotlinx.serialization.ExperimentalSerializationApi::class)
private fun reading(json: kotlinx.serialization.json.Json): JSONDecoder? = (json.serializersModule.getContextual(JSONDecoder::class) as? JSONDecoder.Reading)?.decoder

private fun swiftKeys(members: kotlinx.serialization.json.JsonObject, json: kotlinx.serialization.json.Json): Map<String, kotlinx.serialization.json.JsonElement> =
    reading(json)?.let { decoder -> members.entries.associate { decoder.name(it.key) to it.value } } ?: members

private fun swiftRead(element: kotlinx.serialization.json.JsonElement, model: kotlinx.serialization.descriptors.SerialDescriptor, json: kotlinx.serialization.json.Json): kotlinx.serialization.json.JsonElement =
    reading(json)?.adapted(element, model) ?: element
private fun swiftWrittenKey(key: String, json: kotlinx.serialization.json.Json): String = key
private fun swiftWritten(element: kotlinx.serialization.json.JsonElement, model: kotlinx.serialization.descriptors.SerialDescriptor, json: kotlinx.serialization.json.Json): kotlinx.serialization.json.JsonElement = element


