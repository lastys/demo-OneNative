// onenative:generated-runtime
package com.onenative.ri327.screens

import com.onenative.ri327.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import android.content.Context
import androidx.work.Constraints
import androidx.work.CoroutineWorker
import androidx.work.NetworkType
import androidx.work.OneTimeWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import androidx.work.workDataOf
import java.util.Date
import java.util.UUID
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.TimeUnit
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.CompletableDeferred

/** Swift's `BGTaskRequest` (remaining-issues 235). */
open class BGTaskRequest(val identifier: String) {
    var earliestBeginDate: Date? = null
}

class BGAppRefreshTaskRequest(identifier: String) : BGTaskRequest(identifier)

class BGProcessingTaskRequest(identifier: String) : BGTaskRequest(identifier) {
    var requiresNetworkConnectivity = false
    var requiresExternalPower = false
}

/** The work Android runs, until `setTaskCompleted`. When Android stops it first, `expirationHandler` is told. */
open class BGTask internal constructor(val identifier: String) {
    @Volatile var expirationHandler: (() -> Unit)? = null
    internal val completed = CompletableDeferred<Boolean>()

    fun setTaskCompleted(success: Boolean) { completed.complete(success) }
}

class BGAppRefreshTask internal constructor(identifier: String) : BGTask(identifier)

class BGProcessingTask internal constructor(identifier: String) : BGTask(identifier)

/**
 * Swift's `BGTaskScheduler` over WorkManager (remaining-issues 235). A request runs once, not before its `earliestBeginDate` and never sooner than 15 minutes after it is submitted, which is Android's shortest period for work that
 * repeats: a task that submits its next request as it starts would otherwise run without a pause. A second request with the same identifier replaces the one that waits. Android may run it later, and also after it has ended
 * the app, which it then starts: `register` has to be called while the app starts, as on iOS.
 */
class BGTaskScheduler private constructor() {
    private class Launch(val queue: DispatchQueue?, val handler: (BGTask) -> Unit)

    private val launches = ConcurrentHashMap<String, Launch>()

    private val context: Context get() = OneNativeAppContext.application

    /** The request that waits, by identifier: kept on disk, since Android ends the app in between. */
    private val waiting get() = context.getSharedPreferences("onenative_background_tasks", Context.MODE_PRIVATE)

    /** False when the identifier has a handler already, as in Swift. */
    fun register(forTaskWithIdentifier: String, using: DispatchQueue?, launchHandler: (BGTask) -> Unit): Boolean =
        launches.putIfAbsent(forTaskWithIdentifier, Launch(using, launchHandler)) == null


    @Synchronized fun submit(request: BGTaskRequest) {
        val processing = request as? BGProcessingTaskRequest
        val delay = maxOf((request.earliestBeginDate?.time ?: 0) - System.currentTimeMillis(), SHORTEST_PERIOD)
        val work = OneTimeWorkRequestBuilder<OneNativeBackgroundTaskWorker>()
            .setInitialDelay(delay, TimeUnit.MILLISECONDS)
            .setInputData(workDataOf(IDENTIFIER to request.identifier, PROCESSING to (processing != null)))
            .setConstraints(
                Constraints.Builder()
                    .setRequiredNetworkType(if (processing?.requiresNetworkConnectivity == true) NetworkType.CONNECTED else NetworkType.NOT_REQUIRED)
                    .setRequiresCharging(processing?.requiresExternalPower == true)
                    .build()
            )
            .addTag(TAG)
            .build()
        cancel(request.identifier)
        waiting.edit().putString(request.identifier, work.id.toString()).commit()
        WorkManager.getInstance(context).enqueue(work)
    }

    /** Only the request that waits: a task that runs goes on, and may submit its own next one. */

    @Synchronized fun cancel(taskRequestWithIdentifier: String) {
        val id = waiting.getString(taskRequestWithIdentifier, null) ?: return
        waiting.edit().remove(taskRequestWithIdentifier).commit()
        WorkManager.getInstance(context).cancelWorkById(UUID.fromString(id))
    }

    fun cancelAllTaskRequests() { waiting.all.keys.toList().forEach(::cancel) }


    @Synchronized private fun started(identifier: String, id: UUID) {
        if (waiting.getString(identifier, null) == id.toString()) waiting.edit().remove(identifier).commit()
    }

    /** Runs the task with its handler; false when it failed or has none. */
    internal suspend fun run(identifier: String, isProcessing: Boolean, id: UUID): Boolean {
        started(identifier, id)
        val launch = launches[identifier] ?: return false
        val task = if (isProcessing) BGProcessingTask(identifier) else BGAppRefreshTask(identifier)
        try {
            if (launch.queue == null) launch.handler(task) else launch.queue.async { launch.handler(task) }
            return task.completed.await()
        } catch (stopped: CancellationException) {
            task.expirationHandler?.invoke()
            throw stopped
        }
    }

    companion object {
        val shared = BGTaskScheduler()

        internal const val IDENTIFIER = "identifier"
        internal const val PROCESSING = "processing"
        private const val TAG = "onenative_background_task"
        private val SHORTEST_PERIOD = TimeUnit.MINUTES.toMillis(15)
    }
}

class OneNativeBackgroundTaskWorker(context: Context, parameters: WorkerParameters) : CoroutineWorker(context, parameters) {
    // WorkManager's own `Result`, by its full name: a UIKit app's support library has Swift's (remaining-issues 327)
    override suspend fun doWork(): androidx.work.ListenableWorker.Result {
        val identifier = inputData.getString(BGTaskScheduler.IDENTIFIER) ?: return androidx.work.ListenableWorker.Result.failure()
        return if (BGTaskScheduler.shared.run(identifier, inputData.getBoolean(BGTaskScheduler.PROCESSING, false), id)) androidx.work.ListenableWorker.Result.success() else androidx.work.ListenableWorker.Result.failure()
    }
}
