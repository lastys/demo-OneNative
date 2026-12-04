import SwiftUI
import RxRelay
import RxSwift

struct CryptoSettingControllerScreenView: View {
    @State private var disposeBag = DisposeBag()
    @StateObject private var viewModel: CryptoSettingViewModel
    // ONENATIVE-REVIEW (confidence: low): Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
    var snackbar: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
    var scope: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
    var uriHandler: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
    var focusManager: Any?
    @State private var keyTextFieldText = ""
    // ONENATIVE-REVIEW (confidence: low): Local value `val keyTextFieldFocus = remember { FocusRequester() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `keyTextFieldFocus` are at least declared; replace its type and add the real logic manually.
    var keyTextFieldFocus: Any?
    @State private var copyButtonTap = PublishRelay<Void>()
    @State private var doneButtonTap = PublishRelay<Void>()
    @State private var keyTextFieldPlaceholder = "enterKey".localized
    // ONENATIVE-REVIEW (confidence: low): Local value `val algorithmFeild = remember { DropDownFieldState(listOf("AES128", "AES192", "AES256")) }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `algorithmFeild` are at least declared; replace its type and add the real logic manually.
    var algorithmFeild: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val modeFeild = remember { DropDownFieldState(listOf("CBC", "ECB", "GCM")) }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `modeFeild` are at least declared; replace its type and add the real logic manually.
    var modeFeild: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val paddingField = remember { DropDownFieldState(listOf("pkcs7")) }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `paddingField` are at least declared; replace its type and add the real logic manually.
    var paddingField: Any?
    // declined: @State private var keyTextFieldField = androidx.compose.ui.text.input.TextFieldValue(keyTextFieldText) has no SwiftUI counterpart
    var onBack: () -> ()
    var navigate: (String) -> ()

    init(onBack: @escaping () -> (), navigate: @escaping (String) -> (), dependencies: Dependencies) {
        self.onBack = onBack
        self.navigate = navigate
        self._viewModel = StateObject(wrappedValue: CryptoSettingViewModel.make(dependencies: dependencies))
    }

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
                                // .focusRequester(keyTextFieldFocus)
                                Button(action: { copyButtonTap.accept(()) }) {
                                    Text("copyExample".localized)
                                }
                                    .background(Brush.horizontalGradient([Color(red: 36.0 / 255, green: 51.0 / 255, blue: 236.0 / 255), Color(red: 70.0 / 255, green: 44.0 / 255, blue: 233.0 / 255)]), RoundedCornerShape(8))
                            }
                                .frame(maxWidth: .infinity)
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
                let output = viewModel.transform(input: CryptoSettingViewModel.Input(algorithmChanged: algorithmFeild.currentValueChanged.compactMap { $0 }.asDriver(), modeChanged: modeFeild.currentValueChanged.compactMap { $0 }.asDriver(), copyScript: copyButtonTap.map { CryptoSettingFields(algorithm: algorithmFeild.currentValue!, mode: modeFeild.currentValue!, padding: paddingField.currentValue!, key: keyTextFieldText) }.asDriver(), done: doneButtonTap.map { CryptoSettingFields(algorithm: algorithmFeild.currentValue!, mode: modeFeild.currentValue!, padding: paddingField.currentValue!, key: keyTextFieldText) }.asDriver()))
        output.initial.drive(onNext: { `val` in
            algorithmFeild.values = `val`.algorithmList.map { $0.rawValue }
            modeFeild.values = `val`.modeList
            paddingField.values = `val`.paddingList
            run {
                let fields = `val`.initialFields
                if (fields != nil) {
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
