// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

/** Swift's `UIImage`, outside UIKit app mode: an Android bitmap (remaining-issues 26). */
typealias UIImage = android.graphics.Bitmap

/** `UIImage(data:)`: null for bytes that are no image, as Swift's. */
fun UIImage(data: ByteArray): UIImage? = android.graphics.BitmapFactory.decodeByteArray(data, 0, data.size)
