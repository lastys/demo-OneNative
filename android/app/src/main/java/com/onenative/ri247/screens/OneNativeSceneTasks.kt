// onenative:generated-runtime
package com.onenative.ri247.screens

import kotlinx.coroutines.MainScope
import kotlinx.coroutines.launch

/** The App's `.backgroundTask(.appRefresh(…))` closures (remaining-issues 247): each the handler of its identifier, which the app's refresh requests name. The Application calls this as it starts. */
fun registerSceneTasks() {
    BGTaskScheduler.shared.register("ri247.refresh", null) { task ->
        val work = MainScope().launch {
            Ri247Feed.shared.reload()
            Ri247Feed.schedule()
        }
        task.expirationHandler = { work.cancel() }
        work.invokeOnCompletion { failure -> task.setTaskCompleted(success = failure == null) }
    }
}
