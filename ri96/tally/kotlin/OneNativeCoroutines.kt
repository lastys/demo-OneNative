// Remaining-issues 87: a stand-in for kotlinx.coroutines: a coroutine runs at once on the calling thread, and `delay` does not wait.
package kotlinx.coroutines

import kotlin.coroutines.Continuation
import kotlin.coroutines.CoroutineContext
import kotlin.coroutines.EmptyCoroutineContext
import kotlin.coroutines.startCoroutine

interface CoroutineScope { val coroutineContext: CoroutineContext }
class OneNativeScope : CoroutineScope { override val coroutineContext: CoroutineContext = EmptyCoroutineContext }

interface Job { fun cancel() {} }
private object OneNativeJob : Job

object Dispatchers {
    val Main: CoroutineContext = EmptyCoroutineContext
    val IO: CoroutineContext = EmptyCoroutineContext
    val Default: CoroutineContext = EmptyCoroutineContext
}

fun CoroutineScope.launch(context: CoroutineContext = EmptyCoroutineContext, block: suspend CoroutineScope.() -> Unit): Job {
    block.startCoroutine(this, Continuation(EmptyCoroutineContext) { it.getOrThrow() })
    return OneNativeJob
}

suspend fun <T> withContext(context: CoroutineContext, block: suspend CoroutineScope.() -> T): T = block(OneNativeScope())

suspend fun delay(timeMillis: Long) {}