import SwiftUI
import AudioToolbox
import RxDataSources
import RxRelay
import RxSwift

struct SoundsViewControllerScreenView: View {
    @State private var disposeBag = DisposeBag()
    @StateObject private var viewModel: SoundsViewModel
    // ONENATIVE-REVIEW (confidence: low): Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
    var snackbar: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
    var scope: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
    var uriHandler: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
    var focusManager: Any?
    @State private var closeButtonTap = PublishRelay<Void>()
    // ONENATIVE-REVIEW (confidence: low): Local value `val tableViewSelected = remember { PublishRelay<Any?>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `tableViewSelected` are at least declared; replace its type and add the real logic manually.
    var tableViewSelected: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val tableViewDeleted = remember { PublishRelay<Any?>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `tableViewDeleted` are at least declared; replace its type and add the real logic manually.
    var tableViewDeleted: Any?
    // ONENATIVE-REVIEW (confidence: low): Local value `val importSoundActionRelay = remember { PublishRelay<URL>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `importSoundActionRelay` are at least declared; replace its type and add the real logic manually.
    var importSoundActionRelay: Any?
    @State private var currentSoundID: SystemSoundID = 0
    @State private var playingAudio: CFURL? = nil
    @State private var tableViewSections: [SectionModel<Any?, Any?>] = []
    var onBack: () -> ()
    var navigate: (String) -> ()

    init(onBack: @escaping () -> (), navigate: @escaping (String) -> (), dependencies: Dependencies) {
        self.onBack = onBack
        self.navigate = navigate
        self._viewModel = StateObject(wrappedValue: SoundsViewModel.make(dependencies: dependencies))
    }

    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                ZStack {
                    VStack(alignment: .leading, spacing: 0) {
                        List {
                            Group {
                                ForEach(Array(tableViewSections.enumerated()), id: \.offset) { (sectionIndex, section) in
                                    let header = section.model as? String
                                    if !(header?.isEmpty ?? true) {
                                        Text(header)
                                            .padding(16)
                                            .font(.subheadline)
                                    }
                                    ForEach(section.items, id: \.self) { item in
                                        tableViewRow(item, onDelete: { tableViewDeleted.accept($0) }, onSelect: { tableViewSelected.accept($0) })
                                    }
                                    if sectionIndex == 0 {
                                        tableViewSectionFooter("uploadSoundNoticeFullText".localized, "uploadSoundNoticeHighlightText".localized, "https://convertio.co/mp3-caf/")
                                    }
                                }
                            }
                            .listRowInsets(EdgeInsets())
                            .listRowSeparator(.hidden)
                            .listRowBackground(Color.clear)
                        }
                        .listStyle(.plain)
                            .frame(maxHeight: .infinity)
                            .frame(maxWidth: .infinity)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .safeAreaInset(edge: .top, spacing: 0) {
                    HStack(alignment: .center, spacing: 0) {
                        HStack(alignment: .top, spacing: 0) {
                            Text("notificationSound".localized)
                        }
                            .padding(.horizontal, 12)
                        Spacer()
                        Button(action: { closeButtonTap.accept(()) }) {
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
                closeButtonTap.asObservable().subscribe(onNext: { _ in onBack() }).disposed(by: disposeBag)
        let output = viewModel.transform(input: SoundsViewModel.Input(soundSelected: tableViewSelected.asObservable().compactMap { $0 as? SoundItem }.asDriver(), importSound: importSoundActionRelay.asDriver(), soundDeleted: tableViewDeleted.asObservable().compactMap { $0 as? SoundItem }.asDriver()))
        output.audios.asObservable().subscribe(onNext: { tableViewSections.accept($0) }).disposed(by: disposeBag)
        output.copyNameAction.asObservable().subscribe(onNext: { name in
            Clipboard.text = name.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
            // declined: snackbar.showSnackbar("Copy".localized) has no SwiftUI counterpart (a view has no snackbar host)
        }).disposed(by: disposeBag)
        output.playAction.asObservable().subscribe(onNext: { url in
            AudioServicesDisposeSystemSoundID(currentSoundID)
            if (playingAudio == url) {
                playingAudio = nil
                currentSoundID = 0
                return
            }
            playingAudio = url
            currentSoundID = AudioServicesCreateSystemSoundID(url)
            AudioServicesPlaySystemSoundWithCompletion(currentSoundID) {
                if (playingAudio == url) {
                    AudioServicesDisposeSystemSoundID(currentSoundID)
                    playingAudio = nil
                    currentSoundID = 0
                }
            }
        }).disposed(by: disposeBag)
        output.pickerFile.asObservable().subscribe(onNext: {
            Task {
                let pickedDocument = DocumentPicker.open(["audio/*"])
                // declined (no iOS form): `android.n`
                // if pickedDocument != nil { importSoundActionRelay.accept(android.net.Uri.parse(pickedDocument.uri)) }
            }
        }).disposed(by: disposeBag)
            }
    }
}
