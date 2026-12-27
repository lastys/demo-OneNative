package com.onenative.ri247.screens

enum class Ri247Jobs {
    ;

    companion object {
        fun run(jobs: List<() -> Unit>, done: () -> Unit) {
            for (job in jobs) {
                job()
            }
                    done()
        }
    }
}

