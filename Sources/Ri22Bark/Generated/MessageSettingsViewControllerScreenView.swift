import SwiftUI
import RxDataSources
import RxRelay
import RxSwift

struct MessageSettingsViewControllerScreenView: View {
    @State var disposeBag = DisposeBag()
    @StateObject var viewModel = MessageSettingsViewModel.make()
    @State var snackbar = SnackbarHostState()
    @State var tableViewSelected = PublishRelay<Any?>()
    @State var backupOrRestoreActionRelay = PublishRelay<BackupOrRestoreActionEnum>()
    // declined (no iOS form): `String`
    // @State private var headers: [String?] = []
    // declined (no iOS form): `String`
    // @State private var footers: [String?] = []
    @State var tableViewSections: [SectionModel<Any?, Any?>] = []
    @State var viewDidAppearEvent = PublishRelay<Void>()
    var onBack: () -> ()
    // declined (no iOS form): `String`
    // @Binding var navigate: (String) -> ()

    var body: some View {
        VStack {
            ZStack(alignment: .bottom) {
                ZStack {
                    VStack(alignment: .leading, spacing: 0) {
                        List {
                            Group {
                                ForEach(Array(tableViewSections.enumerated()), id: \.offset) { (_, section) in
                                    let sectionInfo = section.model as? MessageSettingSection
                                    let header = sectionInfo?.header
                                    if let header, !header.isEmpty {
                                        tableViewSectionHeader(text: header)
                                    }
                                    ForEach(Array(section.items.enumerated()), id: \.offset) { (_, item) in
                                        tableViewRow_MessageSettingsViewControllerScreen(item: item, onSelect: { tableViewSelected.accept($0) })
                                    }
                                    let footer = sectionInfo?.footer
                                    if let footer, !footer.isEmpty {
                                        tableViewSectionFooter(text: footer)
                                    }
                                }
                                tableViewFooter()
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
                            Text("settings".localized)
                        }
                            .padding(.horizontal, 12)
                        Spacer()
                    }
                        .frame(height: 64)
                        .padding(.horizontal, 4)
                        .background(Color(.systemBackground).ignoresSafeArea(edges: .top))
                }
                SnackbarHost(hostState: snackbar)
            }
        }
            .task {
                let actions = (
            backupOrRestoreActionRelay.asObservable().filter { if let item = $0 as? BackupOrRestoreActionEnum, case .export = item { return true }; return false }.map { _ in () }.asDriver(onErrorDriveWith: .empty()),
            backupOrRestoreActionRelay.asObservable().compactMap { if let item = $0 as? BackupOrRestoreActionEnum, case .`import`(let value) = item { return value }; return nil }.asDriver(onErrorDriveWith: .empty()),
        )
        tableViewSelected.asObservable().filter { if let item = $0 as? MessageSettingItem, case .backup = item { return true }; return false }.asObservable().subscribe(onNext: { _ in
            let sheet = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
            sheet.addAction(UIAlertAction(title: "export".localized, style: .default, handler: { _ in backupOrRestoreActionRelay.accept(BackupOrRestoreActionEnum.export) }))
            sheet.addAction(UIAlertAction(title: "import".localized, style: .default, handler: { _ in Task {
                    // declined (no iOS form): `DocumentPicker.open`
                    // let picked = DocumentPicker.open(["application/json"])
                    // declined (no iOS form): `picked`
                    // let bytes = (picked == nil ? nil : nil)
                    // declined (no iOS form): `bytes`
                    // if bytes != nil { backupOrRestoreActionRelay.accept(BackupOrRestoreActionEnum.import(Data(bytes))) }
                } }))
            sheet.addAction(UIAlertAction(title: "Cancel".localized, style: .cancel))
            OneNativeAlerts.present(sheet)
        }).disposed(by: disposeBag)
        let output = viewModel.transform(input: MessageSettingsViewModel.Input(itemSelected: tableViewSelected.asObservable().compactMap { $0 as? MessageSettingItem }.asDriver(onErrorDriveWith: .empty()), deviceToken: Client.shared.deviceToken.asDriver(onErrorDriveWith: .empty()), backupAction: actions.0, restoreAction: actions.1, viewDidAppear: viewDidAppearEvent.map { _ in () }, archiveSettingRelay: ArchiveSettingRelay.shared.isArchiveRelay))
        output.settings.drive(onNext: { settings in
            // declined (no iOS form): `headers`
            // headers = []
            // declined (no iOS form): `footers`
            // footers = []
            for section in settings {
                // declined (no iOS form): `headers`
                // headers = headers + [section.model.header]
                // declined (no iOS form): `footers`
                // footers = footers + [section.model.footer]
            }
        }).disposed(by: disposeBag)
        output.settings.drive(onNext: { tableViewSections = $0.map { section in SectionModel<Any?, Any?>(model: section.model, items: section.items.map { $0 as Any? }) } }).disposed(by: disposeBag)
        // declined (no iOS form): `String`
        // output.openUrl.drive(onNext: { url in UIApplication.shared.open(URL(string: String(describing: url))!) }).disposed(by: disposeBag)
        output.copyDeviceToken.drive(onNext: { deviceToken in
            Clipboard.text = deviceToken
            Task { await snackbar.showSnackbar("Copy".localized) }
        }).disposed(by: disposeBag)
        // left out (a Kotlin form the Swift translation does not write): output.exportData.drive(onNext: { data in
        await Task.yield()
        viewDidAppearEvent.accept(())
            
}
    }
}
