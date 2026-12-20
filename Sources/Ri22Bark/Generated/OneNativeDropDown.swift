import Foundation
import RxRelay
import RxSwift

/// The state of a drop-down field: the list it shows and the value that is chosen.
final class DropDownFieldState: ObservableObject {
    // declined (no iOS form): `String`
    // @Published var values: [String] {
    // didSet { currentValue = values.first }
    // }

    // declined (no iOS form): `String`
    // @Published var currentValue: String? {
    // didSet { changes.accept(currentValue) }
    // }

    // declined (no iOS form): `String`
    // private let changes = PublishRelay<String?>()

    // declined (no iOS form): `String`
    // init(_ values: [String]) {
    // self.values = values
    // self.currentValue = values.first
    // }

    /// `drive(field.rx.values)`: the field is a sink for a list of values.
    // declined (no iOS form): `String`
    // func accept(_ newValues: [String]) { values = newValues }

    /// Each later change of the current value (not the value it holds when subscribed).
    // declined (no iOS form): `String`
    // var currentValueChanged: Observable<String?> { changes.asObservable() }
}
