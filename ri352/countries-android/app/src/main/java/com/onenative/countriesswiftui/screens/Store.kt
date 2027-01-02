package com.onenative.countriesswiftui.screens

import kotlinx.coroutines.flow.distinctUntilChanged
import kotlinx.coroutines.flow.map
operator fun <State, T> Store<State>.get(keyPath: WritableKeyPath<State, T>): T {
    return keyPath(value)
}
operator fun <State, T> Store<State>.set(keyPath: WritableKeyPath<State, T>, newValue: T) {
    var value = this.value
    if (keyPath(value) != newValue) {
        value = keyPath.set(value, newValue)
        this.value = value
    }
}
fun <State> Store<State>.bulkUpdate(update: (State) -> State) {
    var value = this.value
    value = update(value)
    this.value = value
}
fun <State, Value> Store<State>.updates(keyPath: (State) -> Value): kotlinx.coroutines.flow.Flow<Value> {
    return map { keyPath(it) }.distinctUntilChanged()
}

fun <Value, State> Binding<Value>.dispatched(to: Store<State>, keyPath: WritableKeyPath<State, Value>): Binding<Value> {
    return onSet { to[keyPath] = it }
}

fun <Value> Binding<Value>.onSet(perform: (Value) -> Unit): Binding<Value> {
    return Binding(get = {
        this.wrappedValue
    }, set = { value ->
        if (this.wrappedValue != value) {
            this.wrappedValue = value
        }
        perform(value)
    })
}

typealias Store<State> = kotlinx.coroutines.flow.MutableStateFlow<State>
fun <State> Store(value: State): Store<State> = kotlinx.coroutines.flow.MutableStateFlow(value)

