import SwiftUI
import RxRelay
import RxSwift

struct NewServerViewControllerScreenView: View {
    @State private var disposeBag = DisposeBag()
    @StateObject private var viewModel = NewServerViewModel.make()
    // ONENATIVE-REVIEW (confidence: low): Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
    var snackbar: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
    var scope: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
    var uriHandler: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
    var focusManager: Any?
    @State private var addressTextFieldText = ""
    // ONENATIVE-REVIEW (confidence: low): Local value `val addressTextFieldFocus = remember { FocusRequester() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `addressTextFieldFocus` are at least declared; replace its type and add the real logic manually.
    var addressTextFieldFocus: Any?
    @State private var noticeLabelTap = PublishRelay<Void>()
    @State private var doneButtonTap = PublishRelay<Void>()
    @State private var scanButtonTap = PublishRelay<Void>()
    @State private var viewDidAppearEvent = PublishRelay<Void>()
    // declined: @State private var addressTextFieldField = androidx.compose.ui.text.input.TextFieldValue(addressTextFieldText) has no SwiftUI counterpart
    var onBack: () -> ()
    var navigate: (String) -> ()

    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                ZStack {
                    ScrollView(.vertical, showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 0) {
                            // declined (no iOS form): `addressTextFieldField`
                            // if addressTextFieldField.text != addressTextFieldText {
                            // addressTextFieldField()
                            // // ONENATIVE-REVIEW (confidence: low): unparsed source, copy/fix manually:
                            // // = androidx.compose.ui.text.input.TextFieldValue(addressTextFieldText.value, androidx.compose.ui.text.TextRange(addressTextFieldText.value.length))
                            // EmptyView()
                            // }
                            // declined (no iOS form): `addressTextFieldField`
                            // TextField("ServerAddress".localized, text: $addressTextFieldField)
                            // .padding(.top, 40)
                            // .frame(maxWidth: .infinity)
                            // .focusRequester(addressTextFieldFocus)
                            Text("DeploymentDocuments".localized)
                                .padding(.top, 40)
                                .onTapGesture { noticeLabelTap.accept(())  }
                                .foregroundColor(Color.accentColor)
                                .font(.system(size: 12))
                        }
                    }
                        .padding(.horizontal, 16)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .safeAreaInset(edge: .top, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        HStack(alignment: .top, spacing: 0) {
                            Text("AddServer".localized)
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
                let noticeTap = noticeLabelTap.map { _ in () }.asDriver(onErrorJustReturn: ())
        let done = doneButtonTap.map { addressTextFieldText ?? "" }.asDriver()
        let viewDidAppear = viewDidAppearEvent.map { _ in () }.asDriver()
        // declined (no iOS form): `flow {`
        // let scannerDidScan = scanButtonTap.asDriver().flatMapLatest {
        // flow {
        // let scanResult = CodeScanner.scan([CodeFormat.Qr])
        // (scanResult.isScanned ? emit(scanResult.code!) : if (scanResult.isUnavailable) Task { snackbar.showSnackbar("QR scanning is not available on this device") })
        // }
        // }.asDriver()
        // declined (no iOS form): `scannerDidScan`
        // let output = viewModel.transform(input: NewServerViewModel.Input(noticeClick: noticeTap, done: done, viewDidAppear: viewDidAppear, didScan: scannerDidScan))
        // declined (no iOS form): `output`
        // output.showKeyboard.asObservable().subscribe(onNext: { show in
        // if (show) {
        // addressTextFieldFocus.requestFocus()
        // } else {
        // focusManager.clearFocus()
        // }
        // }).disposed(by: disposeBag)
        // declined (no iOS form): `output`
        // output.notice.asObservable().subscribe(onNext: { url in UIApplication.shared.open(URL(string: url.toString())!) }).disposed(by: disposeBag)
        // declined (no iOS form): `output`
        // output.urlText.asObservable().subscribe(onNext: { addressTextFieldText.accept($0) }).disposed(by: disposeBag)
        // declined (no iOS form): `output`
        // output.pop.asObservable().subscribe(onNext: { onBack() }).disposed(by: disposeBag)
        // declined (no iOS form): `output`
        // output.showSnackbar.drive(onNext: { text in Task { snackbar.showSnackbar(text) } }).disposed(by: disposeBag)
        await Task.yield()
        viewDidAppearEvent.accept(())
            }
    }
}
