import Foundation
import RxRelay
import RxSwift

/// The state of a drop-down field: the list it shows and the value that is chosen.
final class DropDownFieldState: ObservableObject {
    @Published var values: [String] {
        didSet { currentValue = values.first }
    }

    @Published var currentValue: String? {
        didSet { changes.accept(currentValue) }
    }

    private let changes = PublishRelay<String?>()

    init(_ values: [String]) {
        self.values = values
        self.currentValue = values.first
    }

    /// `drive(field.rx.values)`: the field is a sink for a list of values.
    func accept(_ newValues: [String]) { values = newValues }

    /// Each later change of the current value (not the value it holds when subscribed).
    var currentValueChanged: Observable<String?> { changes.asObservable() }
}
