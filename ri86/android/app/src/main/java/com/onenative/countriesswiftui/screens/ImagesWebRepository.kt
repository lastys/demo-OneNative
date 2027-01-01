package com.onenative.countriesswiftui.screens

interface ImagesWebRepository : WebRepository {
    suspend fun loadImage(url: android.net.Uri): UIImage
}

data class RealImagesWebRepository(override val session: URLSession, override val baseURL: String) : ImagesWebRepository {
    constructor(session: URLSession) : this(session = session, baseURL = "")
    override suspend fun loadImage(url: android.net.Uri): UIImage {
        val (localURL, _) = session.download(url)
        val data = swiftContentsOf(localURL)
        val image = UIImage(data = data) ?: throw APIError.imageDeserialization
        return image
    }
}

