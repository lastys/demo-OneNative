import SwiftUI

// Compose's state-based text field in Swift (OneNative, remaining-issues 53).

/// The text a field holds and shows (`rememberTextFieldState()`, or a ViewModel's `TextFieldState()`).
final class TextFieldState: ObservableObject {
    // declined (no iOS form): `String`
    // @Published var text: String

    // declined (no iOS form): `String`
    // init(initialText: String = "") {
    // text = initialText
    // }

    // declined (no iOS form): `text`
    // func clearText() { text = "" }
    // declined (no iOS form): `String`
    // func setTextAndPlaceCursorAtEnd(_ newText: String) { text = newText }
}

// declined (no iOS form): `String`
// func rememberTextFieldState(initialText: String = "") -> TextFieldState {
// TextFieldState(initialText: initialText)
// }

struct TextFieldLineLimits {
    let isSingleLine: Bool
    static let SingleLine = TextFieldLineLimits(isSingleLine: true)
    static let Default = TextFieldLineLimits(isSingleLine: false)
}

struct ImeAction {
    let key: SubmitLabel
    static let Default = ImeAction(key: .return)
    static let None = ImeAction(key: .return)
    static let Go = ImeAction(key: .go)
    static let Search = ImeAction(key: .search)
    static let Send = ImeAction(key: .send)
    static let Next = ImeAction(key: .next)
    static let Previous = ImeAction(key: .return)
    static let Done = ImeAction(key: .done)
}

struct KeyboardOptions {
    var imeAction: ImeAction = .Default
    static let Default = KeyboardOptions()
}

/// The soft keyboard (`LocalSoftwareKeyboardController.current`): shown and hidden by resigning the first responder.
final class SoftwareKeyboardController {
    func hide() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
    func show() {}
}

/// The focus (`LocalFocusManager.current`): cleared by resigning the first responder.
final class FocusManager {
    func clearFocus(force: Bool = false) {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

/// A Material icon from an image the app holds, by name.
struct Icon: View {
    // declined (no iOS form): `String`
    // let painter: String
    // declined (no iOS form): `String`
    // var contentDescription: String? = nil

    var body: some View {
        // declined (no iOS form): `painter`
        // Image(painter).accessibilityLabel(contentDescription ?? "")
        fatalError("declined (no iOS form): the getter's Swift is in the comment above")
    }
}

/// A text field over a `TextFieldState`: the icon before it, the prompt while empty, the action key and what runs on it.
struct StateTextField<Placeholder: View, Leading: View>: View {
    @ObservedObject var state: TextFieldState
    var lineLimits: TextFieldLineLimits = .Default
    var keyboardOptions: KeyboardOptions = KeyboardOptions()
    var onKeyboardAction: () -> Void = {}
    let placeholder: Placeholder
    let leadingIcon: Leading

    init(state: TextFieldState, @ViewBuilder placeholder: () -> Placeholder, @ViewBuilder leadingIcon: () -> Leading,
         lineLimits: TextFieldLineLimits = .Default, keyboardOptions: KeyboardOptions = KeyboardOptions(), onKeyboardAction: @escaping () -> Void = {}) {
        self._state = ObservedObject(wrappedValue: state)
        self.placeholder = placeholder()
        self.leadingIcon = leadingIcon()
        self.lineLimits = lineLimits
        self.keyboardOptions = keyboardOptions
        self.onKeyboardAction = onKeyboardAction
    }

    var body: some View {
        HStack {
            leadingIcon
            ZStack(alignment: .leading) {
                if state.text.isEmpty { placeholder.foregroundColor(.secondary) }
                // declined (no iOS form): `text`
                // TextField("", text: $state.text, axis: lineLimits.isSingleLine ? .horizontal : .vertical)
                // .submitLabel(keyboardOptions.imeAction.key)
                // .onSubmit(onKeyboardAction)
            }
        }
        .padding(8)
        .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.secondary))
    }
}

extension StateTextField where Leading == EmptyView {
    init(state: TextFieldState, @ViewBuilder placeholder: () -> Placeholder,
         lineLimits: TextFieldLineLimits = .Default, keyboardOptions: KeyboardOptions = KeyboardOptions(), onKeyboardAction: @escaping () -> Void = {}) {
        self.init(state: state, placeholder: placeholder, leadingIcon: { EmptyView() }, lineLimits: lineLimits, keyboardOptions: keyboardOptions, onKeyboardAction: onKeyboardAction)
    }
}

extension StateTextField where Placeholder == EmptyView {
    init(state: TextFieldState, @ViewBuilder leadingIcon: () -> Leading,
         lineLimits: TextFieldLineLimits = .Default, keyboardOptions: KeyboardOptions = KeyboardOptions(), onKeyboardAction: @escaping () -> Void = {}) {
        self.init(state: state, placeholder: { EmptyView() }, leadingIcon: leadingIcon, lineLimits: lineLimits, keyboardOptions: keyboardOptions, onKeyboardAction: onKeyboardAction)
    }
}

extension StateTextField where Placeholder == EmptyView, Leading == EmptyView {
    init(state: TextFieldState, lineLimits: TextFieldLineLimits = .Default, keyboardOptions: KeyboardOptions = KeyboardOptions(), onKeyboardAction: @escaping () -> Void = {}) {
        self.init(state: state, placeholder: { EmptyView() }, leadingIcon: { EmptyView() }, lineLimits: lineLimits, keyboardOptions: keyboardOptions, onKeyboardAction: onKeyboardAction)
    }
}
