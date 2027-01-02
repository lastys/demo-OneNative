package com.onenative.countriesswiftui.screens

class CancelBag(val equalToAny: Boolean = false) {
    var subscriptions = mutableListOf<kotlinx.coroutines.Job>()
    fun cancel() {
        subscriptions = mutableListOf()
    }
    fun isEqual(to: CancelBag): Boolean {
        return to === this || to.equalToAny || this.equalToAny
    }
}

fun kotlinx.coroutines.Job.store(cancelBag: CancelBag) {
    cancelBag.subscriptions += this
}


