package com.onenative.ri270posters.screens

import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.catch
class Ri270ImageService {
    fun fetchImage(url: android.net.Uri): kotlinx.coroutines.flow.Flow<UIImage?> {
        return URLSession.shared.dataTaskPublisher(url)
            .map { (data, response) ->
                UIImage(data = data)
        }.catch { emit(null) }
    }
    companion object {
        val shared = Ri270ImageService()
    }
}

