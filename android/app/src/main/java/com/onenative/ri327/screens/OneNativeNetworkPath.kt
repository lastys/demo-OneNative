// onenative:generated-runtime
package com.onenative.ri327.screens

import com.onenative.ri327.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import android.content.Context
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import android.net.NetworkRequest
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.callbackFlow

/** Swift's `NWInterface`: the kinds of connection (remaining-issues 235). */
object NWInterface {
    enum class InterfaceType { other, wifi, cellular, wiredEthernet, loopback }
}

/** Swift's `NWPath`: whether there is a network, and of what kind. */
data class NWPath internal constructor(val status: Status, val isExpensive: Boolean, val isConstrained: Boolean, private val types: Set<NWInterface.InterfaceType>) {
    enum class Status { satisfied, unsatisfied, requiresConnection }

    fun usesInterfaceType(type: NWInterface.InterfaceType): Boolean = type in types
}

/**
 * Swift's `NWPathMonitor` over `ConnectivityManager` (remaining-issues 235): the handler is told the state when the monitor starts and each time it changes, on the queue given to `start`. As in Swift, `satisfied` says that there
 * is a network, not that a server answers. It goes on until `cancel()`.
 */
class NWPathMonitor(private val requiredInterfaceType: NWInterface.InterfaceType? = null) {
    @Volatile var pathUpdateHandler: ((NWPath) -> Unit)? = null

    private val manager = OneNativeAppContext.application.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
    private val networks = LinkedHashMap<Network, NetworkCapabilities>()
    private val lock = Any()
    private var queue: DispatchQueue? = null
    private var told: NWPath? = null
    private var isCancelled = false

    val currentPath: NWPath get() = synchronized(lock) { told } ?: now()

    private val callback = object : ConnectivityManager.NetworkCallback() {
        override fun onCapabilitiesChanged(network: Network, networkCapabilities: NetworkCapabilities) = changed {
            if (requiredInterfaceType == null) networks.clear()   // the default network: there is one at a time
            networks[network] = networkCapabilities
        }

        override fun onLost(network: Network) = changed { networks.remove(network) }
    }

    fun start(queue: DispatchQueue) {
        synchronized(lock) {
            if (this.queue != null || isCancelled) return
            this.queue = queue
            if (requiredInterfaceType == null) manager.registerDefaultNetworkCallback(callback)
            else manager.registerNetworkCallback(NetworkRequest.Builder().apply { transport(requiredInterfaceType)?.let(::addTransportType) }.build(), callback)
            tell(now())   // Android says nothing at all when the phone is offline from the start
        }
    }

    /**
     * Swift's `for await path in monitor` (iOS 17, remaining-issues 247): the monitor is started on the main queue and each path is a value of the flow, the first at once; leaving the loop (the collector's coroutine
     * ending) cancels the monitor, as in Swift, so it can be iterated once.
     */
    fun paths(): Flow<NWPath> = callbackFlow {
        pathUpdateHandler = { path -> trySend(path) }
        start(DispatchQueue.main)
        awaitClose { cancel() }
    }

    fun cancel() {
        synchronized(lock) {
            if (queue != null && !isCancelled) manager.unregisterNetworkCallback(callback)
            isCancelled = true
        }
    }

    private fun changed(change: () -> Unit) {
        synchronized(lock) {
            if (isCancelled) return
            change()
            tell(path(networks.values.lastOrNull { isUsable(it) }))
        }
    }

    private fun tell(path: NWPath) {
        if (path == told) return
        told = path
        queue?.async { if (!synchronized(lock) { isCancelled }) pathUpdateHandler?.invoke(path) }
    }

    private fun now(): NWPath = path(manager.activeNetwork?.let(manager::getNetworkCapabilities)?.takeIf { isUsable(it) })

    private fun isUsable(network: NetworkCapabilities) =
        network.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET) && (requiredInterfaceType == null || requiredInterfaceType in types(network))

    private fun path(network: NetworkCapabilities?): NWPath =
        if (network == null) NWPath(NWPath.Status.unsatisfied, isExpensive = false, isConstrained = false, types = emptySet())
        else NWPath(
            NWPath.Status.satisfied,
            isExpensive = !network.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_METERED),
            isConstrained = manager.restrictBackgroundStatus == ConnectivityManager.RESTRICT_BACKGROUND_STATUS_ENABLED,
            types = types(network)
        )

    private fun types(network: NetworkCapabilities): Set<NWInterface.InterfaceType> =
        NWInterface.InterfaceType.entries.filterTo(mutableSetOf()) { type -> transport(type)?.let(network::hasTransport) == true }

    private fun transport(type: NWInterface.InterfaceType): Int? = when (type) {
        NWInterface.InterfaceType.wifi -> NetworkCapabilities.TRANSPORT_WIFI
        NWInterface.InterfaceType.cellular -> NetworkCapabilities.TRANSPORT_CELLULAR
        NWInterface.InterfaceType.wiredEthernet -> NetworkCapabilities.TRANSPORT_ETHERNET
        else -> null
    }
}
