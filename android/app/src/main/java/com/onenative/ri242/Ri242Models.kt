package com.onenative.ri242

@kotlinx.serialization.Serializable
data class Ri242Pet(val age: Int)

@kotlinx.serialization.Serializable
data class Ri242User(val userID: Int, val score: Double, val on: Boolean, val name: String, val tags: List<Int>, val byName: Map<String, Int>, val pet: Ri242Pet? = null)

@kotlinx.serialization.Serializable(with = Ri242BoxSerializer::class)
data class Ri242Box(val pet: Ri242Pet) {
    enum class CodingKeys(val rawValue: String) {
        pet("pet")
    }
    companion object {
        fun decode(from: SwiftDecoder): Ri242Box {
            val pet: Ri242Pet
            val c = from.container()
            pet = c.decode<Ri242Pet>("pet")
            return Ri242Box(pet = pet)
        }
    }
}

object Ri242BoxSerializer : kotlinx.serialization.KSerializer<Ri242Box> {
    override val descriptor: kotlinx.serialization.descriptors.SerialDescriptor = kotlinx.serialization.descriptors.buildClassSerialDescriptor("Ri242Box")
    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): Ri242Box =
        Ri242Box.decode(SwiftDecoder(decoder))
    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: Ri242Box) =
        throw kotlinx.serialization.SerializationException("Ri242Box is only Decodable")
}

@kotlinx.serialization.Serializable(with = Ri242CaughtSerializer::class)
data class Ri242Caught(val id: Int, val note: String) {
    enum class CodingKeys(val rawValue: String) {
        id("id")
    }
    companion object {
        fun decode(from: SwiftDecoder): Ri242Caught {
            var id: Int
            var note: String
            val c = from.container()
            try {
                id = c.decode<Int>("id")
                note = "read"
            } catch (error: DecodingError.keyNotFound) {
                val key = error.key
                id = -1
                note = "missing " + key.stringValue
            } catch (error: DecodingError.typeMismatch) {
                id = -2
                note = "mismatch"
            } catch (error: DecodingError.valueNotFound) {
                id = -3
                note = "null"
            }
            return Ri242Caught(id = id, note = note)
        }
    }
}

object Ri242CaughtSerializer : kotlinx.serialization.KSerializer<Ri242Caught> {
    override val descriptor: kotlinx.serialization.descriptors.SerialDescriptor = kotlinx.serialization.descriptors.buildClassSerialDescriptor("Ri242Caught")
    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): Ri242Caught =
        Ri242Caught.decode(SwiftDecoder(decoder))
    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: Ri242Caught) =
        throw kotlinx.serialization.SerializationException("Ri242Caught is only Decodable")
}

@kotlinx.serialization.Serializable(with = Ri242PathsSerializer::class)
data class Ri242Paths(val outer: String, val inner: String, val first: String, val second: String) {
    enum class CodingKeys(val rawValue: String) {
        box("box")
    }
    enum class BoxKeys(val rawValue: String) {
        list("list")
    }
    companion object {
        fun decode(from: SwiftDecoder): Ri242Paths {
            val outer: String
            val inner: String
            val first: String
            val second: String
            val c = from.container()
            val box = c.nestedContainer("box")
            var list = box.nestedUnkeyedContainer("list")
            outer = c.codingPath.map { it.stringValue }.joinToString("/")
            inner = box.codingPath.map { it.stringValue }.joinToString("/")
            first = list.superDecoder().codingPath.map { it.stringValue }.joinToString("/")
            second = list.superDecoder().codingPath.map { it.stringValue }.joinToString("/")
            return Ri242Paths(outer = outer, inner = inner, first = first, second = second)
        }
    }
}

object Ri242PathsSerializer : kotlinx.serialization.KSerializer<Ri242Paths> {
    override val descriptor: kotlinx.serialization.descriptors.SerialDescriptor = kotlinx.serialization.descriptors.buildClassSerialDescriptor("Ri242Paths")
    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): Ri242Paths =
        Ri242Paths.decode(SwiftDecoder(decoder))
    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: Ri242Paths) =
        throw kotlinx.serialization.SerializationException("Ri242Paths is only Decodable")
}

@kotlinx.serialization.Serializable(with = Ri242CheckedSerializer::class)
data class Ri242Checked(val id: Int) {
    enum class CodingKeys(val rawValue: String) {
        id("id")
    }
    companion object {
        fun decode(from: SwiftDecoder): Ri242Checked {
            val id: Int
            val c = from.container()
            id = c.decode<Int>("id")
            if (id < 0) { throw DecodingError.dataCorrupted("negative") }
            return Ri242Checked(id = id)
        }
    }
}

object Ri242CheckedSerializer : kotlinx.serialization.KSerializer<Ri242Checked> {
    override val descriptor: kotlinx.serialization.descriptors.SerialDescriptor = kotlinx.serialization.descriptors.buildClassSerialDescriptor("Ri242Checked")
    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): Ri242Checked =
        Ri242Checked.decode(SwiftDecoder(decoder))
    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: Ri242Checked) =
        throw kotlinx.serialization.SerializationException("Ri242Checked is only Decodable")
}

// ri-242 demo: the annotation OneNative writes here, @kotlinx.serialization.Serializable(with = Ri242SlotSerializer::class), is left out: kapt (ri-17) cannot write
// a Java stub of it for a generic serializer, and the build fails. The screen names the serializer instead (a finding for OneNative ticket 242).
sealed class Ri242Slot<out T> {
    data class one<T>(val value: T) : Ri242Slot<T>()
    object none : Ri242Slot<Nothing>()

    fun encode(to: SwiftEncoder, tSerializer: kotlinx.serialization.KSerializer<@UnsafeVariance T>) {
        var c = to.container()
        when {
            this is Ri242Slot.one -> {
                val v = (this as Ri242Slot.one).value
                c.encode(tSerializer, v, "value")
            }
            this == Ri242Slot.none -> {
            }
        }
    }
    enum class CodingKeys(val rawValue: String) {
        `value`("value")
    }
    companion object {
        fun <T> decode(from: SwiftDecoder, tSerializer: kotlinx.serialization.KSerializer<@UnsafeVariance T>): Ri242Slot<T> {
            val c = from.container()
            val vFound = c.decodeIfPresent(tSerializer, "value")
            if (vFound != null) {
                val v = vFound!!
                return Ri242Slot.one(v)
            } else {
            return Ri242Slot.none
            }
        }
    }
}

class Ri242SlotSerializer<T>(private val tSerializer: kotlinx.serialization.KSerializer<T>) : kotlinx.serialization.KSerializer<Ri242Slot<T>> {
    override val descriptor: kotlinx.serialization.descriptors.SerialDescriptor = kotlinx.serialization.descriptors.buildClassSerialDescriptor("Ri242Slot")
    override fun deserialize(decoder: kotlinx.serialization.encoding.Decoder): Ri242Slot<T> =
        Ri242Slot.decode(SwiftDecoder(decoder), tSerializer)
    override fun serialize(encoder: kotlinx.serialization.encoding.Encoder, value: Ri242Slot<T>) =
        SwiftEncoder.write(encoder) { value.encode(it, tSerializer) }
}

class Ri242Reader {
    fun plain(d: ByteArray): Ri242User {
        return swiftDecode<Ri242User>(d)
    }
    fun coder(d: ByteArray): Ri242User {
        val c = JSONDecoder()
        c.keyDecodingStrategy = JSONDecoder.KeyDecodingStrategy.convertFromSnakeCase
        return c.decode<Ri242User>(d)
    }
    fun own(d: ByteArray): Ri242Box {
        return swiftDecode<Ri242Box>(d)
    }
    fun caught(d: ByteArray): Ri242Caught {
        return swiftDecode<Ri242Caught>(d)
    }
    fun paths(d: ByteArray): Ri242Paths {
        return swiftDecode<Ri242Paths>(d)
    }
    fun checked(d: ByteArray): Ri242Checked {
        return swiftDecode<Ri242Checked>(d)
    }
    fun slot(d: ByteArray): Ri242Slot<Int> {
        return swiftDecode<Ri242Slot<Int>>(d)
    }
    fun written(s: Ri242Slot<Int>): ByteArray {
        return swiftEncode(s)
    }
}

