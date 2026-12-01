package androidx.compose.ui.tooling.preview

import kotlin.reflect.KClass

// ri-16: a stand-in for ui-tooling-preview, which the offline Gradle cache does not have, so that JetNews's sources compile unchanged with their @Preview functions.
// Previews are drawn by Android Studio only; nothing here runs in the app. Only what JetNews uses is declared.

@Retention(AnnotationRetention.BINARY)
@Target(AnnotationTarget.ANNOTATION_CLASS, AnnotationTarget.FUNCTION)
@Repeatable
annotation class Preview(
    val name: String = "",
    val group: String = "",
    val apiLevel: Int = -1,
    val widthDp: Int = -1,
    val heightDp: Int = -1,
    val locale: String = "",
    val fontScale: Float = 1f,
    val showSystemUi: Boolean = false,
    val showBackground: Boolean = false,
    val backgroundColor: Long = 0,
    val uiMode: Int = 0,
    val device: String = "",
    val wallpaper: Int = 0,
)

@Retention(AnnotationRetention.BINARY)
@Target(AnnotationTarget.VALUE_PARAMETER)
annotation class PreviewParameter(val provider: KClass<out PreviewParameterProvider<*>>, val limit: Int = Int.MAX_VALUE)

interface PreviewParameterProvider<T> {
    val values: Sequence<T>
    val count: Int get() = values.count()
}

object Devices {
    const val NEXUS_7_2013 = "id:Nexus 7 2013"
    const val PIXEL_C = "id:pixel_c"
}
