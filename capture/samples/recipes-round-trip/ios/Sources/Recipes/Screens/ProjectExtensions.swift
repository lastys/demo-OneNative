import Foundation
import RxSwift
import SwiftUI

extension ActionSheet {
    static func sorts(_ onSort: @escaping (RecipeSort) -> Void) -> ActionSheet {
        return ActionSheet(title: Text("Sort by"), message: Text("Pick one"), buttons: [Alert.Button.default(Text("Title")) { onSort(RecipeSort.byTitle) }, Alert.Button.destructive(Text("Price")) { onSort(RecipeSort.byPrice) }, Alert.Button.cancel()])
    }
}
