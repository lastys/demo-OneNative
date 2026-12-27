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
import android.Manifest
import android.annotation.SuppressLint
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothGatt
import android.bluetooth.BluetoothGattCallback
import android.bluetooth.BluetoothGattCharacteristic
import android.bluetooth.BluetoothGattDescriptor
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothProfile
import android.bluetooth.le.ScanCallback
import android.bluetooth.le.ScanFilter
import android.bluetooth.le.ScanResult
import android.bluetooth.le.ScanSettings
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.Build
import android.os.ParcelUuid
import java.util.UUID

/** Android 12 and later has permissions for Bluetooth; before it, a scan needs the location permission. */
private val bluetoothPermissions: List<String>
    get() = if (Build.VERSION.SDK_INT >= 31) listOf(Manifest.permission.BLUETOOTH_SCAN, Manifest.permission.BLUETOOTH_CONNECT) else listOf(Manifest.permission.ACCESS_FINE_LOCATION)

internal fun bluetoothAuthorization(): CBManagerAuthorization = when {
    OneNativeActivity.isGranted(bluetoothPermissions) -> CBManagerAuthorization.allowedAlways
    OneNativeActivity.wasAsked(bluetoothPermissions) -> CBManagerAuthorization.denied
    else -> CBManagerAuthorization.notDetermined
}

/** A central that belongs to a ViewModel is closed with it. */
internal fun closeWith(owner: Any, central: CBCentralManager) { (owner as? androidx.lifecycle.ViewModel)?.addCloseable { central.close() } }

/** Android's Bluetooth behind [CBCentralManager]. */
@SuppressLint("MissingPermission")   // no call is made before `start` has told `poweredOn`, which needs the permissions
class AndroidBluetoothRadio  : BluetoothRadio {
    private val context: Context get() = OneNativeActivity.context
    private val manager get() = context.getSystemService(Context.BLUETOOTH_SERVICE) as? BluetoothManager
    private val adapter: BluetoothAdapter? get() = manager?.adapter
    private var scan: ScanCallback? = null

    override fun onMain(work: () -> Unit) = OneNativeActivity.post(work)

    private fun state(on: Int?) = when (on) {
        BluetoothAdapter.STATE_ON -> CBManagerState.poweredOn
        BluetoothAdapter.STATE_OFF -> CBManagerState.poweredOff
        else -> CBManagerState.resetting
    }

    override fun start(changed: (CBManagerState) -> Unit) {
        if (adapter == null) return changed(CBManagerState.unsupported)
        OneNativeActivity.request(bluetoothPermissions) { allowed ->
            if (!allowed) return@request changed(CBManagerState.unauthorized)
            changed(state(adapter?.state))
            context.registerReceiver(object : BroadcastReceiver() {
                override fun onReceive(context: Context, intent: Intent) = changed(state(intent.getIntExtra(BluetoothAdapter.EXTRA_STATE, BluetoothAdapter.ERROR)))
            }, IntentFilter(BluetoothAdapter.ACTION_STATE_CHANGED))
        }
    }

    override fun startScan(services: List<CBUUID>?, found: (address: String, name: String?, advertisement: Map<String, Any>, rssi: Int) -> Unit) {
        val filters = services.orEmpty().map { ScanFilter.Builder().setServiceUuid(ParcelUuid(it.uuid)).build() }
        val callback = object : ScanCallback() {
            override fun onScanResult(callbackType: Int, result: ScanResult) = found(result.device.address, result.scanRecord?.deviceName ?: result.device.name, advertisement(result), result.rssi)
        }
        scan = callback
        adapter?.bluetoothLeScanner?.startScan(filters.ifEmpty { null }, ScanSettings.Builder().setScanMode(ScanSettings.SCAN_MODE_LOW_LATENCY).build(), callback)
    }

    private fun advertisement(result: ScanResult): Map<String, Any> = buildMap {
        val record = result.scanRecord
        record?.deviceName?.let { put(CBAdvertisementDataLocalNameKey, it) }
        record?.serviceUuids?.let { ids -> put(CBAdvertisementDataServiceUUIDsKey, ids.map { CBUUID.of(it.uuid) }) }
        record?.serviceData?.takeIf { it.isNotEmpty() }?.let { data -> put(CBAdvertisementDataServiceDataKey, data.entries.associate { CBUUID.of(it.key.uuid) to it.value }) }
        // iOS gives the company's number, two bytes with the low one first, and its data in one value
        record?.manufacturerSpecificData?.takeIf { it.size() > 0 }?.let { data ->
            val company = data.keyAt(0)
            put(CBAdvertisementDataManufacturerDataKey, byteArrayOf(company.toByte(), (company shr 8).toByte()) + data.valueAt(0))
        }
        record?.txPowerLevel?.takeIf { it != Int.MIN_VALUE }?.let { put(CBAdvertisementDataTxPowerLevelKey, it) }
        if (Build.VERSION.SDK_INT >= 26) put(CBAdvertisementDataIsConnectable, result.isConnectable)
    }

    override fun stopScan() {
        // the adapter that was switched off has no scanner, and its scan is over
        scan?.let { if (adapter?.state == BluetoothAdapter.STATE_ON) adapter?.bluetoothLeScanner?.stopScan(it) }
        scan = null
    }

    override fun name(address: String): String? = adapter?.getRemoteDevice(address)?.name

    override fun connected(): List<String> = manager?.getConnectedDevices(BluetoothProfile.GATT).orEmpty().map { it.address }

    override fun link(address: String, events: GattEvents): GattLink = AndroidGattLink(context, adapter!!.getRemoteDevice(address), events)
}

/** Android's `BluetoothGatt` as a [GattLink]. */
@SuppressLint("MissingPermission")
@Suppress("DEPRECATION", "OVERRIDE_DEPRECATION")   // the calls of before Android 13, which every version has
private class AndroidGattLink(private val context: Context, private val device: BluetoothDevice, private val events: GattEvents) : GattLink {
    private var gatt: BluetoothGatt? = null
    private val made = mutableMapOf<BluetoothGattCharacteristic, CBCharacteristic>()

    private val callback = object : BluetoothGattCallback() {
        override fun onConnectionStateChange(gatt: BluetoothGatt, status: Int, newState: Int) {
            if (newState == BluetoothProfile.STATE_CONNECTED) events.connected() else if (newState == BluetoothProfile.STATE_DISCONNECTED) events.disconnected(status)
        }

        override fun onMtuChanged(gatt: BluetoothGatt, mtu: Int, status: Int) { if (asked == Asked.packet) finished(status, number = mtu) }

        override fun onServicesDiscovered(gatt: BluetoothGatt, status: Int) = finished(status, services = gatt.services.map { service ->
            CBService(CBUUID.of(service.uuid), service.type == android.bluetooth.BluetoothGattService.SERVICE_TYPE_PRIMARY, service.characteristics.map { found ->
                CBCharacteristic(CBUUID.of(found.uuid), CBCharacteristicProperties(found.properties), found, found.descriptors.map { CBDescriptor(CBUUID.of(it.uuid), it) }).also { made[found] = it }
            })
        })

        override fun onCharacteristicRead(gatt: BluetoothGatt, characteristic: BluetoothGattCharacteristic, status: Int) = finished(status, value = characteristic.value?.copyOf())

        override fun onCharacteristicWrite(gatt: BluetoothGatt, characteristic: BluetoothGattCharacteristic, status: Int) = finished(status)

        override fun onDescriptorWrite(gatt: BluetoothGatt, descriptor: BluetoothGattDescriptor, status: Int) = finished(status)

        override fun onReadRemoteRssi(gatt: BluetoothGatt, rssi: Int, status: Int) = finished(status, number = rssi)

        override fun onCharacteristicChanged(gatt: BluetoothGatt, characteristic: BluetoothGattCharacteristic) {
            // copied here: Android writes the next value in the same object
            made[characteristic]?.let { events.notified(it, characteristic.value?.copyOf() ?: ByteArray(0)) }
        }
    }

    private enum class Asked { nothing, packet, other }

    @Volatile private var asked = Asked.nothing

    private fun finished(status: Int, value: ByteArray? = null, number: Int = 0, services: List<CBService>? = null) {
        asked = Asked.nothing
        events.finished(status, value, number, services)
    }

    private fun ask(what: Asked = Asked.other, start: (BluetoothGatt) -> Boolean): Boolean {
        asked = what
        return (gatt?.let(start) ?: false).also { if (!it) asked = Asked.nothing }
    }

    override fun connect(whenInReach: Boolean): Boolean {
        gatt = device.connectGatt(context, whenInReach, callback, BluetoothDevice.TRANSPORT_LE)
        return gatt != null
    }

    override fun disconnect() { gatt?.disconnect() }

    override fun close() {
        gatt?.close()
        gatt = null
    }

    override fun requestLargePackets() = ask(Asked.packet) { it.requestMtu(517) }

    override fun discoverServices() = ask { it.discoverServices() }

    override fun read(characteristic: CBCharacteristic) = ask { it.readCharacteristic(characteristic.source as BluetoothGattCharacteristic) }

    override fun write(characteristic: CBCharacteristic, data: ByteArray, type: CBCharacteristicWriteType) = ask {
        val to = characteristic.source as BluetoothGattCharacteristic
        to.writeType = if (type == CBCharacteristicWriteType.withResponse) BluetoothGattCharacteristic.WRITE_TYPE_DEFAULT else BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE
        to.value = data
        it.writeCharacteristic(to)
    }

    /** iOS writes the descriptor that switches the device's notifications on; Android leaves that to the app. */
    override fun setNotify(characteristic: CBCharacteristic, enabled: Boolean) = ask { gatt ->
        val of = characteristic.source as BluetoothGattCharacteristic
        val switch = of.getDescriptor(UUID.fromString("00002902-0000-1000-8000-00805f9b34fb"))
        if (switch == null || !gatt.setCharacteristicNotification(of, enabled)) return@ask false
        switch.value = when {
            !enabled -> BluetoothGattDescriptor.DISABLE_NOTIFICATION_VALUE
            characteristic.properties.contains(CBCharacteristicProperties.notify) -> BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
            else -> BluetoothGattDescriptor.ENABLE_INDICATION_VALUE
        }
        gatt.writeDescriptor(switch)
    }

    override fun readRssi() = ask { it.readRemoteRssi() }
}
