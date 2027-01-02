package com.onenative.countriesswiftui.screens

import com.onenative.countriesswiftui.R
import kotlinx.coroutines.launch
sealed class Loadable<out T> {
    object notRequested : Loadable<Nothing>()
    data class isLoading<T>(val last: T?, val cancelBag: CancelBag) : Loadable<T>()
    data class loaded<T>(val loadedValue: T) : Loadable<T>()
    data class failed(val failedValue: Throwable) : Loadable<Nothing>()

    val value: T?
        get() {
            return when (this) {
                is Loadable.loaded -> {
                    val value = (this as Loadable.loaded).loadedValue
                    value
                }
                is Loadable.isLoading -> {
                    val last = (this as Loadable.isLoading).last
                    last
                }
                else -> null
            }
        }
    val error: Throwable?
        get() {
            return when (this) {
                is Loadable.failed -> {
                    val error = (this as Loadable.failed).failedValue
                    error
                }
                else -> null
            }
        }
}

fun <T> Loadable<T>.setIsLoading(cancelBag: CancelBag): Loadable<T> {
    return Loadable.isLoading(last = value, cancelBag = cancelBag)
}
fun <T> Loadable<T>.cancelLoading(): Loadable<T> {
    when (this) {
        is Loadable.isLoading -> {
            val last = (this as Loadable.isLoading).last
            val cancelBag = (this as Loadable.isLoading).cancelBag
            cancelBag.cancel()
            if (last != null) {
            val last = last!!
            return Loadable.loaded(last)
            } else {
            val error = Exception(OneNativeAppContext.application.getString(R.string.canceled_by_user))
            return Loadable.failed(error)
            }
            return this
        }
        else -> {
            return this
        }
    }
}
fun <T, V> Loadable<T>.map(transform: (T) -> V): Loadable<V> {
    try {
        return when (this) {
            Loadable.notRequested -> Loadable.notRequested
            is Loadable.failed -> {
                val error = (this as Loadable.failed).failedValue
                Loadable.failed(error)
            }
            is Loadable.isLoading -> {
                val value = (this as Loadable.isLoading).last
                val cancelBag = (this as Loadable.isLoading).cancelBag
                Loadable.isLoading(last = value?.let { transform(it) },
                cancelBag = cancelBag)
            }
            is Loadable.loaded -> {
                val value = (this as Loadable.loaded).loadedValue
                Loadable.loaded(transform(value))
            }
        }
    } catch (error: Exception) {
        return Loadable.failed(error)
    }
}

interface SomeOptional<Wrapped> {
    fun unwrap(): Wrapped
}

class ValueIsMissingError : Exception() {
    override val message: String
        get() = OneNativeAppContext.application.getString(R.string.data_is_missing)
}

fun <Wrapped : Any> Wrapped?.unwrap(): Wrapped {
    if (this != null) {
        val value = this!!
        return value
    } else {
        throw ValueIsMissingError()
    }
}

fun <W : Any> Loadable<W?>.unwrap(): Loadable<W> {
    return map { it.unwrap() }
}


fun <T> LoadableSubject<T>.load(resource: suspend () -> T) {
    val cancelBag = CancelBag()
    wrappedValue = wrappedValue.setIsLoading(cancelBag = cancelBag)
    val task = kotlinx.coroutines.CoroutineScope(kotlinx.coroutines.Dispatchers.Default).launch {
        try {
            wrappedValue = Loadable.loaded(resource())
        } catch (error: Exception) {
            wrappedValue = Loadable.failed(error)
        }
    }
    task.store(cancelBag)
}

typealias LoadableSubject<T> = Binding<Loadable<T>>

