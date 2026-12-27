package com.onenative.ri319.screens

import com.onenative.ri319.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

val UIColor.image: UIImage
    get() = UIColor.image(color = this)
val UIColor.Companion.brand: UIColor
    get() = UIColor(red = 74/255.0, green = 174/255.0, blue = 169/255.0, alpha = 1.0)
fun UIColor.Companion.image(color: UIColor, size: CGSize = CGSize(width = 1, height = 1)): UIImage {
    UIGraphicsBeginImageContext(size)
    val context = UIGraphicsGetCurrentContext()
    context?.setFillColor(color.cgColor)
    context?.fill(CGRect(origin = CGPoint.zero, size = size))
    val image = UIGraphicsGetImageFromCurrentImageContext()
    UIGraphicsEndImageContext()
    return image!!
}
fun UIColor.circle(diameter: Float): UIImage {
    return UIGraphicsImageRenderer(size = CGSize(width = diameter, height = diameter)).image() { context ->
        this.setFill()
        UIBezierPath(ovalIn = CGRect(x = 0, y = 0, width = diameter, height = diameter)).fill()
    }
}

