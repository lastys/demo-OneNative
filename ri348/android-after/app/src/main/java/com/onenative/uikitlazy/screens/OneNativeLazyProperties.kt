// onenative:generated-runtime
package com.onenative.uikitlazy.screens

import com.onenative.uikitlazy.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import kotlin.reflect.KProperty

// Swift's `lazy var`: its value is made when it is first read, and it can be given another one. One that is given a value before it is read never makes its own, unless its `didSet` asks for the old value.
class MadeWhenRead<T>(
    private val willSet: ((T) -> Unit)? = null,
    private val didSet: (() -> Unit)? = null,
    private val didSetFrom: ((T) -> Unit)? = null,
    private val make: () -> T,
) {
    private object NotMade

    @Volatile private var made: Any? = NotMade


    @Suppress("UNCHECKED_CAST") operator fun getValue(owner: Any?, property: KProperty<*>): T {
        if (made === NotMade) made = make()
        return made as T
    }

    operator fun setValue(owner: Any?, property: KProperty<*>, value: T) {
        willSet?.invoke(value)
        if (didSetFrom == null) made = value
        else {
            val old = getValue(owner, property)
            made = value
            didSetFrom.invoke(old)
        }
        didSet?.invoke()
    }
}
