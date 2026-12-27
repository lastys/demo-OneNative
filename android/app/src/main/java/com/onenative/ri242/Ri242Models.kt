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
}

