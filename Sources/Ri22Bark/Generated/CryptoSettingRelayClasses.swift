import Foundation
import RxRelay

final class CryptoSettingRelay: Hashable {
    static func == (lhs: CryptoSettingRelay, rhs: CryptoSettingRelay) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var fields: BehaviorRelay<CryptoSettingFields?>!
    static let shared: CryptoSettingRelay = CryptoSettingRelay()

    init() {
        self.fields = BehaviorRelay<CryptoSettingFields?>(value: CryptoSettingManager.shared.fields)
        _ = self.fields.asObservable().subscribe(onNext: { valValue in
            CryptoSettingManager.shared.fields = valValue
        })
    }
}

