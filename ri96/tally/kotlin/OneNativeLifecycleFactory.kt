// Remaining-issues 87: a stand-in for androidx.lifecycle.viewmodel's factory builder.
package androidx.lifecycle.viewmodel

class CreationExtras
class InitializerViewModelFactoryBuilder

fun <VM : androidx.lifecycle.ViewModel> InitializerViewModelFactoryBuilder.initializer(block: CreationExtras.() -> VM) {}

fun viewModelFactory(builder: InitializerViewModelFactoryBuilder.() -> Unit): androidx.lifecycle.ViewModelProvider.Factory {
    InitializerViewModelFactoryBuilder().builder()
    return object : androidx.lifecycle.ViewModelProvider.Factory {}
}