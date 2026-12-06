package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class QRCodeGenerator {
    ;

    companion object {
        // ONENATIVE-REVIEW (confidence: low): not translated — it uses `CIFilter`, which has no Android counterpart in this project. Original Kotlin as generated:
        // fun image(`for`: String, size: Float): UIImage? {
        // val string = `for`
        // if (!(!string.isEmpty())) {
        // return null
        // }
        // val filter = CIFilter.qrCodeGenerator()
        // filter.message = Data(string.utf8)
        // filter.correctionLevel = "M"
        // val outputImage = filter.outputImage
        // if (outputImage == null) {
        // return null
        // }
        // val renderer = UIGraphicsImageRenderer(size = CGSize(width = size, height = size))
        // return renderer.image() { context ->
        // context.cgContext.interpolationQuality = MJRefreshAction.none
        // UIImage(ciImage = outputImage).draw(`in` = CGRect(x = 0, y = 0, width = size, height = size))
        // }
        // }
        fun image(`for`: String, size: Float): UIImage? {
            TODO("Port from Swift: image")
        }
    }
}

