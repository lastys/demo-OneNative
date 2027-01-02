package com.onenative.countriesswiftui.screens

interface ImagesInteractor {
    fun load(image: LoadableSubject<UIImage>, url: android.net.Uri?)
}

data class RealImagesInteractor(val webRepository: ImagesWebRepository) : ImagesInteractor {
    override fun load(image: LoadableSubject<UIImage>, url: android.net.Uri?) {
        val url = url ?: run { image.wrappedValue = Loadable.notRequested; return }
        image.load {
            webRepository.loadImage(url = url)
        }
    }
}

class StubImagesInteractor : ImagesInteractor {
    override fun load(image: LoadableSubject<UIImage>, url: android.net.Uri?) {

    }
}

