package com.onenative.ri325.screens

import com.onenative.ri325.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class Ri325ScanViewController  : UIViewController(), CBCentralManagerDelegate, CBPeripheralDelegate {
    lateinit var central: CBCentralManager
    var found: MutableList<CBPeripheral> = mutableListOf()
    val statusLabel = UILabel()
    val battery = CBUUID(string = "2A19")
    override fun viewDidLoad() {
        super.viewDidLoad()
        title = "Bluetooth"
        view.backgroundColor = UIColor.white
        statusLabel.numberOfLines = 0
        statusLabel.frame = CGRect(x = 20, y = 120, width = 320, height = 88)
        view.addSubview(statusLabel)
        central = CBCentralManager(delegate = this, queue = null)
    }
    override fun centralManagerDidUpdateState(central: CBCentralManager) {
        if (central.state == CBManagerState.poweredOn) {
            central.scanForPeripherals(withServices = null)
            statusLabel.text = "Scanning"
        } else {
            statusLabel.text = "Bluetooth is off"
        }
    }
    override fun centralManagerDidDiscover(central: CBCentralManager, peripheral: CBPeripheral, advertisementData: Map<String, Any>, rssi: Int) {
        if (!(!found.contains(peripheral))) {
            return
        }
        found.add(peripheral)
        statusLabel.text = "${found.count} found, last ${peripheral.name ?: "unnamed"} at ${rssi} dBm"
    }
    override fun centralManagerDidConnect(central: CBCentralManager, peripheral: CBPeripheral) {
        peripheral.delegate = this
        peripheral.discoverServices(null)
    }
    override fun peripheralDidDiscoverServices(peripheral: CBPeripheral, error: Throwable?) {
        for (service in peripheral.services ?: emptyList()) {
            peripheral.discoverCharacteristics(listOf(battery), service)
        }
    }
    override fun peripheralDidDiscoverCharacteristicsFor(peripheral: CBPeripheral, service: CBService, error: Throwable?) {
        for (characteristic in service.characteristics ?: emptyList()) {
        if (!(characteristic.uuid == battery)) {
            continue
        }
                peripheral.readValue(characteristic)
            }
    }
    override fun peripheralDidUpdateValueFor(peripheral: CBPeripheral, characteristic: CBCharacteristic, error: Throwable?) {
        (characteristic.value?.firstOrNull())?.let { value ->
            statusLabel.text = "Battery ${value}%"
        }
    }
}

