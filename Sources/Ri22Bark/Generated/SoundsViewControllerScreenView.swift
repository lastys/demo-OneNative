import SwiftUI
import AudioToolbox
import RxDataSources
import RxRelay
import RxSwift

struct SoundsViewControllerScreenView: View {
    @State var disposeBag = DisposeBag()
    @StateObject var viewModel: SoundsViewModel
    @State var snackbar = SnackbarHostState()
    @State var closeButtonTap = PublishRelay<Void>()
    @State var tableViewSelected = PublishRelay<Any?>()
    @State var tableViewDeleted = PublishRelay<Any?>()
    // ONENATIVE-REVIEW (confidence: low): Local value `val importSoundActionRelay = remember { PublishRelay<android.net.Uri>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `importSoundActionRelay` are at least declared; replace its type and add the real logic manually.
    var importSoundActionRelay: Any?
    @State var currentSoundID: SystemSoundID = 0
    @State var playingAudio: CFURL? = nil
    @State var tableViewSections: [SectionModel<Any?, Any?>] = []
    var onBack: () -> ()
    // declined (no iOS form): `String`
    // @Binding var navigate: (String) -> ()

    // declined (no iOS form): `String`
    // init(onBack: @escaping () -> (), navigate: Binding<(String) -> ()>, dependencies: SoundsViewModel.Dependencies) {
    // self.onBack = onBack
    // self._navigate = navigate
    // self._viewModel = StateObject(wrappedValue: SoundsViewModel.make(dependencies: dependencies))
    // }

    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                ZStack {
                    VStack(alignment: .leading, spacing: 0) {
                        List {
                            Group {
                                ForEach(Array(tableViewSections.enumerated()), id: \.offset) { (_, section) in
                                    // declined (no iOS form): `String`
                                    // let header = section.model as? String
                                    // declined (no iOS form): `header`
                                    // if let header, !header.isEmpty {
                                    // Text(header)
                                    // .padding(16)
                                    // .font(.subheadline)
                                    // }
                                    ForEach(Array(section.items.enumerated()), id: \.offset) { (_, item) in
                                        tableViewRow_SoundsViewControllerScreen(item: item, onDelete: { tableViewDeleted.accept($0) }, onSelect: { tableViewSelected.accept($0) })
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
                closeButtonTap.asDriver(onErrorDriveWith: .empty()).asObservable().subscribe(onNext: { _ in onBack() }).disposed(by: disposeBag)
        let output = viewModel.transform(input: SoundsViewModel.Input(soundSelected: tableViewSelected.asObservable().compactMap { $0 as? SoundItem }.asDriver(onErrorDriveWith: .empty()), importSound: importSoundActionRelay.asDriver(onErrorDriveWith: .empty()), soundDeleted: tableViewDeleted.asObservable().compactMap { $0 as? SoundItem }.asDriver(onErrorDriveWith: .empty())))
        output.audios.asObservable().subscribe(onNext: { tableViewSections = $0.map { section in SectionModel<Any?, Any?>(model: section.model, items: section.items.map { $0 as Any? }) } }).disposed(by: disposeBag)
        output.copyNameAction.drive(onNext: { name in
            Clipboard.text = name.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
            Task { await snackbar.showSnackbar("Copy".localized) }
        }).disposed(by: disposeBag)
        output.playAction.drive(onNext: { url in
            // declined (no iOS form): `AudioServicesDisposeSystemSoundID`
            // AudioServicesDisposeSystemSoundID(currentSoundID)
            if (playingAudio == url) {
                playingAudio = nil
                currentSoundID = 0
                return
            }
            playingAudio = url
            var created: SystemSoundID = 0
            // declined (no iOS form): `AudioServicesCreateSystemSoundID`
            // AudioServicesCreateSystemSoundID(url as CFURL, &created)
            currentSoundID = created
            // declined (no iOS form): `AudioServicesPlaySystemSoundWithCompletion`
            // AudioServicesPlaySystemSoundWithCompletion(currentSoundID) {
            // if (playingAudio == url) {
            // AudioServicesDisposeSystemSoundID(currentSoundID)
            // playingAudio = nil
            // currentSoundID = 0
            // }
            // }
        }).disposed(by: disposeBag)
        output.pickerFile.drive(onNext: {
            Task {
                // declined (no iOS form): `DocumentPicker.open`
                // let pickedDocument = DocumentPicker.open(["audio/*"])
                // declined (no iOS form): `android.n`
                // if pickedDocument != nil { importSoundActionRelay.accept(android.net.Uri.parse(pickedDocument.uri)) }
            }
        }).disposed(by: disposeBag)
            }
    }
}
