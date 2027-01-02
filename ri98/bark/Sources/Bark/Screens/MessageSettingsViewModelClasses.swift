import Foundation
import UIKit

indirect enum MessageSettingItem {
    case label(String)
    case archiveSetting(ArchiveSettingCellViewModel)
    case detail(String?, String?, UIColor?, URL?)
    case backup(MutableTextCellViewModel)
    case deviceToken(MutableTextCellViewModel)
    case spacer(Float, UIColor?)
    case donate(String, String)
}

