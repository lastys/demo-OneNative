// Remaining-issues 87: a stand-in for androidx.lifecycle, so a view model compiles and runs on the JVM for the logic vectors.
package androidx.lifecycle

abstract class ViewModel {
    protected open fun onCleared() {}
    internal val onenativeScope: kotlinx.coroutines.CoroutineScope = kotlinx.coroutines.OneNativeScope()
}

val ViewModel.viewModelScope: kotlinx.coroutines.CoroutineScope get() = onenativeScope

class ViewModelProvider {
    interface Factory
}