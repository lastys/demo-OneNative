package com.onenative.ri270posters.screens

class Ri270ImageLoaderCache {
    var loaders: Map<String, Ri270ImageLoader> = emptyMap()
    fun loaderFor(url: android.net.Uri): Ri270ImageLoader {
        (loaders[url.toString()])?.let { loader ->
            return loader
        }
        val loader = Ri270ImageLoader(url = url)
        loaders = loaders + Pair(url.toString(), loader)
        return loader
    }
    companion object {
        val shared = Ri270ImageLoaderCache()
    }
}

