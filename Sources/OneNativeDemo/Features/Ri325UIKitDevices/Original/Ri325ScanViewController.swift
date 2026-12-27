import UIKit
import CoreBluetooth

/// A controller that holds a central manager and is its delegate and its devices'.
class Ri325ScanViewController: UIViewController, CBCentralManagerDelegate, CBPeripheralDelegate {
    private var central: CBCentralManager!
    private var found: [CBPeripheral] = []
    private let statusLabel = UILabel()
    private let battery = CBUUID(string: "2A19")

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Bluetooth"
        view.backgroundColor = .white
        statusLabel.numberOfLines = 0
        statusLabel.frame = CGRect(x: 20, y: 120, width: 320, height: 88)
        view.addSubview(statusLabel)
        central = CBCentralManager(delegate: self, queue: nil)
    }

    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        if central.state == .poweredOn {
            central.scanForPeripherals(withServices: nil, options: nil)
            statusLabel.text = "Scanning"
        } else {
            statusLabel.text = "Bluetooth is off"
        }
    }

    func centralManager(_ central: CBCentralManager, didDiscover peripheral: CBPeripheral, advertisementData: [String: Any], rssi RSSI: NSNumber) {
        guard !found.contains(peripheral) else { return }
        found.append(peripheral)
        statusLabel.text = "\(found.count) found, last \(peripheral.name ?? "unnamed") at \(RSSI.intValue) dBm"
    }

    func centralManager(_ central: CBCentralManager, didConnect peripheral: CBPeripheral) {
        peripheral.delegate = self
        peripheral.discoverServices(nil)
    }

    func peripheral(_ peripheral: CBPeripheral, didDiscoverServices error: Error?) {
        for service in peripheral.services ?? [] {
            peripheral.discoverCharacteristics([battery], for: service)
        }
    }

    func peripheral(_ peripheral: CBPeripheral, didDiscoverCharacteristicsFor service: CBService, error: Error?) {
        for characteristic in service.characteristics ?? [] where characteristic.uuid == battery {
            peripheral.readValue(for: characteristic)
        }
    }

    func peripheral(_ peripheral: CBPeripheral, didUpdateValueFor characteristic: CBCharacteristic, error: Error?) {
        if let value = characteristic.value?.first {
            statusLabel.text = "Battery \(value)%"
        }
    }
}
