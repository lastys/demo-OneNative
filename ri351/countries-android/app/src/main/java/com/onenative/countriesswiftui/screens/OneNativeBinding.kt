// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

/** SwiftUI's `Binding`: a value read and written through its getter and setter (remaining-issues 26). */
class Binding<Value>(private val get: () -> Value, private val set: (Value) -> Unit) {
    var wrappedValue: Value
        get() = get()
        set(value) = set(value)

    companion object {
        fun <Value> constant(value: Value): Binding<Value> = Binding({ value }, { })
    }
}
