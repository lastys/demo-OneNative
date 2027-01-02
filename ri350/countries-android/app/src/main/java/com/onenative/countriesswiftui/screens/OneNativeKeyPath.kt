// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

/** Swift's `WritableKeyPath`: reads a property of its root, and writes it into a copy of the root, as Swift writes into a struct (remaining-issues 26). */
class WritableKeyPath<Root, Value>(private val read: (Root) -> Value, private val write: (Root, Value) -> Root) : (Root) -> Value {
    override fun invoke(root: Root): Value = read(root)

    fun set(root: Root, value: Value): Root = write(root, value)

    /** Swift's `appending(path:)`: this key path then [path] (remaining-issues 26). */
    fun <Sub> appending(path: WritableKeyPath<Value, Sub>): WritableKeyPath<Root, Sub> =
        WritableKeyPath({ root -> path(read(root)) }, { root, sub -> write(root, path.set(read(root), sub)) })
}
