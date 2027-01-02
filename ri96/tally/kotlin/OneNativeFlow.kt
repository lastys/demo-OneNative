// Remaining-issues 87: a stand-in for kotlinx.coroutines.flow's state flows: each holds its value.
package kotlinx.coroutines.flow

interface Flow<out T>
interface StateFlow<out T> : Flow<T> { val value: T }
interface MutableStateFlow<T> : StateFlow<T> { override var value: T }

private class OneNativeStateFlow<T>(override var value: T) : MutableStateFlow<T>

fun <T> MutableStateFlow(value: T): MutableStateFlow<T> = OneNativeStateFlow(value)
fun <T> MutableStateFlow<T>.asStateFlow(): StateFlow<T> = this
inline fun <T> MutableStateFlow<T>.update(function: (T) -> T) { value = function(value) }