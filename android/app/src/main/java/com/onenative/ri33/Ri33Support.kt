package com.onenative.ri33

/** ri-33: the one line of OneNative's support library (support/Compat.kt) that `Ri33Forms.kt` uses: Swift's `.count` on an array. */
val <T> Collection<T>.count: Int get() = size
