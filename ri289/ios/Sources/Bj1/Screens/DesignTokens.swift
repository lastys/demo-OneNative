import SwiftUI
import UIKit

extension Color {
    static var card: Color { Color(UIColor { $0.userInterfaceStyle == .dark ? UIColor(red: 0.1255, green: 0.2353, blue: 1, alpha: 1) : UIColor(red: 1, green: 0.2353, blue: 0.3765, alpha: 1) }) }
}
