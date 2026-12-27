// onenative:generated-runtime
package com.onenative.ri247.screens

import java.lang.ref.WeakReference

/**
 * A handler that Swift wrote with `[weak self]` (remaining-issues 235): it does not keep [owner], and does nothing once that is gone. In [block], `this` is the owner.
 */
fun <T : Any, A> weakly(owner: T, block: T.(A) -> Unit): (A) -> Unit {
    val held = WeakReference(owner)
    return { value -> held.get()?.block(value) }
}

/** The same for a handler of two values. */
fun <T : Any, A, B> weakly(owner: T, block: T.(A, B) -> Unit): (A, B) -> Unit {
    val held = WeakReference(owner)
    return { first, second -> held.get()?.block(first, second) }
}
