import Foundation
import RxRelay

final class ArchiveSettingRelay: Hashable {
    static func == (lhs: ArchiveSettingRelay, rhs: ArchiveSettingRelay) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var isArchiveRelay: BehaviorRelay<Bool>!
    static let shared: ArchiveSettingRelay = ArchiveSettingRelay()

    init() {
        self.isArchiveRelay = BehaviorRelay<Bool>(value: ArchiveSettingManager.shared.isArchive)
        _ = self.isArchiveRelay.asObservable().subscribe(onNext: { valValue in
            ArchiveSettingManager.shared.isArchive = valValue
        })
    }
}

