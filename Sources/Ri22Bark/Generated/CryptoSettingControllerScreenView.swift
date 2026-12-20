import SwiftUI
import RxRelay
import RxSwift

struct CryptoSettingControllerScreenView: View {
    @State var disposeBag = DisposeBag()
    @StateObject var viewModel: CryptoSettingViewModel
    @State var snackbar = SnackbarHostState()
    @State var keyTextFieldText = ""
    // ONENATIVE-REVIEW (confidence: low): Local value `val keyTextFieldFocus = remember { FocusRequester() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `keyTextFieldFocus` are at least declared; replace its type and add the real logic manually.
    var keyTextFieldFocus: Any?
    @State var copyButtonTap = PublishRelay<Void>()
    @State var doneButtonTap = PublishRelay<Void>()
    @State var keyTextFieldPlaceholder = "enterKey".localized
    @State var algorithmFeild = DropDownFieldState(["AES128", "AES192", "AES256"])
    @State var modeFeild = DropDownFieldState(["CBC", "ECB", "GCM"])
    @State var paddingField = DropDownFieldState(["pkcs7"])
    // declined: @State private var keyTextFieldField = androidx.compose.ui.text.input.TextFieldValue(keyTextFieldText) has no SwiftUI counterpart
    var onBack: () -> ()
    // declined (no iOS form): `String`
    // @Binding var navigate: (String) -> ()

    // declined (no iOS form): `String`
    // init(onBack: @escaping () -> (), navigate: Binding<(String) -> ()>, dependencies: CryptoSettingViewModel.Dependencies) {
    // self.onBack = onBack
    // self._navigate = navigate
    // self._viewModel = StateObject(wrappedValue: CryptoSettingViewModel.make(dependencies: dependencies))
    // }

    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                ZStack {
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 0) {
                            VStack(alignment: .leading, spacing: 0) {
                                Text("algorithm".localized)
                                    .foregroundColor(Color.accentColor)
                                    .font(.system(size: 12))
                                // declined (no iOS form): `DropDownField`
                                // DropDownField(algorithmFeild)
                                // .frame(maxWidth: .infinity)
                                Text("mode".localized)
                                    .foregroundColor(Color.accentColor)
                                    .font(.system(size: 12))
                                // declined (no iOS form): `DropDownField`
                                // DropDownField(modeFeild)
                                // .frame(maxWidth: .infinity)
                                Text("Padding")
                                    .foregroundColor(Color.accentColor)
                                    .font(.system(size: 12))
                                // declined (no iOS form): `DropDownField`
                                // DropDownField(paddingField)
                                // .frame(maxWidth: .infinity)
                                Text("Key")
                                    .foregroundColor(Color.accentColor)
                                    .font(.system(size: 12))
                                // declined (no iOS form): `keyTextFieldField`
                                // if keyTextFieldField.text != keyTextFieldText {
                                // keyTextFieldField()
                                // // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
                                // // = androidx.compose.ui.text.input.TextFieldValue(keyTextFieldText.value, androidx.compose.ui.text.TextRange(keyTextFieldText.value.length))
                                // EmptyView()
                                // }
                                // declined (no iOS form): `keyTextFieldField`
                                // TextField(keyTextFieldPlaceholder, text: $keyTextFieldField)
                                // .frame(maxWidth: .infinity)
                                    /* declined (no iOS form): .focusRequester(keyTextFieldFocus) */
                                Button(action: { copyButtonTap.accept(()) }) {
                                    Text("copyExample".localized)
                                }
                                    .background(Brush.horizontalGradient([Color(red: 36.0 / 255, green: 51.0 / 255, blue: 236.0 / 255), Color(red: 70.0 / 255, green: 44.0 / 255, blue: 233.0 / 255)]), RoundedCornerShape(8))
                                    .buttonStyle(.borderedProminent)
                                    .buttonBorderShape(.capsule)
                            }
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                        .padding(.horizontal, 0)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .safeAreaInset(edge: .top, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        HStack(alignment: .top, spacing: 0) {
                            Text("encryptionSettings".localized)
                        }
                            .padding(.horizontal, 12)
                        Spacer()
                        Button(action: { doneButtonTap.accept(()) }) {
                            Image(systemName: "checkmark")
                        }
                            .frame(width: 48, height: 48)
                            .contentShape(Rectangle())
                    }
                        .frame(height: 64)
                        .padding(.horizontal, 4)
                        .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
                }
                SnackbarHost(hostState: snackbar)
            }
        }
            .task {
                let output = viewModel.transform(input: CryptoSettingViewModel.Input(algorithmChanged: algorithmFeild.currentValueChanged.compactMap { $0 }.asDriver(onErrorDriveWith: .empty()), modeChanged: modeFeild.currentValueChanged.compactMap { $0 }.asDriver(onErrorDriveWith: .empty()), copyScript: copyButtonTap.map { _ in CryptoSettingFields(algorithm: algorithmFeild.currentValue!, mode: modeFeild.currentValue!, padding: paddingField.currentValue!, key: keyTextFieldText) }.asDriver(onErrorDriveWith: .empty()), done: doneButtonTap.map { _ in CryptoSettingFields(algorithm: algorithmFeild.currentValue!, mode: modeFeild.currentValue!, padding: paddingField.currentValue!, key: keyTextFieldText) }.asDriver(onErrorDriveWith: .empty())))
        output.initial.drive(onNext: { `val` in
            algorithmFeild.values = `val`.algorithmList.map { $0.rawValue }
            modeFeild.values = `val`.modeList
            paddingField.values = `val`.paddingList
            run {
                let fields = `val`.initialFields
                if let fields = fields {
                    algorithmFeild.currentValue = fields.algorithm
                    modeFeild.currentValue = fields.mode
                    paddingField.currentValue = fields.padding
                    keyTextFieldText = fields.key ?? ""
                }
            }
        }).disposed(by: disposeBag)
        output.modeListChanged.drive(onNext: { modeFeild.accept($0) }).disposed(by: disposeBag)
        output.paddingListChanged.drive(onNext: { paddingField.accept($0) }).disposed(by: disposeBag)
        output.keyLengthChanged.drive(onNext: { keyLength in keyTextFieldPlaceholder = "enterKey".localized ?? "" }).disposed(by: disposeBag)
        output.showSnackbar.drive(onNext: { text in HUDError(text) }).disposed(by: disposeBag)
        output.done.drive(onNext: { onBack() }).disposed(by: disposeBag)
        output.copy.drive(onNext: { text in
            Clipboard.text = text
            HUDSuccess("Copy".localized)
        }).disposed(by: disposeBag)
            }
    }
}
