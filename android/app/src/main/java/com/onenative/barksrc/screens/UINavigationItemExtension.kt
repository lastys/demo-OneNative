package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class UINavigationItemPosition {
    left,
    right
}

// ONENATIVE-REVIEW (confidence: low): not translated — it uses `UINavigationItem`, which has no Android counterpart in this project. Original Kotlin as generated:
// fun UINavigationItem.setLeftBarButtonItem(item: UIBarButtonItem) {
// setBarButtonItems(items = listOf(item), position = UINavigationItemPosition.left)
// }
// (no replacement emitted: the extension receiver `UINavigationItem` is unknown here)
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `UINavigationItem`, which has no Android counterpart in this project. Original Kotlin as generated:
// fun UINavigationItem.setRightBarButtonItem(item: UIBarButtonItem) {
// setBarButtonItems(items = listOf(item), position = UINavigationItemPosition.right)
// }
// (no replacement emitted: the extension receiver `UINavigationItem` is unknown here)
// ONENATIVE-REVIEW (confidence: low): not translated — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`); also not translatable as an expression tree: the implicit member `.fixedSpace` (no single enum in the project declares it). Original Swift:
// func setBarButtonItems(items: [UIBarButtonItem], position: UINavigationItemPosition) {
//     if #available(iOS 26.0, *) {
//         // iOS 26 之后的版本，不再微调间距
//         if position == .left {
//             self.leftBarButtonItems = items
//         } else {
//             self.rightBarButtonItems = items
//         }
//         return
//     }
// 
//     guard items.count > 0 else {
//         self.leftBarButtonItems = nil
//         return
//     }
//     var buttonItems = items
//     if #available(iOS 11.0, *) {
//         for item in buttonItems {
//             guard let view = item.customView else { continue }
//             item.customView?.translatesAutoresizingMaskIntoConstraints = false
//             (item.customView as? HitTestSlopable)?.hitTestSlop = UIEdgeInsets(top: -10, left: -10, bottom: -10, right: -10)
//             (item.customView as? AlignmentRectInsetsOverridable)?.alignmentRectInsetsOverride = UIEdgeInsets(top: 0, left: position == .left ? 8 : -8, bottom: 0, right: position == .left ? -8 : 8)
//             item.customView?.snp.makeConstraints { make in
//                 make.width.equalTo(view.bounds.size.width > 24 ? view.bounds.width : 24)
//                 make.height.equalTo(view.bounds.size.height > 24 ? view.bounds.height : 24)
//             }
//         }
//         buttonItems.insert(UIBarButtonItem(barButtonSystemItem: .fixedSpace, target: nil, action: nil), at: 0)
//     } else {
//         let spacer = UIBarButtonItem(barButtonSystemItem: .fixedSpace, target: nil, action: nil)
//         spacer.width = -8
//         buttonItems.insert(spacer, at: 0)
//     }
//     if position == .left {
//         self.leftBarButtonItems = buttonItems
//     } else {
//         self.rightBarButtonItems = buttonItems
//     }
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `UINavigationItem`, which has no Android counterpart in this project. Original Kotlin as generated:
// fun UINavigationItem.setBarButtonItems(items: List<UIBarButtonItem>, position: UINavigationItemPosition) {
// TODO("Port from Swift: setBarButtonItems")
// }
// (no replacement emitted: the extension receiver `UINavigationItem` is unknown here)

