// onenative:generated-runtime
package com.onenative.ri325.screens

import com.onenative.ri325.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import java.lang.ref.WeakReference
import java.util.UUID

/** Swift's `CBUUID`: a 16, 32 or 128 bit Bluetooth UUID. As in Core Bluetooth, the short form is what [uuidString] gives for one made from it, and the forms of one UUID are equal. */
class CBUUID(string: String) {
    val uuid: UUID = full(string)
    val uuidString: String = short(uuid)

    override fun equals(other: Any?) = other is CBUUID && other.uuid == uuid
    override fun hashCode() = uuid.hashCode()
    override fun toString() = uuidString

    companion object {
        private const val BASE = "-0000-1000-8000-00805F9B34FB"

        internal fun of(uuid: UUID) = CBUUID(uuid.toString())

        private fun full(text: String): UUID = when (text.length) {
            4 -> UUID.fromString("0000$text$BASE")
            8 -> UUID.fromString(text + BASE)
            else -> UUID.fromString(text)
        }

        private fun short(uuid: UUID): String {
            val text = uuid.toString().uppercase()
            return when {
                !text.endsWith(BASE) -> text
                text.startsWith("0000") -> text.substring(4, 8)
                else -> text.substring(0, 8)
            }
        }
    }
}

enum class CBManagerState { unknown, resetting, unsupported, unauthorized, poweredOff, poweredOn }

enum class CBManagerAuthorization { notDetermined, restricted, denied, allowedAlways }

enum class CBPeripheralState { disconnected, connecting, connected, disconnecting }

enum class CBCharacteristicWriteType { withResponse, withoutResponse }

/** Swift's option set; the bits are those of the Bluetooth specification, which both platforms use. */
class CBCharacteristicProperties(val rawValue: Int) {
    fun contains(member: CBCharacteristicProperties) = rawValue and member.rawValue == member.rawValue

    override fun equals(other: Any?) = other is CBCharacteristicProperties && other.rawValue == rawValue
    override fun hashCode() = rawValue

    companion object {
        val broadcast = CBCharacteristicProperties(0x01)
        val read = CBCharacteristicProperties(0x02)
        val writeWithoutResponse = CBCharacteristicProperties(0x04)
        val write = CBCharacteristicProperties(0x08)
        val notify = CBCharacteristicProperties(0x10)
        val indicate = CBCharacteristicProperties(0x20)
        val authenticatedSignedWrites = CBCharacteristicProperties(0x40)
        val extendedProperties = CBCharacteristicProperties(0x80)
    }
}

const val CBAdvertisementDataLocalNameKey = "kCBAdvDataLocalName"
const val CBAdvertisementDataManufacturerDataKey = "kCBAdvDataManufacturerData"
const val CBAdvertisementDataServiceUUIDsKey = "kCBAdvDataServiceUUIDs"
const val CBAdvertisementDataServiceDataKey = "kCBAdvDataServiceData"
const val CBAdvertisementDataTxPowerLevelKey = "kCBAdvDataTxPowerLevel"
const val CBAdvertisementDataIsConnectable = "kCBAdvDataIsConnectable"

/** What went wrong in Bluetooth. [status] is Android's GATT status, 0 when there is none. */
class CBError(message: String, val status: Int = 0) : Exception(message)

class CBDescriptor internal constructor(val uuid: CBUUID, internal val source: Any?) {
    var value: ByteArray? = null
        internal set
}

class CBCharacteristic internal constructor(val uuid: CBUUID, val properties: CBCharacteristicProperties, internal val source: Any?, internal val allDescriptors: List<CBDescriptor>) {
    var value: ByteArray? = null
        internal set
    var isNotifying = false
        internal set
    /** Null until `discoverDescriptors(for:)`. */
    var descriptors: List<CBDescriptor>? = null
        internal set
    var service: CBService? = null
        internal set
}

class CBService internal constructor(val uuid: CBUUID, val isPrimary: Boolean, internal val allCharacteristics: List<CBCharacteristic>) {
    init { allCharacteristics.forEach { it.service = this } }

    /** Null until `discoverCharacteristics(_:for:)`. */
    var characteristics: List<CBCharacteristic>? = null
        internal set
}

/** Core Bluetooth's delegate: each method has the name of the Swift one with its first label (`centralManager(_:didDiscover:…)` is [centralManagerDidDiscover]), as two of them have the same types. */
interface CBCentralManagerDelegate {
    fun centralManagerDidUpdateState(central: CBCentralManager)
    fun centralManagerDidDiscover(central: CBCentralManager, peripheral: CBPeripheral, advertisementData: Map<String, Any>, rssi: Int) {}
    fun centralManagerDidConnect(central: CBCentralManager, peripheral: CBPeripheral) {}
    fun centralManagerDidFailToConnect(central: CBCentralManager, peripheral: CBPeripheral, error: Throwable?) {}
    fun centralManagerDidDisconnectPeripheral(central: CBCentralManager, peripheral: CBPeripheral, error: Throwable?) {}
}

interface CBPeripheralDelegate {
    fun peripheralDidUpdateName(peripheral: CBPeripheral) {}
    fun peripheralDidDiscoverServices(peripheral: CBPeripheral, error: Throwable?) {}
    fun peripheralDidDiscoverCharacteristicsFor(peripheral: CBPeripheral, service: CBService, error: Throwable?) {}
    fun peripheralDidDiscoverDescriptorsFor(peripheral: CBPeripheral, characteristic: CBCharacteristic, error: Throwable?) {}
    fun peripheralDidUpdateValueFor(peripheral: CBPeripheral, characteristic: CBCharacteristic, error: Throwable?) {}
    fun peripheralDidWriteValueFor(peripheral: CBPeripheral, characteristic: CBCharacteristic, error: Throwable?) {}
    fun peripheralDidUpdateNotificationStateFor(peripheral: CBPeripheral, characteristic: CBCharacteristic, error: Throwable?) {}
    fun peripheralDidReadRSSI(peripheral: CBPeripheral, RSSI: Int, error: Throwable?) {}
    fun peripheralIsReady(peripheral: CBPeripheral) {}
}

/** The phone's Bluetooth, as [CBCentralManager] needs it: Android's in the app (OneNativeBluetoothRadio.kt), a fake one in a test. It may call back on any thread. */
interface BluetoothRadio {
    /** Asks for the permissions, then tells [changed] the state now and after every change. */
    fun start(changed: (CBManagerState) -> Unit)
    fun startScan(services: List<CBUUID>?, found: (address: String, name: String?, advertisement: Map<String, Any>, rssi: Int) -> Unit)
    fun stopScan()
    fun link(address: String, events: GattEvents): GattLink
    fun name(address: String): String?
    /** The addresses of the devices that are connected to the phone now. */
    fun connected(): List<String>
    fun onMain(work: () -> Unit)
}

/** One connection to a device. Like Android's GATT it does one operation at a time: a call gives false when it could not start; when it did, its event comes once. */
interface GattLink {
    fun connect(whenInReach: Boolean): Boolean
    fun disconnect()
    fun close()
    fun requestLargePackets(): Boolean
    fun discoverServices(): Boolean
    fun read(characteristic: CBCharacteristic): Boolean
    fun write(characteristic: CBCharacteristic, data: ByteArray, type: CBCharacteristicWriteType): Boolean
    fun setNotify(characteristic: CBCharacteristic, enabled: Boolean): Boolean
    fun readRssi(): Boolean
}

/** What a [GattLink] tells. A status of 0 is success. */
interface GattEvents {
    fun connected()
    fun disconnected(status: Int)
    /** The operation in progress is done. [value] is what a read gave, [number] a signal strength or a packet size. */
    fun finished(status: Int, value: ByteArray? = null, number: Int = 0, services: List<CBService>? = null)
    /** The device sent a value by itself. */
    fun notified(characteristic: CBCharacteristic, value: ByteArray)
}

/**
 * Swift's `CBPeripheral`. Core Bluetooth takes calls one after the other and does them in that order; Android's GATT refuses a call while another is in progress. So the calls wait here in [waiting], and the next
 * starts when the one before it is done.
 */
class CBPeripheral internal constructor(internal val central: CBCentralManager, internal val address: String, name: String?) {
    private class Operation(val start: (GattLink) -> Boolean, val done: (status: Int, value: ByteArray?, number: Int, services: List<CBService>?) -> Unit)

    /** Made of the device's address, so `retrievePeripherals(withIdentifiers:)` finds the device again. */
    val identifier: UUID = identifierOf(address)

    var name: String? = name
        internal set
    var state = CBPeripheralState.disconnected
        private set
    var services: List<CBService>? = null
        private set

    private var told: WeakReference<CBPeripheralDelegate>? = null
    var delegate: CBPeripheralDelegate?
        get() = told?.get()
        set(value) { told = value?.let { WeakReference(it) } }

    private val lock = Any()
    private val waiting = ArrayDeque<Operation>()
    private var current: Operation? = null
    private var link: GattLink? = null
    private var allServices: List<CBService>? = null
    private var packet = 23
    private var unsent = 0
    private var askedToSend = false

    /** False while a write without response waits; `peripheralIsReady(toSendWriteWithoutResponse:)` is called when it is true again. */
    val canSendWriteWithoutResponse: Boolean
        get() = synchronized(lock) { (unsent == 0).also { if (!it) askedToSend = true } }

    fun discoverServices(serviceUUIDs: List<CBUUID>?) = enqueue(Operation({ it.discoverServices() }) { status, _, _, found ->
        if (found != null) allServices = found
        if (status == 0) services = (services.orEmpty() + allServices.orEmpty().filter { serviceUUIDs == null || it.uuid in serviceUUIDs }).distinct()
        delegate?.peripheralDidDiscoverServices(this, failure(status))
    }, known = { allServices != null })

    /** Android reads the characteristics with the services, so this answers without the device, in its turn. */
    fun discoverCharacteristics(characteristicUUIDs: List<CBUUID>?, `for`: CBService) {
        val service = `for`
        enqueue(Operation({ true }) { status, _, _, _ ->
            if (status == 0) service.characteristics = (service.characteristics.orEmpty() + service.allCharacteristics.filter { characteristicUUIDs == null || it.uuid in characteristicUUIDs }).distinct()
            delegate?.peripheralDidDiscoverCharacteristicsFor(this, service, failure(status))
        }, known = { true })
    }

    fun discoverDescriptors(`for`: CBCharacteristic) {
        val characteristic = `for`
        enqueue(Operation({ true }) { status, _, _, _ ->
            if (status == 0) characteristic.descriptors = characteristic.allDescriptors
            delegate?.peripheralDidDiscoverDescriptorsFor(this, characteristic, failure(status))
        }, known = { true })
    }

    fun readValue(`for`: CBCharacteristic) {
        val characteristic = `for`
        enqueue(Operation({ it.read(characteristic) }) { status, value, _, _ ->
            if (status == 0) characteristic.value = value
            delegate?.peripheralDidUpdateValueFor(this, characteristic, failure(status))
        })
    }

    fun writeValue(data: ByteArray, `for`: CBCharacteristic, type: CBCharacteristicWriteType) {
        val characteristic = `for`
        val silent = type == CBCharacteristicWriteType.withoutResponse
        if (silent) synchronized(lock) { unsent++ }
        val bytes = data.copyOf()
        enqueue(Operation({ it.write(characteristic, bytes, type) }) { status, _, _, _ ->
            if (!silent) delegate?.peripheralDidWriteValueFor(this, characteristic, failure(status))
            else if (synchronized(lock) { unsent--; (unsent == 0 && askedToSend).also { if (it) askedToSend = false } }) delegate?.peripheralIsReady(this)
        })
    }

    fun setNotifyValue(enabled: Boolean, `for`: CBCharacteristic) {
        val characteristic = `for`
        enqueue(Operation({ it.setNotify(characteristic, enabled) }) { status, _, _, _ ->
            if (status == 0) characteristic.isNotifying = enabled
            delegate?.peripheralDidUpdateNotificationStateFor(this, characteristic, failure(status))
        })
    }

    fun readRSSI() = enqueue(Operation({ it.readRssi() }) { status, _, number, _ -> delegate?.peripheralDidReadRSSI(this, number, failure(status)) })

    fun maximumWriteValueLength(`for`: CBCharacteristicWriteType): Int = if (`for` == CBCharacteristicWriteType.withResponse) 512 else minOf(packet - 3, 512)

    // ---- the connection

    /** Core Bluetooth waits for a device without an end. Android gives up a first try after about 30 seconds, and then waits for the device to come in reach. */
    internal fun open() {
        synchronized(lock) {
            if (state != CBPeripheralState.disconnected) return
            state = CBPeripheralState.connecting
        }
        openLink(whenInReach = false)
    }

    private fun openLink(whenInReach: Boolean) {
        lateinit var opened: GattLink
        val events = object : GattEvents {
            private fun mine() = link === opened

            override fun connected() = central.deliver {
                if (!mine() || state != CBPeripheralState.connecting) return@deliver
                state = CBPeripheralState.connected
                // first in the queue, as iOS agrees on the packet size by itself
                enqueue(Operation({ it.requestLargePackets() }) { status, _, number, _ -> if (status == 0 && number > 0) packet = number })
                central.delegate?.centralManagerDidConnect(central, this@CBPeripheral)
            }

            override fun disconnected(status: Int) = central.deliver {
                if (!mine()) return@deliver
                val was = state
                opened.close()
                link = null
                if (was == CBPeripheralState.connecting && !whenInReach) return@deliver openLink(whenInReach = true)
                state = CBPeripheralState.disconnected
                val error = if (was == CBPeripheralState.disconnecting) null else CBError(if (was == CBPeripheralState.connecting) "The connection could not be made." else "The device disconnected.", status)
                dropAll()
                if (was == CBPeripheralState.connecting) central.delegate?.centralManagerDidFailToConnect(central, this@CBPeripheral, error)
                else central.delegate?.centralManagerDidDisconnectPeripheral(central, this@CBPeripheral, error)
            }

            override fun finished(status: Int, value: ByteArray?, number: Int, services: List<CBService>?) = central.deliver { if (mine()) finish(status, value, number, services) }

            override fun notified(characteristic: CBCharacteristic, value: ByteArray) = central.deliver {
                if (!mine()) return@deliver
                characteristic.value = value
                delegate?.peripheralDidUpdateValueFor(this@CBPeripheral, characteristic, null)
            }
        }
        opened = central.radio.link(address, events)
        link = opened
        if (!opened.connect(whenInReach)) events.disconnected(NOT_STARTED)
    }

    internal fun cancel() {
        val was = synchronized(lock) { state.also { if (it == CBPeripheralState.connecting || it == CBPeripheralState.connected) state = CBPeripheralState.disconnecting } }
        val open = link
        when (was) {
            CBPeripheralState.connected -> open?.disconnect()
            // a try that was not connected yet: Android tells nothing when it is given up
            CBPeripheralState.connecting -> {
                open?.disconnect()
                open?.close()
                central.deliver {
                    if (link !== open) return@deliver
                    link = null
                    state = CBPeripheralState.disconnected
                    dropAll()
                    central.delegate?.centralManagerDidDisconnectPeripheral(central, this, null)
                }
            }
            else -> {}
        }
    }

    /** Bluetooth was switched off, or nobody uses the central any more: no event is told. */
    internal fun drop() {
        link?.close()
        link = null
        state = CBPeripheralState.disconnected
        dropAll()
    }

    // ---- the queue

    /** [known]: whether the operation needs no answer of the device when its turn comes. */
    private fun enqueue(operation: Operation, known: () -> Boolean = { false }) {
        val waits = Operation({ link ->
            if (known()) { central.deliver { if (current != null) finish(0, null, 0, null) }; true } else operation.start(link)
        }, operation.done)
        synchronized(lock) {
            if (state != CBPeripheralState.connected) {
                unsent = 0
                return   // Core Bluetooth ignores a call to a device that is not connected (and logs "API MISUSE")
            }
            waiting.addLast(waits)
        }
        startNext()
    }

    private fun startNext() {
        val next = synchronized(lock) {
            if (current != null) return
            current = waiting.removeFirstOrNull() ?: return
            current!!
        }
        val open = link
        if (open == null || !next.start(open)) central.deliver { if (current === next) finish(NOT_STARTED, null, 0, null) }
    }

    private fun finish(status: Int, value: ByteArray?, number: Int, services: List<CBService>?) {
        val done = synchronized(lock) { current.also { current = null } } ?: return
        done.done(status, value, number, services)
        startNext()
    }

    /** After a disconnection the calls that waited are gone, as are the services: they are discovered again. */
    private fun dropAll() {
        synchronized(lock) {
            waiting.clear()
            current = null
            unsent = 0
            askedToSend = false
        }
        allServices?.forEach { service -> service.allCharacteristics.forEach { it.isNotifying = false } }
        allServices = null
        services = null
        packet = 23
    }

    private fun failure(status: Int): Throwable? = if (status == 0) null else CBError(if (status == NOT_STARTED) "The operation could not be started." else "The device answered with the GATT status $status.", status)

    override fun equals(other: Any?) = other is CBPeripheral && other.identifier == identifier
    override fun hashCode() = identifier.hashCode()

    companion object {
        private const val NOT_STARTED = -1
        private const val HEAD = 0x4F6E654E61746976L   // "OneNativ"

        internal fun identifierOf(address: String) = UUID(HEAD, address.replace(":", "").toLong(16) or Long.MIN_VALUE)

        internal fun addressOf(identifier: UUID): String? =
            if (identifier.mostSignificantBits != HEAD) null
            else "%012X".format(identifier.leastSignificantBits and 0xFFFFFFFFFFFFL).chunked(2).joinToString(":")
    }
}

/**
 * Swift's `CBCentralManager`. The delegate is told on the main thread, or on [queue] when one is given, and is held weakly, as in Core Bluetooth: when the object that uses the central is gone, scanning stops and the
 * devices are let go at the next event.
 */
class CBCentralManager(delegate: CBCentralManagerDelegate?, private val queue: DispatchQueue? = null, internal val radio: BluetoothRadio = AndroidBluetoothRadio()) {
    private var told = delegate?.let { WeakReference(it) }
    var delegate: CBCentralManagerDelegate?
        get() = told?.get()
        set(value) { told = value?.let { WeakReference(it) } }

    var state = CBManagerState.unknown
        private set
    var isScanning = false
        private set

    private val peripherals = mutableMapOf<String, CBPeripheral>()

    init {
        radio.start { now ->
            deliver {
                if (now == state) return@deliver
                state = now
                if (now != CBManagerState.poweredOn) {
                    isScanning = false
                    known().forEach { it.drop() }
                }
                this.delegate?.centralManagerDidUpdateState(this)
            }
        }
        delegate?.let { closeWith(it, this) }
    }

    /** Each device is told once in a scan, unless [allowDuplicates], which is Swift's scan option of that name. */
    fun scanForPeripherals(withServices: List<CBUUID>?, allowDuplicates: Boolean = false) {
        if (state != CBManagerState.poweredOn) return
        if (isScanning) radio.stopScan()
        isScanning = true
        val seen = mutableSetOf<String>()
        radio.startScan(withServices) { address, name, advertisement, rssi ->
            deliver {
                if (!isScanning || !seen.add(address) && !allowDuplicates) return@deliver
                val to = this.delegate ?: return@deliver close()
                val peripheral = peripheral(address, name)
                if (name != null) peripheral.name = name
                to.centralManagerDidDiscover(this, peripheral, advertisement, rssi)
            }
        }
    }

    fun stopScan() {
        if (!isScanning) return
        isScanning = false
        radio.stopScan()
    }

    fun connect(peripheral: CBPeripheral) {
        if (state == CBManagerState.poweredOn) peripheral.open()
    }

    fun cancelPeripheralConnection(peripheral: CBPeripheral) = peripheral.cancel()

    fun retrievePeripherals(withIdentifiers: List<UUID>): List<CBPeripheral> = withIdentifiers.mapNotNull { id -> CBPeripheral.addressOf(id)?.let { peripheral(it, radio.name(it)) } }

    /** Android does not say which services a device has before this app connects to it, so every connected device is given. */
    fun retrieveConnectedPeripherals(@Suppress("UNUSED_PARAMETER") withServices: List<CBUUID>): List<CBPeripheral> = radio.connected().map { peripheral(it, radio.name(it)) }

    /** Stops scanning and lets every device go. */
    fun close() {
        stopScan()
        known().forEach { it.drop() }
    }

    internal fun deliver(work: () -> Unit) = if (queue == null) radio.onMain(work) else queue.async(work)

    private fun known() = synchronized(peripherals) { peripherals.values.toList() }

    private fun peripheral(address: String, name: String?) = synchronized(peripherals) { peripherals.getOrPut(address) { CBPeripheral(this, address, name) } }

    companion object {
        val authorization: CBManagerAuthorization get() = bluetoothAuthorization()
    }
}
